# Sprint 5 Video Script (teleprompter)

Lines in [brackets] = do. Plain lines = say. About 5 minutes.

Before recording, prepare (ask Claude to set this up):

1. Tab 1 — Jira board: https://mohamedsworkspace-33107169.atlassian.net/jira/software/projects/KAN/boards/1
2. Tab 2 — Delete-account page: https://trot.website/delete-account
3. iPhone simulator, app running, logged in as the throwaway demo account (prepared fresh so it can be deleted on camera)
4. Tab 3 — Sprint 5 Report: https://mohamedsworkspace-33107169.atlassian.net/wiki/spaces/Trot/pages/3506177

---

## Part 1 — The sprint and its vision

[Tab 1 — Jira board]

Hi, I'm Mohamed Mohamady. This is my Sprint 5 video for CampusConnect.

The vision thread: earlier sprints proved students can join, trade, and trust the platform. Sprint 5 proves the other direction — they can leave with their data — and it attacks the biggest blind spot of a solo-built app: every flow had only ever been tested by its builder, one account at a time. Four tasks on the board under epic KAN-29, all done, each with its evidence in the comments.

## Part 2 — Account deletion with data scrubbing (KAN-30)

[Click KAN-30, show the acceptance criteria]

First task, straight from the risk analysis: data accumulation was named the top long-term risk, and account deletion with scrubbing was the committed mitigation. Watch it live — this is a throwaway account made for this demo.

[Simulator — Profile → Security → delete account. Type the password, confirm. App returns to the sign-in screen.]

Deleted. What just happened in one database transaction: the email was replaced with a tombstone so the real address is free to register again, the password was randomized, the display name became "Deleted user", bio, major, avatar, and payment handle were blanked, and every session and push token was revoked. Anything the account did with other students — ratings, runs, messages — survives for them, shown as "Deleted user". One student's exit can't erase another student's history.

[Tab 2 — delete-account page]

And for students who can't sign in anymore, this public page explains what deletion removes and gives an email path. That satisfies the app stores' deletion policy too.

## Part 3 — The two-user pass (KAN-31)

[Tab 1 — click KAN-31, scroll the evidence comment slowly]

Second task, the heart of the sprint. I ran the whole app with two live logged-in users side by side — runner and requester, buyer and seller, two chat members — through every cross-user flow: a food run from posting to rating, marketplace messaging, group chats, reporting.

It found real bugs that single-account testing can never see. The best one: login rate limiting was counting successful logins toward the lockout — log in correctly a few times and you'd lock yourself out. Fixed so only failed attempts count, keyed by IP plus account. Also: accepted orders had no escape hatch, chat messages carried no sender identity, and a conversation could point at a listing that didn't exist. Every defect got its own fix commit — you can see them listed here — and then the full scripted suite was re-run: one hundred and four of one hundred and four checks pass.

## Part 4 — Laws of UX pass (KAN-32)

[Simulator — sign in as ava0, flip slowly through Runs, Market, Tutors, Chats]

Third task: one deliberate design pass over every screen, with each change named by the law that drove it. Grouping by proximity and common region — related controls live in one card. Von Restorff — exactly one standout action per screen, like Post a run here. Hick's law — fewer visible choices, defaults absorb the rest. Fitts's law — the primary action is large and in the thumb zone. The point of naming the laws: design decisions become reviewable, not just taste.

## Part 5 — Release 1.1.0 (KAN-33)

Last task closes the loop: none of this counts in the repository. Version one-point-one-point-oh, build twenty-two, went to the iOS and Android stores, and the production API was redeployed with the whole fix batch — in dependency order, after the fixes and the UX pass landed. The release is journaled in the repo's run log.

## Close

[Tab 3 — Sprint 5 Report]

Everything is documented: the Sprint 5 Plan and this Report on Confluence, evidence comments on every Jira task, all code on GitHub on the campusconnect branch. One scope decision to be honest about: realtime messaging was a candidate this sprint, but the two-user fixes outranked a transport upgrade, so it stays dark behind its feature flag and rolls to Sprint 6 — documented in the plan. What else rolls forward: instructor access.

That's Sprint 5. Thanks for watching.
