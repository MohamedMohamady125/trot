# Sprint 1 video script — simple version (say this, point at that)

**Tool:** Loom, screen + mic (camera bubble optional). Free tier caps at 5 minutes; this runs about 4.
**Before recording, open these in order (one tab each):**
1. Jira board (project KAN)
2. Confluence — Product Vision page
3. The Simulator with the app logged in (ava0@campus.edu), on the Runs tab
4. GitHub — the repo's commits page on the `campusconnect` branch

**After recording:** copy the Loom link, set sharing to "anyone with the link can view," paste it into the Links table of `docs/sprints/submission-01-interim.md` and the Confluence "Sprint 1 Report (Interim)" page.

---

## 1. Intro — 15 seconds — show the Jira board

**Say:** "Hi, I'm Mohamed Mohamady. This is my Sprint 1 review for CampusConnect. I'm working solo, so every task on this board is mine. I'll explain the vision, then walk through each task and show it working."

**Point at:** nothing specific yet — just have the board on screen.

## 2. The vision — 45 seconds — switch to the Confluence Product Vision page

**Say:** "CampusConnect is one app for one campus — Grand Canyon University. Every user signs up with a campus email, so everyone is a verified student. And one reputation follows you across four features: food runs, a marketplace, peer tutoring, and community chats."

**Point at:** the four pillars list on the page — hover each one as you name it.

**Say:** "We launched the food-runs part first, under the name Trot, and it's live today. The other three features were already built, but hidden behind feature flags. The goal of Sprint 1 is to bring them all back."

**Point at:** the "Direction decision" section at the bottom of the page.

## 3. How it fits together — 30 seconds — stay on Confluence

**Say:** "Quick architecture picture: a Flutter app talks to a FastAPI backend, with PostgreSQL as the database. The backend serves feature flags, and the app shows or hides whole tabs based on them. That's why restoring the hidden features is a flag flip plus testing — not a rebuild."

**Point at:** nothing — talking head moment; stay calm on the vision page.

## 4. The board — 30 seconds — switch to the Jira board

**Say:** "Here's the sprint. One epic, eight tasks. Each task has a user story, acceptance criteria, and an estimate, and each finished one has a closing comment pointing at the commits."

**Point at:** scroll the board slowly down the columns: Done column first, then In Progress, then To Do.

**Say:** "Four are done, and I'll show you each."

**Point at:** open KAN-2 and leave it open for the next section.

## 5. Demo — 90 seconds — this is the heart of the video

**Task 1 (KAN-2, navigation):**
**Say:** "First, the blocker. With every feature on, the app needed six bottom tabs, and Material Design allows five. I folded My Runs into the Runs screen as a toggle."
**Point at:** switch to the Simulator. Tap the **Feed / My Runs** toggle at the top of the Runs screen, once each way. Then point the cursor at the bottom bar: "Five tabs. Runs, Market, Tutors, Chats, Profile."

**Task 2 (KAN-3, flags on):**
**Say:** "Second: the flags for Marketplace, Tutoring and Chats are now on in my dev environment. These three tabs you're seeing exist because of that."
**Point at:** tap **Market** — let the listing grid with photos load. Tap **Tutors** — type a course code (e.g. CS250) and show the ranked tutor list. Tap **Chats** — show the chat directory. A few seconds each; don't rush, don't explain every pixel.

**Task 3 (KAN-7, positioning):**
**Say:** "Third: the public story. The welcome email and the App Store listing now introduce all four features, not just food runs."
**Point at:** switch to GitHub, hover commits `2844c08` and `8c10232`.

**Task 4 (KAN-8, documentation):**
**Say:** "And the decision to reverse the food-only direction is written down as an architecture decision record, with the sprint plan published on Confluence — which you saw."
**Point at:** the file `docs/adr/0002-reverse-food-only-pivot.md` in the GitHub file tree.

## 6. What's left + close — 30 seconds — back to the Jira board

**Say:** "Remaining this sprint: three verification stories — post a listing and message the seller, find a tutor and message them, join a chat and post. Each one moves across this board with a comment as it lands. And the setup task closes once my instructor has access. That's Sprint 1 — thanks for watching."

**Point at:** the three To Do stories (KAN-4, KAN-5, KAN-6), then KAN-9.

---

## Tips

- One take is fine. Small stumbles sound human.
- Keep the cursor still while talking; move it only when the script says point.
- Running long? Cut section 3 first. Never cut section 5 — the rubric grades task review and demonstration the hardest.
