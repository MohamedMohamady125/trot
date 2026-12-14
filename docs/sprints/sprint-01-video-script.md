# Sprint 1 video — teleprompter script

Read top to bottom. Lines in **[brackets]** are what you do. Normal lines are what you say, word for word or close.

**Setup before recording — open 4 tabs in this order:**
Jira board → Confluence Product Vision page → Simulator (logged in as ava0, on Runs tab) → GitHub commits page.
Start Loom (screen + mic), then go.

---

**[Jira board on screen]**

Hi, I'm Mohamed Mohamady. This is my Sprint 1 review for CampusConnect. I'm working solo, so every task on this board is mine. I'll explain the vision, then walk through the tasks and show them working.

**[Switch to the Confluence Product Vision tab]**

CampusConnect is one app for one campus — Grand Canyon University. Everyone signs up with a campus email, so every user is a verified student.

**[Move the cursor down the four pillars list while saying this]**

One reputation follows you across four features: food runs, a marketplace, peer tutoring, and community chats.

We launched the food-runs part first, under the name Trot, and it's live today. The other three features were already built, but hidden behind feature flags. Sprint 1 brings them back.

Quick architecture picture: a Flutter app talks to a FastAPI backend with a PostgreSQL database. The backend serves feature flags, and the app shows or hides whole tabs based on them. So restoring the features is a flag flip plus testing — not a rebuild.

**[Switch to the Jira board tab. Scroll slowly through the columns while saying this]**

Here's the sprint. One epic, eight tasks. Each task has a user story, acceptance criteria, and an estimate, and every finished one has a closing comment pointing at the commits. Four are done — I'll show you each.

**[Switch to the Simulator. You're on the Runs tab]**

First, the blocker. With every feature on, the app needed six bottom tabs, and Material Design allows five. I folded My Runs into the Runs screen as a toggle.

**[Tap the Feed / My Runs toggle — once each way. Then hold the cursor on the bottom bar]**

Five tabs: Runs, Market, Tutors, Chats, Profile.

**[Tap Market. Let the listing grid load. Pause 3 seconds]**

Second task: the feature flags for Marketplace, Tutoring and Chats are now on in my dev environment. These tabs exist because of that.

**[Tap Tutors. Type CS250. Let the ranked list show. Pause 3 seconds]**

Tutor search — type a course, get tutors ranked by reputation.

**[Tap Chats. Show the directory. Pause 3 seconds]**

And the chat directory.

**[Switch to the GitHub tab, commits page]**

Third task: the public story. The welcome email and the App Store listing now introduce all four features, not just food runs — these two commits.

**[Click into docs/adr/ in the file tree, show 0002-reverse-food-only-pivot.md]**

Fourth: the decision to reverse the food-only direction is written down as an architecture decision record, and the sprint plan is published on Confluence, which you saw.

**[Switch back to the Jira board tab. Cursor on the To Do column]**

What's left this sprint: three verification stories — post a listing and message the seller, find a tutor and message them, join a chat and post. Each moves across this board with a comment as it lands. The setup task closes once my instructor has access.

That's Sprint 1. Thanks for watching.

---

**After recording:** set the Loom link to "anyone with the link can view," paste it into the Links table of `docs/sprints/submission-01-interim.md` and the Confluence "Sprint 1 Report (Interim)" page.

**If you run long (over 5 min):** cut the architecture paragraph first. Never cut the Simulator part.
