"""Admin panel schemas: user management + feature-flag toggles."""

import uuid
from datetime import datetime

from pydantic import BaseModel, Field

from app.models.enums import UserRole, UserStatus


class AdminUserItem(BaseModel):
    id: uuid.UUID
    email: str
    display_name: str
    role: UserRole
    status: UserStatus
    email_verified: bool
    reputation_score: float
    rating_count: int
    runs_count: int
    orders_count: int
    created_at: datetime
    last_active_at: datetime | None


class AdminUserPage(BaseModel):
    items: list[AdminUserItem]
    next_cursor: str | None
    total: int


class AdminUserDetail(AdminUserItem):
    year: str | None
    major: str | None
    bio: str | None
    avatar_key: str | None
    reports_against: int
    open_reports_against: int


class UserStatusUpdateRequest(BaseModel):
    status: UserStatus
    reason: str | None = Field(default=None, max_length=500)


class FlagUpdateRequest(BaseModel):
    enabled: bool | None = None
    rollout_percent: int | None = Field(default=None, ge=0, le=100)


class FlagResponse(BaseModel):
    key: str
    enabled: bool
    rollout_percent: int
