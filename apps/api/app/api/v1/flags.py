"""Feature flag endpoints (spec §4.1 Meta: GET /flags) + admin toggle."""

from fastapi import APIRouter, Depends
from sqlalchemy import select
from sqlalchemy.ext.asyncio import AsyncSession

from app.core.deps import require_role
from app.core.errors import NotFoundError
from app.db.session import get_session
from app.models import AuditLog, Flag, User
from app.models.enums import UserRole
from app.schemas.admin import FlagResponse, FlagUpdateRequest
from app.services.flag_service import invalidate_flags_cache, list_flags

router = APIRouter(tags=["meta"])


@router.get("/flags", response_model=list[FlagResponse])
async def get_flags(session: AsyncSession = Depends(get_session)) -> list[FlagResponse]:
    return [FlagResponse(**f) for f in await list_flags(session)]


@router.patch("/admin/flags/{key}", response_model=FlagResponse)
async def update_flag(
    key: str,
    body: FlagUpdateRequest,
    admin: User = require_role(UserRole.admin),
    session: AsyncSession = Depends(get_session),
) -> FlagResponse:
    flag = (await session.execute(select(Flag).where(Flag.key == key))).scalar_one_or_none()
    if flag is None:
        raise NotFoundError("Flag not found.", code="FLAG_NOT_FOUND")
    previous = {"enabled": flag.enabled, "rollout_percent": flag.rollout_percent}
    if body.enabled is not None:
        flag.enabled = body.enabled
    if body.rollout_percent is not None:
        flag.rollout_percent = body.rollout_percent
    session.add(
        AuditLog(
            actor_id=admin.id,
            action="flag_update",
            target_type="flag",
            target_id=flag.id,
            metadata_={
                "key": flag.key,
                "from": previous,
                "to": {"enabled": flag.enabled, "rollout_percent": flag.rollout_percent},
            },
        )
    )
    await session.commit()
    await invalidate_flags_cache()
    return FlagResponse(key=flag.key, enabled=flag.enabled, rollout_percent=flag.rollout_percent)
