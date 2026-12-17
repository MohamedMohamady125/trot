# Sprint 5 Submission — Leave Cleanly, Fix What Real Users Find

STG-452 Collaborative Learning Community — Sprint 5 (November 9 – 15, 2026)
Mohamed Mohamady (solo)

## Links

| What | Where |
|---|---|
| Jira board | https://mohamedsworkspace-33107169.atlassian.net/jira/software/projects/KAN/boards/1 |
| Sprint 5 epic | https://mohamedsworkspace-33107169.atlassian.net/browse/KAN-29 |
| Confluence space | https://mohamedsworkspace-33107169.atlassian.net/wiki/spaces/Trot/overview |
| Sprint 5 Plan | https://mohamedsworkspace-33107169.atlassian.net/wiki/spaces/Trot/pages/3473409 |
| Sprint 5 Report | https://mohamedsworkspace-33107169.atlassian.net/wiki/spaces/Trot/pages/3506177 |
| Account deletion page (live) | https://trot.website/delete-account |
| GitHub | https://github.com/MohamedMohamady125/trot (branch `campusconnect`) |
| Video walkthrough | https://www.loom.com/share/fadc8b81cbde4bcebcec482863071748 |

## Sprint goal

Deliver account deletion with personal-data scrubbing — the top item from Sprint 4's long-term implications analysis — then put the whole app in front of two live users at once, fix everything that session catches, apply the Laws of UX across every screen, and ship release 1.1.0 to the stores and production.

## Sprint 5 backlog and results

| Issue | Summary | Origin | Status |
|---|---|---|---|
| KAN-29 | Sprint 5 epic — let students leave cleanly, fix what real users find | New | In Progress |
| KAN-30 | Let students delete their account and scrub their personal data | From risk analysis (data accumulation) | **Done** |
| KAN-31 | Run a live two-user test of every flow and fix what it catches | New | **Done** |
| KAN-32 | Apply the Laws of UX across every screen | New | **Done** |
| KAN-33 | Ship release 1.1.0 to the stores and production | New | **Done** |
| KAN-9 | Set up Jira board, Confluence space, and instructor access | Rolled over | In Progress |

## Account deletion (KAN-30)

In-app, password-confirmed deletion from the security screen (`POST /api/v1/users/me/delete`). The scrub runs in one transaction (`AuthService.delete_account`): email replaced with a tombstone address so the real address is freed for re-registration, password randomized, display name set to "Deleted user", bio/major/year/avatar/payment handle blanked, sessions and push tokens revoked, pending verification codes purged. Ratings, runs, and messages survive for the other party as "Deleted user" — one student's exit cannot erase another student's history. Public explainer at https://trot.website/delete-account with an email path for students who can no longer sign in.

## Two-user pass and fix batch (KAN-31)

Two live logged-in accounts side by side through every cross-user flow: food runs end to end (post → attach order → accept → at store → deliver → rate), marketplace messaging, group chats, reporting. Every defect fixed in its own commit, then the scripted suite re-run green: **104/104 checks pass**. Highlights:

- Login rate limiting counted successful logins toward lockout — now only failed attempts consume the limit, keyed by IP + account (`67189c1`).
- Accepted orders had no way out — escape hatches for accepted orders and at-store cancel (`866704b`).
- Chat messages carried no sender identity — sender names, author self-delete, leave-group (`d1e30ee`, `80c7654`).
- Listing/tutoring conversations could reference missing context — now validated as real (`e56f5f4`).
- Reports wired end to end, no-show orders ratable, "leaving now" runs stay in the feed until hard expiry (`49776e7`, `9e2bf48`).

## Laws of UX pass (KAN-32)

One deliberate design pass over every screen (`b494cf8`), each change named by its law: proximity and common region (grouped controls), Von Restorff (one standout action per screen), Hick's law (fewer choices, defaults absorb the rest), Fitts's law (large targets in the thumb zone). Analyzer, formatter, and widget tests stayed green.

## Release 1.1.0 (KAN-33)

Version 1.1.0+22 (`4c77d27`): iOS and Android store builds uploaded, production API redeployed with the fix batch, release journaled in `docs/RUN_LOG.md` (`31565d2`). Shipped after KAN-31 and KAN-32 landed, per the dependency order.

## Challenges this sprint

1. **Bugs only two users can find:** the rate-limit bug, orphan conversation contexts, and stuck accepted orders were all invisible to single-account testing; the two-user session found them in one afternoon. This is why KAN-31 existed.
2. **Scope decision:** realtime messaging (a Sprint 4 candidate) was deliberately deferred — the fix batch outranked a transport upgrade. Documented in the plan; the `realtime` flag stays dark.
3. **External dependency:** KAN-9 still waits on instructor acceptance of the Jira and Confluence invitations and rolls with the sprint.

## Timeline

- Sprint 1 (restore full CampusConnect): September 8 – 20, 2026 — submitted
- Sprint 2 (verify the three journeys): September 28 – October 4, 2026 — submitted
- Sprint 3 (Benchmark — frictionless journeys, risk and impact): October 12 – 18, 2026 — submitted
- Sprint 4 (publish the rules, prove the speed): October 19 – November 1, 2026 — submitted
- **Sprint 5 (leave cleanly, fix what real users find): November 9 – 15, 2026 — this submission**
- Next: Sprint 6, due November 29, 2026 — realtime messaging behind the `realtime` flag; Technology Showcase Poster
