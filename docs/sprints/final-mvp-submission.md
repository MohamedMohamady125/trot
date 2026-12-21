# Final MVP Submission — CampusConnect (Trot)

STG-452 Benchmark — Final Minimum Viable Product (December 14 – 20, 2026)
Mohamed Mohamady (solo)

## Links

| What | Where |
|---|---|
| Jira board | https://mohamedsworkspace-33107169.atlassian.net/jira/software/projects/KAN/boards/1 |
| Final MVP epic | https://mohamedsworkspace-33107169.atlassian.net/browse/KAN-38 |
| Confluence space | https://mohamedsworkspace-33107169.atlassian.net/wiki/spaces/Trot/overview |
| Final MVP Plan | https://mohamedsworkspace-33107169.atlassian.net/wiki/spaces/Trot/pages/4554763 |
| Final MVP Report | https://mohamedsworkspace-33107169.atlassian.net/wiki/spaces/Trot/pages/4620289 |
| Project Completion Audit | https://mohamedsworkspace-33107169.atlassian.net/wiki/spaces/Trot/pages/3997697 |
| GitHub | https://github.com/MohamedMohamady125/trot (branch `campusconnect`) |
| Video presentation | https://www.loom.com/share/35c6a9eb8f6b4a689a75fad778398841 |

## Sprint goal

Prepare and deliver the final submission and presentation of the capstone. The product has been complete and verified since the Sprint 6 audit; this sprint packages it — a clean, rehearsed end-to-end demo, a final report telling the engineering story, and the presentation video the Benchmark requires.

## Final MVP backlog and results

| Issue | Summary | Status |
|---|---|---|
| KAN-38 | Final MVP epic — present the finished product and the story of how it was built | In Progress (closes with this submission) |
| KAN-39 | Verify the full product demo end to end on a clean environment | **Done** |
| KAN-40 | Write the final MVP report: process, practices, design decisions, recommendations | **Done** |
| KAN-41 | Record and submit the final presentation video | In Progress (closes with the video link) |
| KAN-9 | Set up Jira board, Confluence space, and instructor access | In Progress (rolled; closes on acceptance) |

## The product as shipped

CampusConnect (branded Trot) — a mobile-first platform exclusively for verified students of one campus: peer-to-peer food runs, a student marketplace, peer tutoring matched by course, and moderated community chats behind one verified .edu identity with one portable reputation. Release 1.1.0 (iOS and Android store builds, production cloud API). Verified at submission: 129 backend tests passed, 79 app tests passed, k6 p95 55.26 ms vs a 250 ms budget (0 failed of 1,041 requests), 104/104 cross-user QA checks.

## Design decisions revisited (required by the Benchmark)

1. **Payment QR codes → tap-to-pay deep links.** The QR hand-off confused both parties and invited payment disputes; a tap now opens the payment app directly. Payment confusion disappeared from QA sessions.
2. **Rate limiting counted successful logins (unexpected outcome).** Found only in the live two-user session: users could lock themselves out by logging in correctly. Now only failed attempts count, keyed by IP + account. Brute-force protection kept, zero false lockouts since.
3. **Realtime messaging deferred for smart polling.** The transport upgrade lost to the two-user fix batch on priority. Polling feels instant at campus scale (p95 55 ms); the server WebSocket waits dark behind its flag, so enabling it later needs no redesign.
4. **Reputation switched to a Bayesian average.** Raw averages let two 5★ ratings outrank two hundred 4.8★ ratings; the prior (C = 8, global mean) eliminated small-sample gaming while the neutral prior keeps new tutors ranked fairly.

## Future recommendations

1. Enable the realtime WebSocket transport when adoption grows — the server side already exists behind the `realtime` flag.
2. Scheduled tutoring sessions — availability calendars and booking to close the loop from match to session.

## Course timeline — complete

- Sprints 1–6 (Sep 8 – Nov 29, 2026): all submitted; all six sprint epics Done on the board.
- Technology Showcase Poster: submitted (~/Desktop/Showcase_Poster.pdf).
- **Benchmark Final MVP (Dec 14 – 20, 2026): this submission — the last deliverable of the capstone.**
