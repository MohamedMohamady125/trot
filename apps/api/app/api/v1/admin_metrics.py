"""Admin metrics endpoint — powers the /admin analytics dashboard."""

from datetime import UTC, date, datetime, timedelta

from fastapi import APIRouter, Depends, Query
from pydantic import BaseModel, ConfigDict
from sqlalchemy import Integer, cast, func, select, text
from sqlalchemy.ext.asyncio import AsyncSession

from app.core.deps import require_role
from app.db.session import get_session
from app.models import (
    DailyMetric,
    EmailLog,
    FoodSpot,
    Listing,
    Message,
    Rating,
    Report,
    Run,
    RunOrder,
    User,
)
from app.models.enums import (
    RatingContext,
    ReportStatus,
    RunOrderStatus,
    RunStatus,
    UserRole,
)
from app.schemas.chat import AdminBroadcastRequest, AdminBroadcastResponse
from app.services.broadcast_service import send_admin_broadcast

router = APIRouter(prefix="/admin", tags=["admin"])


# ── broadcast (unchanged) ─────────────────────────────────────────────────────


@router.post("/notifications", response_model=AdminBroadcastResponse, status_code=201)
async def send_broadcast(
    body: AdminBroadcastRequest,
    admin: User = require_role(UserRole.admin),
    session: AsyncSession = Depends(get_session),
) -> AdminBroadcastResponse:
    sent, unknown = await send_admin_broadcast(
        session, actor=admin, title=body.title, body=body.body, emails=body.emails
    )
    return AdminBroadcastResponse(sent=sent, unknown_emails=unknown)


# ── legacy metrics (keep for backward compat) ─────────────────────────────────


class DailyMetricItem(BaseModel):
    model_config = ConfigDict(from_attributes=True)
    day: date
    name: str
    value: float


class MetricsResponse(BaseModel):
    totals: dict[str, int]
    daily: list[DailyMetricItem]


@router.get("/metrics", response_model=MetricsResponse)
async def admin_metrics(
    days: int = Query(default=14, ge=1, le=90),
    _: User = require_role(UserRole.moderator, UserRole.admin),
    session: AsyncSession = Depends(get_session),
) -> MetricsResponse:
    since = datetime.now(UTC).date() - timedelta(days=days)
    daily = (
        (
            await session.execute(
                select(DailyMetric)
                .where(DailyMetric.day >= since)
                .order_by(DailyMetric.day.desc(), DailyMetric.name)
            )
        )
        .scalars()
        .all()
    )
    users_total = (await session.execute(select(func.count(User.id)))).scalar_one()
    listings_active = (
        await session.execute(
            select(func.count(Listing.id)).where(
                Listing.status == "active", Listing.deleted_at.is_(None)
            )
        )
    ).scalar_one()
    messages_total = (await session.execute(select(func.count(Message.id)))).scalar_one()
    return MetricsResponse(
        totals={
            "users": int(users_total),
            "active_listings": int(listings_active),
            "messages": int(messages_total),
        },
        daily=[DailyMetricItem.model_validate(m) for m in daily],
    )


# ── dashboard stats ───────────────────────────────────────────────────────────


class KPIs(BaseModel):
    total_users: int
    new_users_today: int
    new_users_week: int
    active_runs: int
    runs_today: int
    runs_yesterday: int
    orders_today: int
    orders_yesterday: int
    avg_rating: float
    total_ratings: int
    completion_rate: float  # 0-100
    no_show_rate: float  # 0-100
    open_reports: int


@router.get("/stats/kpis", response_model=KPIs)
async def stats_kpis(
    _: User = require_role(UserRole.moderator, UserRole.admin),
    session: AsyncSession = Depends(get_session),
) -> KPIs:
    now = datetime.now(UTC)
    today_start = now.replace(hour=0, minute=0, second=0, microsecond=0)
    yesterday_start = today_start - timedelta(days=1)
    week_start = today_start - timedelta(days=7)

    total_users = (await session.execute(select(func.count(User.id)))).scalar_one()
    new_today = (
        await session.execute(select(func.count(User.id)).where(User.created_at >= today_start))
    ).scalar_one()
    new_week = (
        await session.execute(select(func.count(User.id)).where(User.created_at >= week_start))
    ).scalar_one()

    active_statuses = [RunStatus.open, RunStatus.locked, RunStatus.at_store, RunStatus.delivering]
    active_runs = (
        await session.execute(select(func.count(Run.id)).where(Run.status.in_(active_statuses)))
    ).scalar_one()

    runs_today = (
        await session.execute(select(func.count(Run.id)).where(Run.created_at >= today_start))
    ).scalar_one()
    runs_yesterday = (
        await session.execute(
            select(func.count(Run.id)).where(
                Run.created_at >= yesterday_start, Run.created_at < today_start
            )
        )
    ).scalar_one()

    orders_today = (
        await session.execute(
            select(func.count(RunOrder.id)).where(RunOrder.created_at >= today_start)
        )
    ).scalar_one()
    orders_yesterday = (
        await session.execute(
            select(func.count(RunOrder.id)).where(
                RunOrder.created_at >= yesterday_start, RunOrder.created_at < today_start
            )
        )
    ).scalar_one()

    rating_row = (
        await session.execute(
            select(func.avg(Rating.stars), func.count(Rating.id)).where(
                Rating.context_type == RatingContext.run
            )
        )
    ).one()
    avg_rating = float(rating_row[0] or 0.0)
    total_ratings = int(rating_row[1] or 0)

    done_runs = (
        await session.execute(select(func.count(Run.id)).where(Run.status == RunStatus.done))
    ).scalar_one()
    non_open_runs = (
        await session.execute(
            select(func.count(Run.id)).where(Run.status.not_in([RunStatus.open, RunStatus.expired]))
        )
    ).scalar_one()
    completion_rate = round((done_runs / non_open_runs * 100) if non_open_runs else 0.0, 1)

    no_show_orders = (
        await session.execute(
            select(func.count(RunOrder.id)).where(RunOrder.status == RunOrderStatus.no_show)
        )
    ).scalar_one()
    completed_orders = (
        await session.execute(
            select(func.count(RunOrder.id)).where(
                RunOrder.status.in_([RunOrderStatus.received, RunOrderStatus.no_show])
            )
        )
    ).scalar_one()
    no_show_rate = round((no_show_orders / completed_orders * 100) if completed_orders else 0.0, 1)

    open_reports = (
        await session.execute(
            select(func.count(Report.id)).where(Report.status == ReportStatus.open)
        )
    ).scalar_one()

    return KPIs(
        total_users=int(total_users),
        new_users_today=int(new_today),
        new_users_week=int(new_week),
        active_runs=int(active_runs),
        runs_today=int(runs_today),
        runs_yesterday=int(runs_yesterday),
        orders_today=int(orders_today),
        orders_yesterday=int(orders_yesterday),
        avg_rating=round(avg_rating, 2),
        total_ratings=int(total_ratings),
        completion_rate=completion_rate,
        no_show_rate=no_show_rate,
        open_reports=int(open_reports),
    )


class TimeSeriesPoint(BaseModel):
    date: str
    value: int


@router.get("/stats/runs-series", response_model=list[TimeSeriesPoint])
async def stats_runs_series(
    days: int = Query(default=30, ge=7, le=90),
    _: User = require_role(UserRole.moderator, UserRole.admin),
    session: AsyncSession = Depends(get_session),
) -> list[TimeSeriesPoint]:
    since = datetime.now(UTC) - timedelta(days=days)
    rows = (
        await session.execute(
            select(
                func.date_trunc("day", Run.created_at).label("day"),
                func.count(Run.id).label("cnt"),
            )
            .where(Run.created_at >= since)
            .group_by(text("day"))
            .order_by(text("day"))
        )
    ).all()
    return [TimeSeriesPoint(date=str(r.day.date()), value=int(r.cnt)) for r in rows]


@router.get("/stats/orders-series", response_model=list[TimeSeriesPoint])
async def stats_orders_series(
    days: int = Query(default=30, ge=7, le=90),
    _: User = require_role(UserRole.moderator, UserRole.admin),
    session: AsyncSession = Depends(get_session),
) -> list[TimeSeriesPoint]:
    since = datetime.now(UTC) - timedelta(days=days)
    rows = (
        await session.execute(
            select(
                func.date_trunc("day", RunOrder.created_at).label("day"),
                func.count(RunOrder.id).label("cnt"),
            )
            .where(RunOrder.created_at >= since)
            .group_by(text("day"))
            .order_by(text("day"))
        )
    ).all()
    return [TimeSeriesPoint(date=str(r.day.date()), value=int(r.cnt)) for r in rows]


@router.get("/stats/user-growth", response_model=list[TimeSeriesPoint])
async def stats_user_growth(
    days: int = Query(default=30, ge=7, le=90),
    _: User = require_role(UserRole.moderator, UserRole.admin),
    session: AsyncSession = Depends(get_session),
) -> list[TimeSeriesPoint]:
    since = datetime.now(UTC) - timedelta(days=days)
    rows = (
        await session.execute(
            select(
                func.date_trunc("day", User.created_at).label("day"),
                func.count(User.id).label("cnt"),
            )
            .where(User.created_at >= since)
            .group_by(text("day"))
            .order_by(text("day"))
        )
    ).all()
    # Return cumulative counts
    result = []
    running = 0
    for r in rows:
        running += int(r.cnt)
        result.append(TimeSeriesPoint(date=str(r.day.date()), value=running))
    return result


class StatusCount(BaseModel):
    status: str
    count: int


@router.get("/stats/order-status", response_model=list[StatusCount])
async def stats_order_status(
    _: User = require_role(UserRole.moderator, UserRole.admin),
    session: AsyncSession = Depends(get_session),
) -> list[StatusCount]:
    rows = (
        await session.execute(
            select(RunOrder.status, func.count(RunOrder.id).label("cnt"))
            .group_by(RunOrder.status)
            .order_by(func.count(RunOrder.id).desc())
        )
    ).all()
    return [StatusCount(status=str(r.status), count=int(r.cnt)) for r in rows]


@router.get("/stats/run-status", response_model=list[StatusCount])
async def stats_run_status(
    _: User = require_role(UserRole.moderator, UserRole.admin),
    session: AsyncSession = Depends(get_session),
) -> list[StatusCount]:
    rows = (
        await session.execute(
            select(Run.status, func.count(Run.id).label("cnt"))
            .group_by(Run.status)
            .order_by(func.count(Run.id).desc())
        )
    ).all()
    return [StatusCount(status=str(r.status), count=int(r.cnt)) for r in rows]


class SpotStat(BaseModel):
    name: str
    runs: int


@router.get("/stats/spots-top", response_model=list[SpotStat])
async def stats_spots_top(
    limit: int = Query(default=8, ge=1, le=20),
    _: User = require_role(UserRole.moderator, UserRole.admin),
    session: AsyncSession = Depends(get_session),
) -> list[SpotStat]:
    rows = (
        await session.execute(
            select(FoodSpot.name, func.count(Run.id).label("cnt"))
            .join(Run, Run.food_spot_id == FoodSpot.id, isouter=True)
            .group_by(FoodSpot.id, FoodSpot.name)
            .order_by(func.count(Run.id).desc())
            .limit(limit)
        )
    ).all()
    return [SpotStat(name=str(r.name), runs=int(r.cnt)) for r in rows]


class RunnerStat(BaseModel):
    name: str
    runs: int
    avg_rating: float


@router.get("/stats/top-runners", response_model=list[RunnerStat])
async def stats_top_runners(
    days: int = Query(default=30, ge=7, le=90),
    limit: int = Query(default=5, ge=1, le=20),
    _: User = require_role(UserRole.moderator, UserRole.admin),
    session: AsyncSession = Depends(get_session),
) -> list[RunnerStat]:
    since = datetime.now(UTC) - timedelta(days=days)
    rows = (
        await session.execute(
            select(
                User.display_name,
                func.count(Run.id).label("cnt"),
                func.coalesce(func.avg(Rating.stars), 0).label("avg_stars"),
            )
            .join(Run, Run.runner_id == User.id)
            .outerjoin(
                Rating,
                (Rating.rated_user_id == User.id) & (Rating.context_type == RatingContext.run),
            )
            .where(Run.status == RunStatus.done, Run.created_at >= since)
            .group_by(User.id, User.display_name)
            .order_by(func.count(Run.id).desc())
            .limit(limit)
        )
    ).all()
    return [
        RunnerStat(
            name=str(r.display_name), runs=int(r.cnt), avg_rating=round(float(r.avg_stars), 1)
        )
        for r in rows
    ]


class RatingBucket(BaseModel):
    stars: int
    count: int
    pct: float


@router.get("/stats/rating-dist", response_model=list[RatingBucket])
async def stats_rating_dist(
    _: User = require_role(UserRole.moderator, UserRole.admin),
    session: AsyncSession = Depends(get_session),
) -> list[RatingBucket]:
    rows = (
        await session.execute(
            select(
                cast(func.floor(Rating.stars), Integer).label("bucket"),
                func.count(Rating.id).label("cnt"),
            )
            .where(Rating.context_type == RatingContext.run)
            .group_by(text("bucket"))
            .order_by(text("bucket desc"))
        )
    ).all()
    total = sum(int(r.cnt) for r in rows)
    return [
        RatingBucket(
            stars=int(r.bucket),
            count=int(r.cnt),
            pct=round(int(r.cnt) / total * 100, 1) if total else 0.0,
        )
        for r in rows
    ]


class HeatmapCell(BaseModel):
    dow: int  # 0=Sun … 6=Sat
    hour: int  # 0-23
    count: int


@router.get("/stats/heatmap", response_model=list[HeatmapCell])
async def stats_heatmap(
    days: int = Query(default=30, ge=7, le=90),
    _: User = require_role(UserRole.moderator, UserRole.admin),
    session: AsyncSession = Depends(get_session),
) -> list[HeatmapCell]:
    since = datetime.now(UTC) - timedelta(days=days)
    rows = (
        await session.execute(
            select(
                cast(func.extract("dow", Run.created_at), Integer).label("dow"),
                cast(func.extract("hour", Run.created_at), Integer).label("hour"),
                func.count(Run.id).label("cnt"),
            )
            .where(Run.created_at >= since)
            .group_by(text("dow"), text("hour"))
            .order_by(text("dow"), text("hour"))
        )
    ).all()
    return [HeatmapCell(dow=int(r.dow), hour=int(r.hour), count=int(r.cnt)) for r in rows]


class PaymentMethodSplit(BaseModel):
    method: str
    count: int


@router.get("/stats/payment-methods", response_model=list[PaymentMethodSplit])
async def stats_payment_methods(
    _: User = require_role(UserRole.moderator, UserRole.admin),
    session: AsyncSession = Depends(get_session),
) -> list[PaymentMethodSplit]:
    """Count runs by each payment_prefs value (unnested from JSONB array)."""
    rows = (
        await session.execute(
            text("""
            SELECT method, COUNT(*) AS cnt
            FROM runs, jsonb_array_elements_text(payment_prefs) AS method
            GROUP BY method
            ORDER BY cnt DESC
        """)
        )
    ).all()
    return [PaymentMethodSplit(method=str(r.method), count=int(r.cnt)) for r in rows]


class RecentRun(BaseModel):
    runner: str
    spot: str
    orders: int
    fee_cents: int
    status: str
    leaving_at: str
    posted_ago: str


@router.get("/stats/recent-runs", response_model=list[RecentRun])
async def stats_recent_runs(
    limit: int = Query(default=10, ge=1, le=50),
    _: User = require_role(UserRole.moderator, UserRole.admin),
    session: AsyncSession = Depends(get_session),
) -> list[RecentRun]:
    rows = (
        await session.execute(
            select(
                User.display_name.label("runner"),
                FoodSpot.name.label("spot"),
                func.count(RunOrder.id).label("order_count"),
                Run.fee_cents,
                Run.status,
                Run.leaving_at,
                Run.created_at,
            )
            .join(User, Run.runner_id == User.id)
            .join(FoodSpot, Run.food_spot_id == FoodSpot.id)
            .outerjoin(RunOrder, RunOrder.run_id == Run.id)
            .group_by(Run.id, User.display_name, FoodSpot.name)
            .order_by(Run.created_at.desc())
            .limit(limit)
        )
    ).all()
    now = datetime.now(UTC)
    results = []
    for r in rows:
        diff = now - r.created_at.replace(tzinfo=UTC)
        if diff.total_seconds() < 3600:
            ago = f"{int(diff.total_seconds() // 60)}m ago"
        elif diff.total_seconds() < 86400:
            ago = f"{int(diff.total_seconds() // 3600)}h ago"
        else:
            ago = f"{diff.days}d ago"
        results.append(
            RecentRun(
                runner=str(r.runner),
                spot=str(r.spot),
                orders=int(r.order_count),
                fee_cents=int(r.fee_cents),
                status=str(r.status),
                leaving_at=r.leaving_at.strftime("%-I:%M %p"),
                posted_ago=ago,
            )
        )
    return results


class EmailStats(BaseModel):
    sent_7d: int
    by_kind: list[dict[str, str | int]]


@router.get("/stats/email", response_model=EmailStats)
async def stats_email(
    _: User = require_role(UserRole.moderator, UserRole.admin),
    session: AsyncSession = Depends(get_session),
) -> EmailStats:
    since = datetime.now(UTC) - timedelta(days=7)
    sent_7d = (
        await session.execute(select(func.count(EmailLog.id)).where(EmailLog.created_at >= since))
    ).scalar_one()
    rows = (
        await session.execute(
            select(EmailLog.kind, func.count(EmailLog.id).label("cnt"))
            .where(EmailLog.created_at >= since)
            .group_by(EmailLog.kind)
            .order_by(func.count(EmailLog.id).desc())
        )
    ).all()
    return EmailStats(
        sent_7d=int(sent_7d),
        by_kind=[{"kind": str(r.kind), "count": int(r.cnt)} for r in rows],
    )
