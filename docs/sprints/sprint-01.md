# CampusConnect — Sprint 1 Plan

**Sprint length:** 2 weeks (biweekly, Agile per STG-451 follow-on course)
**Branch:** `campusconnect` (full-feature line; `trot` branch is the frozen food-only copy)
**Tools:** Jira (board + sprint), Confluence (docs), GitHub (code)

---

## Sprint goal

Restore the full CampusConnect product vision — **Marketplace + Peer Tutoring + Community Chats + Food Runs** behind one verified-student identity — by reactivating the already-built features that were hidden for the food-only "Trot" launch, and resolving the blockers that prevent them running together.

## Grounding facts (verified in code, not assumed)

- All four feature modules already exist and are wired on `campusconnect`: `marketplace`, `tutoring`, `chats`, `food_runs` (plus `messaging`, `notifications`, `profile`, `admin`, `reports`).
- Marketplace/Tutoring/Chats are **hidden behind server feature flags**, not deleted. Flag keys: `tab_marketplace`, `tab_tutoring`, `tab_chats` (default enabled = `tab_food_runs` only). Flags come from `GET /api/v1/flags` (DB rows).
- **Blocker (documented in `apps/mobile/lib/core/router/app_router.dart:300`):** Material 3 bottom nav caps at 5 destinations. All flags on today = 6 tabs (Runs, My Runs, Market, Tutors, Chats, Profile). Must restructure before enabling market+tutors+chats together.
- Backend milestones m1–m10 tagged and present; the three core journeys J1/J2/J3 defined in `CLAUDE.md`.

## Scope (in)

Reactivation, nav restructure, end-to-end QA of each restored journey, and the vision/positioning reset off food-only. No new feature invention this sprint.

## Scope (out)

Monetization toggles, realtime WebSocket default-on, new feature modules. These stay as-is (flagged off).

---

## Tasks (candidate Jira issues — assign one owner each)

| # | Type | Task | DoD | Est |
|---|------|------|-----|-----|
| T1 | Story | **Nav restructure:** fold **My Runs** into the Runs screen (or under Profile) so the bottom nav is ≤5 with all feature flags on | `flutter analyze` clean; nav shows ≤5 tabs with all flags on; My Runs still reachable; widget test updated | M |
| T2 | Task | Enable `tab_marketplace`/`tab_tutoring`/`tab_chats` in a **dev/staging** flags env; verify router redirect guard + tab visibility | All three tabs appear and route; guard still bounces when a flag is off | S |
| T3 | Story | **QA J1 (Marketplace):** post listing → browse/search/filter → detail → message seller | E2E passes; no N+1 on `GET /listings`; image upload+moderation gate works | M |
| T4 | Story | **QA J2 (Tutoring):** course autocomplete → ranked tutor list → message tutor | E2E passes; ranking weights + neutral-prior cold-start verified by unit tests | M |
| T5 | Story | **QA J3 (Chats):** directory → join → post; mod delete/mute/ban with AuditLog | E2E passes; moderation writes audit entries | M |
| T6 | Story | **Vision/positioning reset:** decide product name + one-line positioning (full CampusConnect vs food-only Trot); update landing + store copy | Decision recorded in ADR; landing/store copy updated | M |
| T7 | Task | **ADR + docs:** write ADR for the un-pivot (reverse food-only); update `docs/RUN_LOG.md`; mirror this plan to Confluence | ADR committed; Confluence vision page live | S |
| T8 | Task | **Process setup (meta):** Jira board created, sprint populated, instructor invited; Confluence space created; GitHub linked | Instructor has access to Jira + Confluence; board reflects T1–T7 | S |

Est: S ≈ ≤1 day, M ≈ 2–3 days.

## Suggested order

T8 (process) and T7 (ADR) early → T1 (nav, unblocks everything) → T2 (enable flags) → T3/T4/T5 (QA in parallel across owners) → T6 (positioning, can run parallel).

## Risks / open questions for the instructor

- Scope of "doable in one sprint" for a team of N — confirm team size to size T3–T5 across owners.
- Product-name decision (T6) may need a stakeholder call; document early, don't block code on it.
- 6-tab nav: confirm preferred restructure (fold My Runs into Runs tab vs move to Profile).
