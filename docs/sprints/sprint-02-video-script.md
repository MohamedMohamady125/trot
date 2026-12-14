# Sprint 2 Video Script (teleprompter)

Lines in [brackets] = do. Plain lines = say. About 3–4 minutes total.

Before recording, open four tabs in order:

1. Jira board: https://mohamedsworkspace-33107169.atlassian.net/jira/software/projects/KAN/boards/1
2. Confluence Sprint 2 Report: https://mohamedsworkspace-33107169.atlassian.net/wiki/spaces/Trot/pages/2555914
3. iPhone simulator, logged in as ava0 (app already running)
4. GitHub commits: https://github.com/MohamedMohamady125/trot/commits/campusconnect

---

[Tab 1 — Jira board]

Hi, I'm Mohamed Mohamady, and this is my Sprint 2 update for CampusConnect.

Quick recap: Sprint 1 restored the full feature set — Marketplace, Tutoring, and Community Chats — and turned them on behind feature flags. Sprint 2 was about proving those features actually work for a student, end to end.

Here's the board. The Sprint 2 epic is KAN-18. It holds the three verification stories that rolled over from Sprint 1 — that's normal Agile rollover — plus one new task we discovered during the Sprint 1 demo.

[Click KAN-4]

Each story is written as a user story with acceptance criteria. This one verifies the marketplace journey: post a listing, search for it, message the seller. It's Done, and the comment at the bottom shows the evidence: the automated test suites passed, and a live end-to-end run against the dev environment passed, including a security check — a third user gets blocked with a 403 when they try to read someone else's conversation.

[Go back, click KAN-19]

This is the new task. When we turned the Marketplace back on, the tab was empty — the earlier food-only cleanup had hidden all 40 demo listings. We restored them, so the browse grid works again. Documenting a problem like this early is exactly what the sprint process is for.

[Tab 2 — Confluence Sprint 2 Report]

All of this is documented in Confluence. The Sprint 2 Report has the results table, the evidence — 35 automated tests green, 13 live end-to-end checks passed — the challenges we hit and how we handled them, and the plan for what's still open.

[Tab 3 — Simulator]

Now the app itself. I'm logged in as a verified student.

[Tap Market tab]

The Marketplace — this grid was empty at the start of the sprint. Now all 40 listings are back.

[Tap any listing]

Listing detail, seller card with their reputation, and a Message Seller button. That whole flow is what KAN-4 verified end to end.

[Back. Tap Tutors tab, type CS140 in the search]

Tutoring: I type a course code and get a ranked list. The ranking blends reputation, how recently the tutor took the course, and responsiveness — and the tests prove a brand-new tutor doesn't get buried at the bottom just for having no ratings yet.

[Tap Chats tab]

And Community Chats: a directory of rooms you can join and post in, with moderation tools behind it — every moderator action writes an audit-log entry.

[Tab 4 — GitHub commits]

All the work is on GitHub on the campusconnect branch, in small conventional commits.

What's left: one task rolls forward — instructor access to Jira and Confluence, which closes as soon as the invitations are accepted. Sprint 3 is the Benchmark sprint: polishing these three journeys in the UI and measuring them against the tap budgets — sell in five taps, find a tutor in four, join a chat in three.

That's Sprint 2. Thanks for watching.
