"""Admin panel endpoints: user management, status changes, flag toggles."""

import httpx
import pytest
from sqlalchemy import select, update

from app.db.session import async_session_factory
from app.models import AuditLog, Flag, User
from app.models.enums import UserRole

from .helpers import make_user

pytestmark = pytest.mark.anyio


async def _promote(email: str, role: UserRole) -> None:
    async with async_session_factory() as session:
        await session.execute(update(User).where(User.email == email).values(role=role))
        await session.commit()


async def test_admin_users_requires_role(client: httpx.AsyncClient) -> None:
    student = await make_user(client, "plainstudent@campus.edu")
    assert (await client.get("/api/v1/admin/users", headers=student)).status_code == 403


async def test_admin_users_list_and_search(client: httpx.AsyncClient) -> None:
    await make_user(client, "alice.search@campus.edu")
    await make_user(client, "bob.search@campus.edu")
    admin = await make_user(client, "panel.admin@campus.edu")
    await _promote("panel.admin@campus.edu", UserRole.admin)

    page = await client.get("/api/v1/admin/users", headers=admin)
    assert page.status_code == 200, page.text
    body = page.json()
    assert body["total"] >= 3
    emails = [u["email"] for u in body["items"]]
    assert "alice.search@campus.edu" in emails
    item = next(u for u in body["items"] if u["email"] == "alice.search@campus.edu")
    assert item["status"] == "active"
    assert item["runs_count"] == 0 and item["orders_count"] == 0

    found = await client.get("/api/v1/admin/users", params={"q": "alice.sea"}, headers=admin)
    assert found.status_code == 200
    assert [u["email"] for u in found.json()["items"]] == ["alice.search@campus.edu"]

    paged = await client.get("/api/v1/admin/users", params={"limit": 1}, headers=admin)
    assert len(paged.json()["items"]) == 1 and paged.json()["next_cursor"]


async def test_admin_user_detail(client: httpx.AsyncClient) -> None:
    await make_user(client, "detail.target@campus.edu")
    admin = await make_user(client, "detail.admin@campus.edu")
    await _promote("detail.admin@campus.edu", UserRole.admin)
    async with async_session_factory() as session:
        uid = (
            await session.execute(select(User.id).where(User.email == "detail.target@campus.edu"))
        ).scalar_one()

    resp = await client.get(f"/api/v1/admin/users/{uid}", headers=admin)
    assert resp.status_code == 200, resp.text
    body = resp.json()
    assert body["email"] == "detail.target@campus.edu"
    assert body["reports_against"] == 0 and body["open_reports_against"] == 0


async def test_suspend_locks_out_and_audit_logs(client: httpx.AsyncClient) -> None:
    target_headers = await make_user(client, "suspend.me@campus.edu")
    admin = await make_user(client, "suspend.admin@campus.edu")
    await _promote("suspend.admin@campus.edu", UserRole.admin)
    async with async_session_factory() as session:
        uid = (
            await session.execute(select(User.id).where(User.email == "suspend.me@campus.edu"))
        ).scalar_one()

    resp = await client.patch(
        f"/api/v1/admin/users/{uid}/status",
        json={"status": "suspended", "reason": "spam runs"},
        headers=admin,
    )
    assert resp.status_code == 200, resp.text
    assert resp.json()["status"] == "suspended"

    # Suspended user's still-valid access token is rejected on next use.
    me = await client.get("/api/v1/users/me", headers=target_headers)
    assert me.status_code == 401
    assert me.json()["error"]["code"] == "ACCOUNT_INACTIVE"

    async with async_session_factory() as session:
        log = (
            await session.execute(
                select(AuditLog).where(
                    AuditLog.action == "user_status_change", AuditLog.target_id == uid
                )
            )
        ).scalar_one()
        assert log.metadata_["to"] == "suspended"
        assert log.metadata_["reason"] == "spam runs"

    # Reactivate.
    back = await client.patch(
        f"/api/v1/admin/users/{uid}/status", json={"status": "active"}, headers=admin
    )
    assert back.status_code == 200 and back.json()["status"] == "active"
    assert (await client.get("/api/v1/users/me", headers=target_headers)).status_code == 200


async def test_status_change_guards(client: httpx.AsyncClient) -> None:
    await make_user(client, "other.admin@campus.edu")
    admin = await make_user(client, "guard.admin@campus.edu")
    mod = await make_user(client, "guard.mod@campus.edu")
    await _promote("guard.admin@campus.edu", UserRole.admin)
    await _promote("other.admin@campus.edu", UserRole.admin)
    await _promote("guard.mod@campus.edu", UserRole.moderator)
    async with async_session_factory() as session:
        self_id = (
            await session.execute(select(User.id).where(User.email == "guard.admin@campus.edu"))
        ).scalar_one()
        other_admin_id = (
            await session.execute(select(User.id).where(User.email == "other.admin@campus.edu"))
        ).scalar_one()

    # Moderators are read-only: no status changes.
    assert (
        await client.patch(
            f"/api/v1/admin/users/{self_id}/status", json={"status": "banned"}, headers=mod
        )
    ).status_code == 403
    # Can't change own status.
    assert (
        await client.patch(
            f"/api/v1/admin/users/{self_id}/status", json={"status": "banned"}, headers=admin
        )
    ).status_code == 422
    # Can't ban another admin.
    assert (
        await client.patch(
            f"/api/v1/admin/users/{other_admin_id}/status",
            json={"status": "banned"},
            headers=admin,
        )
    ).status_code == 403


async def test_flag_toggle(client: httpx.AsyncClient) -> None:
    admin = await make_user(client, "flag.admin@campus.edu")
    student = await make_user(client, "flag.student@campus.edu")
    await _promote("flag.admin@campus.edu", UserRole.admin)
    async with async_session_factory() as session:
        session.add(Flag(key="test_panel_flag", enabled=False, rollout_percent=100))
        await session.commit()

    assert (
        await client.patch(
            "/api/v1/admin/flags/test_panel_flag", json={"enabled": True}, headers=student
        )
    ).status_code == 403
    assert (
        await client.patch("/api/v1/admin/flags/nope", json={"enabled": True}, headers=admin)
    ).status_code == 404

    resp = await client.patch(
        "/api/v1/admin/flags/test_panel_flag",
        json={"enabled": True, "rollout_percent": 50},
        headers=admin,
    )
    assert resp.status_code == 200, resp.text
    assert resp.json() == {"key": "test_panel_flag", "enabled": True, "rollout_percent": 50}

    flags = (await client.get("/api/v1/flags")).json()
    mine = next(f for f in flags if f["key"] == "test_panel_flag")
    assert mine["enabled"] is True and mine["rollout_percent"] == 50
