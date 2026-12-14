# STG-452 CLC Assignment 1 of 6 — Sprint 1 Interim Submission

**Student:** Mohamed Mohamady (working individually)
**Project:** CampusConnect / Trot — verified-student campus platform (carried over from STG-451)
**Sprint:** Sprint 1 (biweekly), goal: restore the full four-pillar CampusConnect product

---

## Links

| Resource | Link |
|---|---|
| Jira board (project KAN) | https://mohamedsworkspace-33107169.atlassian.net/jira/software/projects/KAN/boards/1 |
| Confluence space (project docs) | https://mohamedsworkspace-33107169.atlassian.net/wiki/spaces/Trot/overview |
| GitHub repository | https://github.com/MohamedMohamady125/trot (active branch: `campusconnect`) |

The instructor will be invited to both the Jira board and the Confluence space; access is granted on acceptance of the email invitation.

## Sprint goal

The project launched at GCU as "Trot," a food-runs-only slice of the original CampusConnect vision. Sprint 1 restores the full product — Food Runs, Marketplace, Peer Tutoring, and Community Chats behind one verified-student identity — by reactivating the feature modules that were hidden behind server feature flags for the food-only launch, and by resolving the blockers that prevent them running together (chiefly, the Material 3 bottom navigation cap of five destinations).

## Sprint 1 tasks (all assigned to Mohamed Mohamady)

| Jira key | Task | Status |
|---|---|---|
| KAN-1 | Epic: Sprint 1 — Restore full CampusConnect | Open (tracks the sprint) |
| KAN-2 | T1 Nav restructure: fold My Runs into a Feed / My Runs segment | **Done** |
| KAN-3 | T2 Enable marketplace/tutoring/chats feature flags in dev/staging | To Do |
| KAN-4 | T3 QA Marketplace journey (post listing → browse → message seller) | To Do |
| KAN-5 | T4 QA Tutoring journey (course search → ranked tutors → message) | To Do |
| KAN-6 | T5 QA Chats journey (directory → join → post, moderation) | To Do |
| KAN-7 | T6 Vision/positioning reset to four pillars | **Done** |
| KAN-8 | T7 ADR + docs + Confluence mirror | **Done** |
| KAN-9 | T8 Process setup: Jira board, Confluence space, instructor access | In Progress |

Each issue carries its Definition of Done and a closing comment describing what shipped; completed work is in the GitHub repository on the `campusconnect` branch with conventional-commit history.

## Challenges documented this sprint

- **Navigation cap:** enabling all feature flags produced six bottom-nav tabs against Material 3's five-tab limit. Resolved under KAN-2 by folding My Runs into the Runs screen as a segmented control.
- **Jira CSV import duplicates:** the bulk CSV import used to populate the board created duplicate issues; cleanup is tracked under KAN-9 so the board reflects reality.

## Plan to sprint close

Finish KAN-3 (enable the flags in dev/staging), then run the three journey QA passes (KAN-4, KAN-5, KAN-6), and close KAN-9 once the instructor has access. The final submission will add my individual video recording walking through the assigned tasks, the product vision, and how the restored components work together.
