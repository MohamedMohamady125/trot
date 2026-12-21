# Sprint 6 Submission — Finalization: Every Goal Verified, Board Closed

STG-452 Collaborative Learning Community — Sprint 6 (November 23 – 29, 2026)
Mohamed Mohamady (solo)

## Links

| What | Where |
|---|---|
| Jira board | https://mohamedsworkspace-33107169.atlassian.net/jira/software/projects/KAN/boards/1 |
| Sprint 6 epic | https://mohamedsworkspace-33107169.atlassian.net/browse/KAN-34 |
| Confluence space | https://mohamedsworkspace-33107169.atlassian.net/wiki/spaces/Trot/overview |
| Sprint 6 Plan | https://mohamedsworkspace-33107169.atlassian.net/wiki/spaces/Trot/pages/3964929 |
| Project Completion Audit | https://mohamedsworkspace-33107169.atlassian.net/wiki/spaces/Trot/pages/3997697 |
| Sprint 6 Report | https://mohamedsworkspace-33107169.atlassian.net/wiki/spaces/Trot/pages/4030465 |
| GitHub | https://github.com/MohamedMohamady125/trot (branch `campusconnect`) |
| Video walkthrough | https://www.loom.com/share/ee7c86f85da44960a60a23b3735cfc01 |

## Sprint goal

Simultaneously finalize design and implementation: audit every goal set since STG-451 against what actually shipped, verify each with running evidence, close out the Jira board so it reads as the project's true final story, and put the one open scope decision — realtime messaging — on the record as a documented deferral rather than a loose end.

## Sprint 6 backlog and results

| Issue | Summary | Origin | Status |
|---|---|---|---|
| KAN-34 | Sprint 6 epic — finalize the project: verify every goal, close the board | New | In Progress (closes with this submission) |
| KAN-35 | Audit every STG-451 goal and verify completion with evidence | Assignment requirement | **Done** |
| KAN-36 | Close out the board — every prior epic Done, open items justified | New | **Done** |
| KAN-37 | Decide the realtime launch posture and put it on the record | Rolled scope decision | **Done** |
| KAN-9 | Set up Jira board, Confluence space, and instructor access | Rolled over | In Progress |

## The completion audit (KAN-35)

Every goal since the previous course — verified campus identity, secure authentication with rate limiting, the three core journeys inside their tap budgets, the food-runs hero feature, Bayesian reputation that resists small-sample gaming, in-app messaging, moderation and reporting with audit logging, published terms of service and community rules, the performance budget, admin operations, account deletion with personal-data scrubbing, the Laws-of-UX design pass, and the shipped 1.1.0 release — is mapped to its implementation and verifying evidence on the Project Completion Audit page in Confluence.

Fresh verification runs at audit time:

- Backend suite: `pytest` — **129 passed** (unit + integration against a real Postgres).
- App suite: `flutter test` — **79 passed**, zero analyzer warnings.
- Performance gate: k6 smoke — 1,041 requests, 0 failed, **p95 55.26 ms** against the 250 ms budget.

## The board close-out (KAN-36)

All five prior sprint epics (KAN-1, KAN-18, KAN-20, KAN-24, KAN-29) are Done with their tasks closed and evidence comments in place. The only open items on the board are this sprint's epic — which closes with this submission — and instructor access (KAN-9), which closes on invitation acceptance. Nothing is open without a stated reason.

## The realtime decision (KAN-37)

v1 ships with smart polling. The server WebSocket endpoint exists behind the `realtime` feature flag, seeded off; the client transport is future work gated on real scale pressure. The two-user test in Sprint 5 showed polling already feels instant at campus scale, and the flag architecture means enabling the server side later requires no redesign. An undecided feature is a loose end; a decided deferral is a design — this one is now on the record in Jira and Confluence.

## Challenges this sprint

1. **Resisting last-sprint feature creep:** flipping the realtime flag for the demo was tempting. The audit discipline — ship only what is verified — kept the final sprint about completion, not plumbing.
2. **External dependency:** KAN-9 remains the single open thread, waiting on instructor acceptance of the Jira and Confluence invitations.

## Timeline

- Sprint 1 (restore full CampusConnect): September 8 – 20, 2026 — submitted
- Sprint 2 (verify the three journeys): September 28 – October 4, 2026 — submitted
- Sprint 3 (Benchmark — frictionless journeys, risk and impact): October 12 – 18, 2026 — submitted
- Sprint 4 (publish the rules, prove the speed): October 19 – November 1, 2026 — submitted
- Sprint 5 (leave cleanly, fix what real users find): November 9 – 15, 2026 — submitted
- **Sprint 6 (finalization — every goal verified, board closed): November 23 – 29, 2026 — this submission**
- Next: Benchmark Final MVP, due December 20, 2026
