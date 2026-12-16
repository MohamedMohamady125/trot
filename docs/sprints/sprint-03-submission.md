# Benchmark Sprint 3 Submission — Frictionless Journeys, Risk and Impact

STG-452 Collaborative Learning Community — Benchmark Sprint 3 (October 12 – 18, 2026)
Mohamed Mohamady (solo)

## Links

| What | Where |
|---|---|
| Jira board | https://mohamedsworkspace-33107169.atlassian.net/jira/software/projects/KAN/boards/1 |
| Sprint 3 epic | https://mohamedsworkspace-33107169.atlassian.net/browse/KAN-20 |
| Confluence space | https://mohamedsworkspace-33107169.atlassian.net/wiki/spaces/Trot/overview |
| Sprint 3 Plan | https://mohamedsworkspace-33107169.atlassian.net/wiki/spaces/Trot/pages/2752513 |
| Risk and Impact Analysis | https://mohamedsworkspace-33107169.atlassian.net/wiki/spaces/Trot/pages/2654219 |
| Sprint 3 Report | https://mohamedsworkspace-33107169.atlassian.net/wiki/spaces/Trot/pages/2785281 |
| GitHub | https://github.com/MohamedMohamady125/trot (branch `campusconnect`) |
| Video walkthrough | https://www.loom.com/share/1b597c77ed7043d385d8f127e58baad1 |

## Sprint goal

Sprint 2 proved the three core journeys work end to end. Sprint 3 proves they are **frictionless** — each journey measured against its tap budget from the product spec — and delivers the benchmark analysis: legal, security, and ethical outcomes with mitigations, responsibilities at each level with an industry-versus-Christian-worldview comparison, and the product's local and global impact with long-term implications.

## Sprint 3 backlog and results

| Issue | Summary | Origin | Status |
|---|---|---|---|
| KAN-20 | Sprint 3 epic — prove the journeys are frictionless; assess risk and impact | New | In Progress |
| KAN-21 | Audit the three core journeys against their tap budgets | New | **Done** |
| KAN-22 | Document legal, security, and ethical risks with mitigations | New (benchmark requirement) | **Done** |
| KAN-23 | Assess local and global impact and long-term implications | New (benchmark requirement) | **Done** |
| KAN-9 | Set up Jira board, Confluence space, and instructor access | Rolled over | In Progress |

## Tap-budget audit (KAN-21)

| Journey | Budget | Measured | Tap sequence | Verdict |
|---|---|---|---|---|
| Sell an item | ≤ 5 taps | 4 | Market tab → "+" → add photo → Post listing | PASS |
| Find a tutor | ≤ 4 taps | 3 | Tutors tab → course in autocomplete → Message | PASS |
| Join a chat | ≤ 3 taps | 3 | Chats tab → Groups → tap a room (joins and opens in one) | PASS |

Typing (title, price, course code) is not counted as taps, matching the spec's journey definitions.

## Risk and impact analysis (KAN-22, KAN-23)

Published on Confluence (link above). In short:

- **Legal outcome:** marketplace liability for prohibited or stolen goods. Addressed by verified .edu identity (no anonymous sales), the report → moderation queue, the image moderation gate, and the audit log as an evidence trail. Gap identified: a published prohibited-items policy and terms of service (Sprint 4 candidate).
- **Security outcome:** account takeover via credential stuffing. Addressed in the code today by argon2id password hashing, login rate limiting (5 fails / 15 min → 429), short-lived JWTs, and refresh-token rotation with family revocation on reuse; tokens live in the platform keychain/keystore.
- **Ethical outcome:** a reputation system that could punish newcomers or entrench bias. Addressed by the Bayesian prior (C = 8, nightly platform mean) that pulls small samples toward the mean, the neutral-prior cold start in tutor ranking (tested: a newcomer is never floored to last), and one-rating-per-transaction enforcement.
- **Responsibilities:** individual (secure coding, honest disclosure), group (review as care for the user, not gatekeeping), organizational (policies, incident response, breach notification). Industry response is compliance-driven — "what must we do?"; a Christian worldview asks "what do we owe the people affected?" — earlier disclosure, protection beyond the legal minimum, fairness as a moral duty (Colossians 3:23).
- **Impact:** locally, GCU students trade and tutor safely among verified peers; globally, the verified-peer model transfers to any campus. Long-term implications — data accumulation, platform dependence, moderation at scale, reputation portability — each have a documented plan.

## Challenges this sprint

1. **Keeping the analysis grounded:** every mitigation claimed in the risk analysis was checked against the actual backend (rate limits, token rotation, audit log, Bayesian constants) rather than written as boilerplate.
2. **External dependency:** KAN-9 still waits on instructor acceptance of the Jira and Confluence invitations and rolls with the sprint.

## Timeline

- Sprint 1 (restore full CampusConnect): September 8 – 20, 2026 — submitted
- Sprint 2 (verify the three journeys): September 28 – October 4, 2026 — submitted
- **Sprint 3 (Benchmark — frictionless journeys, risk and impact): October 12 – 18, 2026 — this submission**
- Next: Sprint 4, due November 1, 2026 — publish the prohibited-items policy and terms of service; performance pass against the p95 latency budgets
