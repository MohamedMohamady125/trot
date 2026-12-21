# Final MVP Video Script (teleprompter)

Lines in [brackets] = do. Plain lines = say. About 7–8 minutes. This is the Benchmark video — it must cover: product demo, iterative process, implementation practices and why, design decisions revisited with effectiveness, and 1–2 future recommendations.

Before recording, prepare (ask Claude to set this up):

1. iPhone simulator, app running, logged in as ava0, fresh demo runs in the feed
2. Tab 1 — Jira board: https://mohamedsworkspace-33107169.atlassian.net/jira/software/projects/KAN/boards/1
3. Tab 2 — Final MVP Report: https://mohamedsworkspace-33107169.atlassian.net/wiki/spaces/Trot/pages/4620289
4. Terminal with both test suites finished and visible (129 passed / All tests passed!)

---

## Part 1 — The demo (≈3 minutes)

[Simulator, Runs tab]

Hi, I'm Mohamed Mohamady. This is my final capstone presentation for CampusConnect, branded Trot — a platform exclusively for verified students of one campus, where one verified identity carries one reputation across everything you do.

This is the live product, release one-point-one-point-oh — the same build that went to the iOS and Android stores.

[Scroll the Runs feed slowly]

Food runs: a student already heading to a campus dining spot posts a run, and classmates attach orders for a small fee. Every pickup spot is a verified on-campus location. Here's a live run to Chick-fil-A on Lopes Way — I can request a spot in two taps.

[Tap into the run, show Request a spot, go back]

[Market tab]

The marketplace: listings with photos, full-text search with filters, and in-app messaging with the seller — posting a listing takes five taps or fewer; that budget is measured, not aspirational.

[Tutors tab, type a course code]

Peer tutoring: type a course code, get tutors ranked by a weighted score — sixty percent reputation, thirty percent how recently they took the course, ten percent responsiveness — with a neutral prior so a brand-new tutor isn't buried for having no ratings yet.

[Chats tab, open a group]

And community chats with real moderation: reporting, mute, ban, delete — every moderation action audit-logged.

[Profile briefly]

One profile, one reputation, shown everywhere — and full account deletion with personal-data scrubbing, because trust includes the exit.

## Part 2 — The iterative process (≈1 minute)

[Tab 1 — Jira board]

How it was built: six biweekly Scrum sprints, solo, every task on this board with acceptance criteria and closing evidence in its comments. Sprint one restored the platform on a green build; two verified the core journeys end to end; three measured journey friction and did the risk analysis; four published the terms of service and proved the performance budget; five shipped account deletion, ran a live two-user test, and released one-one-oh; six audited every goal against the running product and closed the board. The pattern that mattered: each sprint turned the previous sprint's analysis into committed tasks.

## Part 3 — Implementation practices and why (≈1 minute)

[Terminal — show the test output]

The practices that held it together. Contract-first: the API's Pydantic schemas generate the OpenAPI contract, and the Flutter client is generated from that contract — the app cannot silently drift from the API. A layered backend — router, service, repository — kept logic testable: one hundred twenty-nine backend tests and seventy-nine app tests, green at submission, gated in CI with strict typing and linting. And feature flags: unfinished work ships dark, so the main branch is always releasable.

## Part 4 — Design decisions revisited (≈2 minutes)

[Tab 2 — Final MVP Report, scroll to Design decisions revisited]

Four decisions that changed along the way, and whether they worked.

First, payment QR codes. The original hand-off had the requester showing a QR code to the runner — in testing it confused both sides and invited disputes. I removed it for tap-to-pay deep links: one tap opens the payment app with the amount. Payment confusion disappeared from QA sessions.

Second, an unexpected outcome: login rate limiting counted successful logins. Log in correctly a few times and you'd lock yourself out. Only a live two-user session caught it. The fix counts only failed attempts, keyed by IP plus account — brute-force protection stayed, false lockouts went to zero. The lesson justified the whole two-user testing approach.

Third, realtime messaging. The WebSocket transport competed with the two-user fix batch for the same sprint, and the fixes won. Polling ships, and at campus scale it feels instant — the API answers in fifty-five milliseconds at the ninety-fifth percentile. The server WebSocket waits behind a feature flag, so flipping it on later needs no redesign. A decided deferral, not a loose end.

Fourth, reputation. With raw averages, a new account with two five-star ratings outranked a veteran with two hundred four-point-eights. I switched to a Bayesian average with a prior strength of eight anchored to the global mean — small-sample gaming is gone, and new users still get a fair neutral start.

## Part 5 — Future recommendations and close (≈1 minute)

Two recommendations. One: enable the realtime transport when adoption grows — the server side exists behind the flag; the client transport is the remaining work. Two: scheduled tutoring — availability calendars and booking, closing the loop from match to session.

Everything is documented: the Final MVP Report, the Project Completion Audit, and six sprint reports on Confluence; evidence on every Jira task; all code on GitHub on the campusconnect branch.

That's CampusConnect. Thank you.
