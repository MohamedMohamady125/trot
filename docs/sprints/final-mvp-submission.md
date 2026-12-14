# Benchmark — Final Minimum Viable Product (MVP) Submission

**Course:** STG-452 — Topic 7: Deployable and Functional Product. **Due:** December 20, 2026.
**Student:** Mohamed Mohamady (working individually)
**Project:** CampusConnect / Trot — verified-student campus platform, in development since September 8, 2026
**Final sprint:** December 7 – 20, 2026, goal: restore the full four-pillar CampusConnect product for the MVP

---

## Links

| Resource | Link |
|---|---|
| Jira board (project KAN) | https://mohamedsworkspace-33107169.atlassian.net/jira/software/projects/KAN/boards/1 |
| Confluence space (project docs) | https://mohamedsworkspace-33107169.atlassian.net/wiki/spaces/Trot/overview |
| GitHub repository | https://github.com/MohamedMohamady125/trot (active branch: `campusconnect`) |
| Video recording (sprint review) | https://www.loom.com/share/425b2d09de184d7aae37edab2e89a272 |

The instructor will be invited to both the Jira board and the Confluence space; access is granted on acceptance of the email invitation.

## Sprint goal

The project launched at GCU as "Trot," a food-runs-only slice of the original CampusConnect vision. This sprint restores the full product — Food Runs, Marketplace, Peer Tutoring, and Community Chats behind one verified-student identity — by reactivating the feature modules that were hidden behind server feature flags for the food-only launch, and by resolving the blockers that prevent them running together (chiefly, the Material 3 bottom navigation cap of five destinations).

## Sprint 1 tasks (all assigned to Mohamed Mohamady)

| Jira key | Task | Status |
|---|---|---|
| KAN-1 | Epic: Sprint 1 — Restore full CampusConnect | Open (tracks the sprint) |
| KAN-2 | Restructure bottom navigation to fit all features within 5 tabs | **Done** |
| KAN-3 | Enable Marketplace, Tutoring, and Chats feature flags in a dev environment | **Done** |
| KAN-4 | Verify a student can post a listing, search, and message the seller end to end | To Do |
| KAN-5 | Verify a student can search a course, see ranked tutors, and message one | To Do |
| KAN-6 | Verify a student can browse, join, and post in a community chat (with moderation) | To Do |
| KAN-7 | Update product vision and store copy from food-only to the full platform | **Done** |
| KAN-8 | Document the reactivation decision (ADR) and publish the sprint plan to Confluence | **Done** |
| KAN-9 | Set up Jira board, Confluence space, and instructor access | In Progress |

Each issue carries its Definition of Done and a closing comment describing what shipped; completed work is in the GitHub repository on the `campusconnect` branch with conventional-commit history.

## Challenges documented this sprint

- **Navigation cap:** enabling all feature flags produced six bottom-nav tabs against Material 3's five-tab limit. Resolved under KAN-2 by folding My Runs into the Runs screen as a segmented control.
- **Jira CSV import duplicates:** the bulk CSV import used to populate the board created duplicate issues; cleanup is tracked under KAN-9 so the board reflects reality.

## Timeline and deadlines

- **Project start:** September 8, 2026; biweekly sprint iterations through the course (Sprint 1 closed September 20; Sprint 6 closed November 29, 2026).
- **Final sprint (MVP completion):** December 7 – December 20, 2026.
- **Remaining stories (KAN-4, KAN-5, KAN-6) and KAN-9:** due December 20, 2026 — due dates set on each Jira issue.
- **Benchmark — Final MVP submission (this document + video):** due December 20, 2026.

## Plan to sprint close

Finish KAN-3 (enable the flags in dev/staging), then run the three journey QA passes (KAN-4, KAN-5, KAN-6), and close KAN-9 once the instructor has access. The final submission will add my individual video recording walking through the assigned tasks, the product vision, and how the restored components work together.
