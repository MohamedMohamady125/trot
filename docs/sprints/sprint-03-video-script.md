# Sprint 3 (Benchmark) Video Script (teleprompter)

Lines in [brackets] = do. Plain lines = say. About 6–7 minutes — the benchmark asks for more than a demo, so this one has a talking section.

Before recording, open four tabs in order:

1. Jira board: https://mohamedsworkspace-33107169.atlassian.net/jira/software/projects/KAN/boards/1
2. Confluence Risk and Impact Analysis: https://mohamedsworkspace-33107169.atlassian.net/wiki/spaces/Trot/pages/2654219
3. iPhone simulator, logged in as ava0 (app running)
4. Confluence Sprint 3 Report: https://mohamedsworkspace-33107169.atlassian.net/wiki/spaces/Trot/pages/2785281

---

## Part 1 — Tasks and their completion

[Tab 1 — Jira board]

Hi, I'm Mohamed Mohamady. This is my Benchmark Sprint 3 video for CampusConnect.

Quick context: Sprint 1 restored the full feature set, Sprint 2 proved the three core journeys work end to end. Sprint 3 had two jobs: prove those journeys are frictionless — measured in taps — and do the benchmark risk and impact analysis.

Here's the board. The Sprint 3 epic is KAN-20, with three tasks done and one rolled over.

[Click KAN-21]

First task: the tap-budget audit. The product spec sets hard limits — sell in five taps or fewer, find a tutor in four, join a chat in three. The comment shows the measured results. I'll demonstrate them live.

[Tab 3 — Simulator]

Selling. Watch the taps.

[Tap Market tab — count "one". Tap the + button — "two". Tap add photo — "three". Type a title and price. Tap Post listing — "four".]

Four taps, budget is five. Pass.

Finding a tutor.

[Tap Tutors tab — "one". Type CS140. Tap the course in the autocomplete — "two". Tap Message on the top tutor — "three".]

Three taps, budget is four. Pass. And notice the ranking — that ordered list matters for the ethics part in a minute.

Joining a chat.

[Tap Chats tab — "one". Tap Groups — "two". Tap a room — "three". It joins and opens in one tap.]

Three taps, budget is three. Pass. That one tap that both joins and opens the room is exactly what keeps this journey inside budget — it's now documented so a future redesign doesn't quietly break it.

## Part 2 — Design decisions revisited

Still on the app for a second. Two design decisions from earlier sprints came back this sprint in a new light.

First, feature flags: restoring features behind server flags in Sprint 1 is what gave me a stable build to measure against this sprint.

Second, the reputation formula. We chose a Bayesian average over a plain star-average back in the original design for ranking quality. This sprint's ethics analysis showed it's also the fairness mechanism — more on that now.

## Part 3 — Legal, security, and ethical outcomes

[Tab 2 — Risk and Impact Analysis page, scroll as you talk]

The benchmark asks for one potential legal, one security, and one ethical outcome, and how each is addressed. These are documented on this Confluence page, grounded in the actual code.

**Legal.** A student sells a stolen laptop or counterfeit tickets through the marketplace — the platform facilitated that sale. How we address it: every account is a verified campus identity, so nothing is anonymous. Everything can be reported into a moderation queue, listing images pass a moderation gate before anyone sees them, and every moderator action writes an audit-log entry — which is also the evidence trail if authorities ever ask. The remaining gap is a published prohibited-items policy, and that's already a Sprint 4 task candidate.

**Security.** Account takeover by credential stuffing — an attacker replays passwords leaked from some other site. A hijacked account inherits the victim's reputation, which is perfect for scamming trusting classmates. In the code today: passwords are hashed with argon2id, login is rate-limited to five failed attempts per fifteen minutes, access tokens are short-lived, and refresh tokens rotate on every use — if a stolen token is ever reused, the whole token family is revoked.

**Ethical.** The reputation system itself. A naive average would let one lucky five-star rating outrank two hundred honest ones, or bury every newcomer at the bottom. Our formula uses a Bayesian prior that pulls small samples toward the platform mean, and new tutors get a neutral prior instead of zero — there's a unit test asserting a newcomer is never ranked last just for being new. The algorithm quietly decides who gets income and help, so its fairness is an ethical property, not just a technical one.

## Part 4 — Responsibilities: industry versus a Christian worldview

Who's responsible when these go wrong? At the individual level, I'm responsible for secure coding and honest disclosure of known risks. At the group level, a team owes each other real review — especially on auth and payments. At the organizational level: published policies, incident response, breach notification, moderation staffing.

The normal industry response is compliance-driven. It asks "what must we do?" — notify what the law requires, when it requires, with legal review of the wording.

A Christian worldview asks a different question: "what do we owe the people affected?" Scripture frames work as done with integrity whether or not anyone is watching — Colossians three, twenty-three — and the user as a neighbor, not a liability. Practically, that changes three things: timing — disclose early, not at the legal deadline; scope — protect the vulnerable beyond the legal minimum, like the image moderation gate that protects people who never filed a report; and motive — fairness in the reputation algorithm is a moral duty to the newcomer, not a retention metric. That's my rationale: same mitigations, but the worldview determines how far past the minimum you go.

## Part 5 — Local and global impact, long-term implications

Locally at GCU: students save money buying used, earn money tutoring and selling, and trade with verified peers instead of strangers — and the university gets fewer marketplace scams on campus. Globally, the verified-peer model transfers to any campus in any country, offering a safer default than open classifieds, and it normalizes verified-identity communities as an alternative to anonymous platforms where fraud thrives.

Long term, four implications, each with a plan. Data accumulation — years of messages and trades profile each student — addressed by data minimization, a retention policy, and account deletion that scrubs personal data. Platform dependence — addressed by keeping peer-to-peer trades free with no forced escrow. Moderation at scale — addressed by the audit-logged moderation tooling and a pluggable moderation interface per campus. And reputation portability cutting both ways — one bad semester shouldn't follow a student for years — addressed by the Bayesian mean-reversion, where old small samples fade as new ratings arrive.

## Close

[Tab 4 — Sprint 3 Report]

Everything is documented: the Sprint 3 Report with the audit table, the Risk and Impact Analysis, evidence comments on every Jira task, and all code on GitHub on the campusconnect branch. What rolls forward: instructor access, and Sprint 4 picks up the prohibited-items policy the legal analysis surfaced.

That's the benchmark. Thanks for watching.
