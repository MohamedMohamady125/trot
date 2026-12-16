# Sprint 4 Submission — Publish the Rules, Prove the Speed

STG-452 Collaborative Learning Community — Sprint 4 (October 19 – November 1, 2026)
Mohamed Mohamady (solo)

## Links

| What | Where |
|---|---|
| Jira board | https://mohamedsworkspace-33107169.atlassian.net/jira/software/projects/KAN/boards/1 |
| Sprint 4 epic | https://mohamedsworkspace-33107169.atlassian.net/browse/KAN-24 |
| Confluence space | https://mohamedsworkspace-33107169.atlassian.net/wiki/spaces/Trot/overview |
| Sprint 4 Plan | https://mohamedsworkspace-33107169.atlassian.net/wiki/spaces/Trot/pages/3342337 |
| Sprint 4 Report | https://mohamedsworkspace-33107169.atlassian.net/wiki/spaces/Trot/pages/3375105 |
| Terms of Service (live) | https://trot.website/terms.html |
| GitHub | https://github.com/MohamedMohamady125/trot (branch `campusconnect`) |
| Video walkthrough | https://www.loom.com/share/1eb08474d5be4a01972b4ecdcb83f896 |

## Sprint goal

Sprint 3's legal analysis surfaced a gap: the platform promised safety but had no published rules. Sprint 4 closes that gap and proves the other half of trust — speed. Publish the Terms of Service with a prohibited-items policy and link it from the app, measure the API against its p95 latency budget under load, put the admin moderation panel on live production data behind a login, and verify every pickup spot is a real on-campus location.

## Sprint 4 backlog and results

| Issue | Summary | Origin | Status |
|---|---|---|---|
| KAN-24 | Sprint 4 epic — publish the platform rules and prove the speed budget | New | In Progress |
| KAN-25 | Publish the Terms of Service with a prohibited-items policy and link it from sign-up | From Sprint 3 legal analysis | **Done** |
| KAN-26 | Prove the API meets its speed budget with a load test | New (spec performance budget) | **Done** |
| KAN-27 | Put the admin panel on live production data behind a login | New | **Done** |
| KAN-28 | Verify every pickup spot is a real on-campus location | New | **Done** |
| KAN-9 | Set up Jira board, Confluence space, and instructor access | Rolled over | In Progress |

## Terms of Service (KAN-25)

Live at https://trot.website/terms.html, in plain language: eligibility (verified campus email, 18+, no impersonation), how food runs and off-app payments work, assumption of risk for food and allergens, and the Community rules — the prohibited-items policy the Sprint 3 legal analysis called for: no illegal goods or activity of any kind including alcohol and age-restricted products, no fraud or fake payment proofs, no harassment, no dishonest ratings, no scraping or account intrusion. The sign-up screen links the terms before an account is created (`register_screen.dart`); the profile screen links them for existing users; `kTermsUrl` in `apps/mobile/lib/core/legal.dart` is the single source of truth.

## Performance pass (KAN-26)

The product spec budgets 95% of API requests under 250 ms. The k6 load test (`infra/k6/smoke.js`, `make k6-smoke`) drove 5 concurrent virtual users for 30 seconds through the authenticated hot path — health, flags, runs feed, food spots, drop-offs, my runs.

| Metric | Result | Threshold |
|---|---|---|
| Requests | 1,041 | — |
| Failed requests | 0 (0.00%) | < 1% |
| Median latency | 4.5 ms | — |
| p90 latency | 18.94 ms | — |
| **p95 latency** | **55.26 ms** | **< 250 ms — PASS** |

Why it passes: fully async request path (SQLAlchemy async + asyncpg), cursor pagination on every list endpoint, gzip on responses over 1 KB, indexed feed queries. The thresholds are coded into the script, so any future regression fails the run loudly — a release gate, not a one-off check.

## Admin panel on live data (KAN-27)

Every view — overview metrics, users, reports queue, broadcast, email log, feature flags — reads from the production API; the last hardcoded demo number is gone. A login overlay gates the panel, admin-only endpoints reject non-admin tokens, and user status changes write audit-log entries. The moderation trail the Sprint 3 analysis relies on is real.

## Verified campus map (KAN-28)

All off-campus food spots removed and deactivated on API boot so stale rows cannot resurface; drop-off points audited against the real GCU campus — fake halls removed, misnamed buildings corrected, duplicates merged.

## Challenges this sprint

1. **Writing rules students will read:** the first ToS draft read like boilerplate; rewritten in plain language, since a policy nobody reads mitigates nothing.
2. **Honest load numbers:** the load test logs in as a seeded student and exercises the authenticated feed — testing only unauthenticated health endpoints would have inflated the result.
3. **External dependency:** KAN-9 still waits on instructor acceptance of the Jira and Confluence invitations and rolls with the sprint.

## Timeline

- Sprint 1 (restore full CampusConnect): September 8 – 20, 2026 — submitted
- Sprint 2 (verify the three journeys): September 28 – October 4, 2026 — submitted
- Sprint 3 (Benchmark — frictionless journeys, risk and impact): October 12 – 18, 2026 — submitted
- **Sprint 4 (publish the rules, prove the speed): October 19 – November 1, 2026 — this submission**
- Next: Sprint 5, due November 15, 2026 — account deletion with personal-data scrubbing; realtime messaging behind the `realtime` flag
