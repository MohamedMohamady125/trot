# Sprint 6 Video Script (teleprompter)

Lines in [brackets] = do. Plain lines = say. About 5 minutes.

Before recording, prepare (ask Claude to set this up):

1. Tab 1 — Jira board: https://mohamedsworkspace-33107169.atlassian.net/jira/software/projects/KAN/boards/1
2. Tab 2 — Project Completion Audit: https://mohamedsworkspace-33107169.atlassian.net/wiki/spaces/Trot/pages/3997697
3. Terminal, in the repo, showing the finished test output: `cd apps/api && .venv/bin/python -m pytest -q` already run (129 passed) and `cd apps/mobile && flutter test` already run (79 passed) — or have both outputs scrolled back and visible
4. iPhone simulator, app running, logged in as ava0
5. Tab 3 — Sprint 6 Report: https://mohamedsworkspace-33107169.atlassian.net/wiki/spaces/Trot/pages/4030465

---

## Part 1 — The sprint and its vision

[Tab 1 — Jira board]

Hi, I'm Mohamed Mohamady. This is my Sprint 6 video for CampusConnect — the final sprint.

This sprint is the simultaneous finalization of design and implementation. The assignment asks one thing of it: review every goal set since the beginning of the project in the previous course and ensure its proper completion. So instead of adding features, I audited. Three tasks under epic KAN-34, all done. And look at the board as a whole: all five prior sprint epics are closed with evidence comments on every task. The only things open are this epic — which closes with this submission — and instructor access, which closes when the invitation is accepted. Nothing is open without a stated reason.

## Part 2 — The completion audit (KAN-35)

[Tab 1 — click KAN-35, show the evidence comment briefly]

The main task: take every goal since STG-451 and verify it against what actually runs today.

[Tab 2 — Completion Audit page, scroll the goals table slowly]

This is the audit page. Fifteen goals, each mapped to its implementation and its evidence: verified campus identity, secure authentication with rate limiting, the three core journeys inside their tap budgets — sell in five taps, find a tutor in four, join a chat in three — the food-runs feature, a Bayesian reputation system that a brand-new account can't game, in-app messaging, moderation with audit logging, published terms of service, the performance budget, admin operations, account deletion with personal-data scrubbing, the design pass named law by law, and the one-point-one-point-oh release that shipped it all.

## Part 3 — The proof

[Terminal — show the pytest output, then the flutter test output]

Verification isn't a checklist, it's a run. At audit time the full backend suite passes — one hundred twenty-nine tests, unit and integration against a real Postgres. The full app suite passes — seventy-nine tests, zero analyzer warnings. And the k6 performance gate from Sprint 4 still holds: over a thousand requests, zero failures, ninety-fifth percentile at fifty-five milliseconds against a two-hundred-fifty millisecond budget.

[Simulator — flip briefly through Runs, Market, Tutors, Chats]

And the product itself: every screen the goals describe, running.

## Part 4 — The one decision on the record (KAN-37)

[Tab 1 — click KAN-37]

One scope item followed the project from Sprint 4: realtime messaging. The decision is now on the record: version one ships with smart polling. The server WebSocket endpoint exists behind a feature flag, seeded off; the client transport is future work gated on real scale pressure. The two-user test in Sprint 5 showed polling already feels instant at campus scale. An undecided feature is a loose end — a decided deferral is a design.

## Close

[Tab 3 — Sprint 6 Report]

Everything is documented: the Sprint 6 Plan, the Completion Audit, and this Report on Confluence; evidence comments on every Jira task; all code on GitHub on the campusconnect branch. Six sprints: restore the platform, prove the journeys, measure the friction and the risk, publish the rules and prove the speed, let students leave and fix what real users find, and finally — verify it all and close the board.

That's Sprint 6, and that's the project. Thanks for watching.
