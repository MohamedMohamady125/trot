# Sprint 1 video script (assignment 1 of 6)

**Tool:** Loom (free tier caps at 5 min — this script runs ~4:30). Record screen + camera bubble.
**After recording:** copy the Loom share link, set it to "anyone with the link can view," and paste it into the Links table of `docs/sprints/submission-01-interim.md` before the final submission.

**Have open in tabs before you hit record, in this order:**
1. Confluence Product Vision page (Trot space)
2. Jira board (project KAN)
3. The app running in the iOS simulator (logged in, on the Runs screen)
4. GitHub repo on the `campusconnect` branch (commits view)
5. Confluence Sprint 1 Plan page

---

## 0:00 — Intro (20 s)

"Hi, I'm Mohamed Mohamady. This is my Sprint 1 review for CampusConnect, the project I'm carrying forward from STG-451. I'm working as a team of one, so every task on the board is mine. I'll cover the product vision, how the pieces fit together, and then walk through each task I was assigned this sprint."

## 0:20 — Vision (60 s) — show Confluence Product Vision page

"CampusConnect is a trust-first platform for one campus — Grand Canyon University. Every account is a verified student, and one reputation follows you across four pillars: food runs, a marketplace, peer tutoring, and community chats. We launched the food-runs slice first under the name Trot, and it's live. The other three pillars were already built but hidden behind server feature flags. Sprint 1's goal is to bring the full vision back."

Point at the four pillars on the page as you name them.

## 1:20 — How the components work together (50 s) — stay on Confluence, or show the Sprint 1 Plan architecture notes

"The architecture is a Flutter app talking to a FastAPI backend over a generated OpenAPI client, with PostgreSQL as the source of truth. The key mechanism this sprint is feature flags: the backend serves flags from the database, and the app's router shows or hides whole tabs based on them. That let us ship food-runs-only without deleting the other features — and it's why restoring them is a flag flip plus QA, not a rebuild. The one real blocker was navigation: all flags on meant six bottom tabs, and Material 3 caps the nav bar at five."

## 2:10 — Jira walkthrough (40 s) — switch to the Jira board

"Here's the sprint board. Epic KAN-1 tracks the sprint, with eight tasks. Three are done, one is in progress, four are queued. Each issue has a Definition of Done and a closing comment pointing at the commits that shipped it."

Scroll the board slowly; open KAN-2 and show its Done comment.

## 2:50 — Demo the completed tasks (70 s) — switch to the simulator

**KAN-2, nav restructure:** "This was the blocker fix. My Runs used to be its own tab; I folded it into the Runs screen as a Feed / My Runs segment, so the bar stays at five tabs even with every flag on." — Tap the segment control, show both views, point at the bottom bar.

**KAN-7, positioning reset:** "The welcome email and the App Store listing draft now introduce all four pillars instead of food runs only." — Switch to GitHub, show commits `2844c08` and `8c10232`.

**KAN-8, docs:** "The un-pivot decision is recorded as ADR 0002 in the repo, and the sprint plan is mirrored to Confluence." — Flash the Sprint 1 Plan page.

**KAN-9, process setup:** "Board, Confluence space, and GitHub are live and linked; instructor access is the last step."

## 4:00 — What's next + close (30 s)

"Remaining this sprint: enable the three feature flags in a dev environment, then run end-to-end QA on each restored journey — post a listing and message the seller, search a course and message a tutor, join a chat and post. Those are KAN-3 through KAN-6. Each will move across the board with a comment as it lands. That's Sprint 1 — thanks."

---

## Recording tips

- One take is fine; small stumbles read as authentic.
- Keep the cursor still while talking; move it only to point.
- If you overrun 5 min, cut from section 1:20 (the architecture section compresses best), never from the task demos — the rubric grades task review and demonstration first.
