# ADR-0002: Reverse the food-only pivot — Trot is the whole-campus platform

Status: Accepted
Date: 2026-12-02
Supersedes: the undocumented "runs-first / food-only" product narrowing (never recorded as an ADR; it drifted in via feature-flag defaults and launch copy).

## Context

The project began (STG-451 / build spec §1) as **CampusConnect**: a verified-student
campus platform unifying three needs behind one identity and one reputation —
**Marketplace, Peer Tutoring, Community Chats** — later joined by a fourth pillar,
**Food Runs**.

For the initial GCU launch the product was narrowed to **food runs only**, rebranded
**Trot**, and shipped that way (feature flags default to `tab_food_runs` only;
Marketplace/Tutoring/Chats hidden behind `tab_marketplace` / `tab_tutoring` /
`tab_chats`). Crucially, **the other three features were never deleted** — they remain
fully built and wired in the codebase; only their tabs are flagged off.

The product owner has decided the food-only narrowing was premature and wants the full
multi-feature vision restored.

## Decision

1. **Reverse the food-only pivot.** Trot is a whole-campus platform, not a food-delivery
   app. The four features are **co-equal pillars** under one verified-student identity and
   one portable reputation score:
   **Marketplace · Peer Tutoring · Community Chats · Food Runs.**

2. **Keep the name "Trot."** The pivot was about scope, not brand. Trot is trademark-cleared
   (see naming history) and already carries equity: logo, the 8-email lifecycle program,
   `trot.website`, the social kit, and GCU launch recognition. "Trot" is broadened in
   meaning from "trot the food over" to **"get anything moving on campus"** — buy/sell,
   find a tutor, join the conversation, grab a food run. No name search is re-run.

3. **Branch model.** Work proceeds on the `campusconnect` git branch. The frozen food-only
   build is preserved on the `trot` branch (commit `7c62f5c`) as a fallback copy.

4. **Reactivate, don't rebuild.** Because the features already exist, restoration is:
   resolve the nav ceiling, flip the feature flags, QA each journey, and reset the
   positioning copy — not new feature construction.

## Consequences

- **Navigation.** With all four pillars enabled the bottom nav would hit six tabs; Material 3
  caps usable bottom-nav destinations at five. Resolved in Sprint 1 T1: **My Runs was folded
  into the Runs tab** as a `Feed | My Runs` segment (`RunsHomeScreen`), so the full layout is
  Runs · Market · Tutors · Chats · Profile = 5. (Commit `24b152b`.)

- **Feature flags.** `tab_marketplace`, `tab_tutoring`, `tab_chats` must be enabled (DB rows
  via `GET /api/v1/flags`) in each environment to surface the pillars. The safe default stays
  food-runs-only so a flag-load failure never resurrects half-QA'd tabs.

- **Positioning / copy.** Landing page, app-store listing, and email copy currently say
  "food runs"; they must be rewritten to the four-pillar, trust-first story. Tracked as
  Sprint 1 T6 follow-up.

- **Risk carried forward.** The GCU dining-contract / vendor-solicitation shutdown risk noted
  during naming still applies to the food-runs pillar specifically; broadening the platform
  arguably reduces single-point dependence on it.

## References

- Build spec `CLAUDE.md` §1 (product vision), §14 (milestones).
- Sprint 1 plan: `docs/sprints/sprint-01.md`.
- Naming clearance history: product memory (Trot chosen 2026-10-10).
