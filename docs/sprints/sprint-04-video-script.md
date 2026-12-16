# Sprint 4 Video Script (teleprompter)

Lines in [brackets] = do. Plain lines = say. About 5 minutes.

Before recording, prepare:

1. Tab 1 — Jira board: https://mohamedsworkspace-33107169.atlassian.net/jira/software/projects/KAN/boards/1
2. Tab 2 — Terms of Service: https://trot.website/terms.html
3. Terminal, in the repo, with the API running on port 8010 and this command typed but not yet run:
   `k6 run infra/k6/smoke.js -e BASE_URL=http://localhost:8010 -e LOGIN_EMAIL=ava0@campus.edu -e LOGIN_PASSWORD='Password123!'`
4. Tab 3 — Admin panel: https://trot.website/admin (logged out, so the login overlay shows)
5. iPhone simulator, app running, logged out (so you can show the sign-up terms link)
6. Tab 4 — Sprint 4 Report: https://mohamedsworkspace-33107169.atlassian.net/wiki/spaces/Trot/pages/3375105

---

## Part 1 — The sprint and its vision

[Tab 1 — Jira board]

Hi, I'm Mohamed Mohamady. This is my Sprint 4 video for CampusConnect.

The vision thread: Sprint 3's risk analysis found that the platform promised safety but had no published rules — and a performance budget nobody had measured. Trust has two halves: students need to know the rules, and the app has to be fast enough that they actually use it. Sprint 4 delivered both.

Here's the board. The Sprint 4 epic is KAN-24, with four tasks done and one rolled over. Each task's comment holds its evidence — a live URL, test numbers, or commits.

## Part 2 — The published rules (KAN-25)

[Click KAN-25, show the acceptance criteria and evidence comment]

First task: the Terms of Service with a prohibited-items policy. This closes the exact gap the legal analysis named.

[Tab 2 — terms.html, scroll slowly]

Here it is, live on the website, written in plain language — because a policy a student never reads mitigates nothing. Eligibility: verified campus email, one account per person. How food runs work: payments between students stay off-app, so the platform never holds money. And the Community rules — this is the prohibited-items policy: no illegal goods of any kind, including alcohol and age-restricted products, no fraud or fake payment proofs, no harassment, no dishonest ratings.

[Simulator — open the sign-up screen, point at the terms notice]

And here's how it connects: the sign-up screen links these terms before the account is created, and the profile screen links them for existing users. One constant in the code holds the URL, so the app and website can never drift apart.

## Part 3 — The speed proof (KAN-26)

[Terminal — hit Enter on the k6 command, talk while it runs]

Second task: prove the speed budget. The spec says 95 percent of API requests must answer in under 250 milliseconds. This is k6 driving five concurrent virtual users for thirty seconds, logged in as a real student, through the hot path — the runs feed, food spots, drop-offs, my runs. The thresholds are coded into the script: if p95 goes over 250 milliseconds or more than one percent of requests fail, the run fails loudly.

[When it finishes, point at the summary lines]

There's the result: over a thousand requests, zero failures, and p95 around 55 milliseconds — the budget is 250, so that's more than four times headroom. Why it's fast: the whole request path is async, every list is cursor-paginated, responses are gzipped, and the feed queries are indexed. This check is now a release gate — any future change that slows the app fails this run.

## Part 4 — The moderation panel on live data (KAN-27)

[Tab 3 — admin panel, show the login overlay, then log in]

Third task: the admin panel. The risk analysis leans on the moderation queue and audit log as mitigations — those only count if the operator's panel shows production truth and is locked down. Notice: nothing loads without an admin login, and the admin endpoints reject non-admin tokens.

[Click through Users, Reports, Flags]

Every number here is live from the production API — users, the reports queue, feature flags. No mock data anywhere. When I change a user's status, it writes an audit-log entry, so the evidence trail from the legal analysis is real.

## Part 5 — The verified campus map (KAN-28)

[Simulator — log in, open the runs feed, tap a run's spot]

Last task: every pickup spot is now a verified on-campus location. Off-campus spots were removed and are deactivated on every API boot so stale data can't resurface, and the drop-off points were audited against the real campus. The food run is the launch wedge — a pickup spot that doesn't exist breaks trust faster than any bug.

## Close

[Tab 4 — Sprint 4 Report]

Everything is documented: the Sprint 4 Plan and this Report on Confluence, evidence comments on every Jira task, and all code on GitHub on the campusconnect branch. What rolls forward: instructor access, and Sprint 5 picks up account deletion with data scrubbing — the next item from the long-term implications analysis.

That's Sprint 4. Thanks for watching.
