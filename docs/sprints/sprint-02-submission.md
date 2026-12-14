# CLC Sprint 2 Submission — Verify the Three Core Journeys

STG-452 Collaborative Learning Community — Sprint 2 (September 28 – October 4, 2026)
Mohamed Mohamady (solo)

## Links

| What | Where |
|---|---|
| Jira board | https://mohamedsworkspace-33107169.atlassian.net/jira/software/projects/KAN/boards/1 |
| Sprint 2 epic | https://mohamedsworkspace-33107169.atlassian.net/browse/KAN-18 |
| Confluence space | https://mohamedsworkspace-33107169.atlassian.net/wiki/spaces/Trot/overview |
| Sprint 2 Plan | https://mohamedsworkspace-33107169.atlassian.net/wiki/spaces/Trot/pages/2621441 |
| Sprint 2 Report | https://mohamedsworkspace-33107169.atlassian.net/wiki/spaces/Trot/pages/2555914 |
| GitHub | https://github.com/MohamedMohamady125/trot (branch `campusconnect`) |
| Video walkthrough | https://www.loom.com/share/cd28bda13b0c4e6aba0118d0540fc0b0 |

## Sprint goal

Sprint 1 restored the full CampusConnect feature set (Marketplace, Tutoring, and Community Chats alongside Food Runs) and turned the features on behind feature flags. Sprint 2 proves those features actually work for a student, end to end: automated backend test suites plus a live walkthrough of each journey against the dev environment.

## Sprint 2 backlog and results

| Issue | Summary | Origin | Status |
|---|---|---|---|
| KAN-18 | Sprint 2 epic — verify the three core journeys end to end | New | In Progress |
| KAN-4 | Marketplace journey: post a listing, search, message the seller | Rolled over from Sprint 1 | **Done** |
| KAN-5 | Tutoring journey: search a course, ranked tutors, message one | Rolled over from Sprint 1 | **Done** |
| KAN-6 | Community chat journey: browse, join, post (with moderation) | Rolled over from Sprint 1 | **Done** |
| KAN-19 | Restore the marketplace demo data hidden during the food-only pivot | New | **Done** |
| KAN-9 | Set up Jira board, Confluence space, and instructor access | Rolled over from Sprint 1 | In Progress |

## Evidence of completion

**Automated tests.** The backend integration suites for listings, tutoring, chats, messaging, and ratings all passed — 35 tests green against a real PostgreSQL database. These suites assert the acceptance criteria that are hard to check by hand: no N+1 queries on the listings endpoint, the tutor-ranking weights (60% reputation, 30% recency, 10% responsiveness) with the neutral-prior cold start for brand-new tutors, audit-log entries on every moderation action, and cross-user authorization (a user cannot read someone else's conversation).

**Live end-to-end run.** 13 checks passed against the running dev API with seeded users:

- *Marketplace (KAN-4):* a seller posted a listing (201), a buyer found it via full-text search, opened the listing detail, opened a conversation with the seller (201), and sent a message (201). A third user was correctly blocked (403) from reading that conversation.
- *Tutoring (KAN-5):* course autocomplete returned matches, the ranked tutor endpoint returned scores in descending order, and messaging the top tutor succeeded (201).
- *Chats (KAN-6):* the chat directory listed five rooms; a user joined an open room (201) and posted a message (201).

**Data restore (KAN-19).** All 40 marketplace seed listings that the earlier food-only cleanup had soft-removed are active again with fresh 90-day expiries, so the Market tab renders the full browse grid in the dev build.

## Challenges this sprint

1. **Empty Market tab.** The restored Marketplace rendered empty because the food-only cleanup had soft-removed every seed listing. Diagnosed in the database and fixed under KAN-19 before verification could start.
2. **Local environment conflicts.** A host-native PostgreSQL shadows the Docker database on localhost (fixed by connecting over the machine's LAN address), and port 8000 belongs to another project (the dev API runs on port 8010). Both are documented in the sprint plan.
3. **External dependency.** KAN-9 cannot close until the instructor accepts the Jira and Confluence invitations — outside the project's control, so the task rolled from Sprint 1 and may roll again.

## Timeline

- Project start: September 8, 2026
- Sprint 1 (restore full CampusConnect): September 8 – 20, 2026 — submitted
- **Sprint 2 (verify the three journeys): September 28 – October 4, 2026 — this submission**
- Next: Sprint 3 (Benchmark), due October 18, 2026 — polish the journeys in the mobile UI and measure the tap budgets (sell in 5 taps, find a tutor in 4, join a chat in 3)
