"""Admin user management: list/search, detail, suspend/ban (spec §8 moderation + AuditLog).

Lockout note: get_current_user rejects any non-active user on every request,
so setting status to suspended/banned locks the account out immediately —
no token revocation needed (access tokens die on next use).
"""

import uuid

from fastapi import APIRouter, Depends, Query
from sqlalchemy import ColumnElement, func, or_, select
from sqlalchemy.ext.asyncio import AsyncSession

from app.core.deps import require_role
from app.core.errors import BusinessRuleError, ForbiddenError, NotFoundError
from app.core.pagination import DEFAULT_PAGE_SIZE, clamp_limit, decode_cursor, encode_cursor
from app.db.session import get_session
from app.models import AuditLog, Report, Run, RunOrder, User
from app.models.enums import ReportStatus, ReportTargetType, UserRole, UserStatus
from app.schemas.admin import (
    AdminUserDetail,
    AdminUserItem,
    AdminUserPage,
    UserStatusUpdateRequest,
)

router = APIRouter(prefix="/admin/users", tags=["admin"])

_runs_count = select(func.count(Run.id)).where(Run.runner_id == User.id).scalar_subquery()
_orders_count = (
    select(func.count(RunOrder.id)).where(RunOrder.requester_id == User.id).scalar_subquery()
)


def _filters(
    q: str | None,
    status: UserStatus | None,
    role: UserRole | None,
) -> list[ColumnElement[bool]]:
    conditions: list[ColumnElement[bool]] = [User.deleted_at.is_(None)]
    if q:
        like = f"%{q.strip()}%"
        conditions.append(or_(User.email.ilike(like), User.display_name.ilike(like)))
    if status is not None:
        conditions.append(User.status == status)
    if role is not None:
        conditions.append(User.role == role)
    return conditions


def _to_item(user: User, runs: int, orders: int) -> AdminUserItem:
    return AdminUserItem(
        id=user.id,
        email=user.email,
        display_name=user.display_name,
        role=user.role,
        status=user.status,
        email_verified=user.email_verified_at is not None,
        reputation_score=float(user.reputation_score),
        rating_count=user.rating_count,
        runs_count=runs,
        orders_count=orders,
        created_at=user.created_at,
        last_active_at=user.last_active_at,
    )


@router.get("", response_model=AdminUserPage)
async def list_users(
    q: str | None = Query(default=None, max_length=120),
    status: UserStatus | None = None,
    role: UserRole | None = None,
    cursor: str | None = None,
    limit: int = Query(default=DEFAULT_PAGE_SIZE, ge=1, le=50),
    _: User = require_role(UserRole.moderator, UserRole.admin),
    session: AsyncSession = Depends(get_session),
) -> AdminUserPage:
    limit = clamp_limit(limit)
    conditions = _filters(q, status, role)
    total = (
        await session.execute(select(func.count(User.id)).where(*conditions))
    ).scalar_one()

    stmt = (
        select(User, _runs_count, _orders_count)
        .where(*conditions)
        .order_by(User.created_at.desc(), User.id.desc())
    )
    if cursor:
        ts, uid = decode_cursor(cursor)
        stmt = stmt.where(or_(User.created_at < ts, (User.created_at == ts) & (User.id < uid)))
    rows = (await session.execute(stmt.limit(limit + 1))).all()
    has_more = len(rows) > limit
    rows = rows[:limit]
    next_cursor = encode_cursor(rows[-1][0].created_at, rows[-1][0].id) if has_more else None
    return AdminUserPage(
        items=[_to_item(u, int(r), int(o)) for u, r, o in rows],
        next_cursor=next_cursor,
        total=int(total),
    )


@router.get("/{user_id}", response_model=AdminUserDetail)
async def get_user(
    user_id: uuid.UUID,
    _: User = require_role(UserRole.moderator, UserRole.admin),
    session: AsyncSession = Depends(get_session),
) -> AdminUserDetail:
    row = (
        await session.execute(select(User, _runs_count, _orders_count).where(User.id == user_id))
    ).one_or_none()
    if row is None:
        raise NotFoundError("User not found.", code="USER_NOT_FOUND")
    user, runs, orders = row
    reports_against = (
        await session.execute(
            select(func.count(Report.id)).where(
                Report.target_type == ReportTargetType.user, Report.target_id == user_id
            )
        )
    ).scalar_one()
    open_against = (
        await session.execute(
            select(func.count(Report.id)).where(
                Report.target_type == ReportTargetType.user,
                Report.target_id == user_id,
                Report.status == ReportStatus.open,
            )
        )
    ).scalar_one()
    base = _to_item(user, int(runs), int(orders))
    return AdminUserDetail(
        **base.model_dump(),
        year=user.year,
        major=user.major,
        bio=user.bio,
        avatar_key=user.avatar_key,
        reports_against=int(reports_against),
        open_reports_against=int(open_against),
    )


@router.patch("/{user_id}/status", response_model=AdminUserItem)
async def set_user_status(
    user_id: uuid.UUID,
    body: UserStatusUpdateRequest,
    admin: User = require_role(UserRole.admin),
    session: AsyncSession = Depends(get_session),
) -> AdminUserItem:
    if user_id == admin.id:
        raise BusinessRuleError("You can't change your own status.", code="SELF_STATUS_CHANGE")
    row = (
        await session.execute(select(User, _runs_count, _orders_count).where(User.id == user_id))
    ).one_or_none()
    if row is None:
        raise NotFoundError("User not found.", code="USER_NOT_FOUND")
    user, runs, orders = row
    if user.role == UserRole.admin:
        raise ForbiddenError("Admins can't be suspended or banned.", code="TARGET_IS_ADMIN")

    previous = user.status
    user.status = body.status
    session.add(
        AuditLog(
            actor_id=admin.id,
            action="user_status_change",
            target_type="user",
            target_id=user.id,
            metadata_={
                "from": str(previous),
                "to": str(body.status),
                "reason": body.reason or "",
            },
        )
    )
    await session.commit()
    await session.refresh(user)
    return _to_item(user, int(runs), int(orders))
