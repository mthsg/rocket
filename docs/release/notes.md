## 4.0.0-beta.98

Plainer words everywhere after the move to six steps: in replies, in new file lines and in the export summary.

**What's new**
- Replies and every new line written in a project say step and decision, never the earlier internal words ("review gate", "stage 1 deliverables"); the export summary counts decisions, progress lines and questions, not the format's type names.
- A decision's status is updated in its place in the project file, never added as a second line beside the old one.
- The first time a decision file is written, every pointer to it takes its new name, so the plan and the decisions table agree.
- The reply says which depth the business case was made at, and why.
- In a confidential project, replies use the code name too, never the real name.

**Install on Claude.ai:** download `rocket.zip` below, then upload it as a skill (see the README).
**Install in Claude Code:** `git -C ~/.claude/skills/rocket pull`, or clone the repository.

Apache 2.0.
