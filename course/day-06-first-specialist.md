# Day 6 — Your first specialist and the orchestration loop

**Goal:** you give the Chief one goal; it splits the goal into cards, a specialist does the work, QA reviews it, and the Chief tells you when it's done.

## Learn
- [`../team/ROSTER.md`](../team/ROSTER.md): pick the specialist that removes your biggest weekly pain. For most solo businesses that's `inbox` (email eats the day) or `sales` (pipeline is thin).
- The Chief routes by each agent's **description** (`hermes profile describe <name>`), so write descriptions like job titles plus scope.
- **Workers can't see sibling cards.** The Chief must stamp shared decisions (offer, audience, tone, deadline) into every card body.
- **`--goal` cards** run Hermes's goal loop inside the worker. A **quality gate** is a shell command that must exit 0 before the goal can complete. Add `--freeze <path>` so the agent can't pass by editing the file the gate checks.

## Do
1. Install your specialist (shown with `inbox`):
   ```bash
   hermes profile install ~/.hermes/skills/hermes-mastery-hub/team/agents/inbox --name inbox --alias
   ```
   Set its model (mid-tier is fine), point `skills.external_dirs` at your team-skills folder (Day 3), and check its description: `hermes profile describe inbox`.
2. Let the Chief run the board. Turn on the Kanban toolset for it, in the CLI and on your phone channel:
   ```bash
   hermes -p chief tools enable kanban
   hermes -p chief tools enable kanban --platform telegram
   ```
3. From your phone, give the Chief one real goal, for example: "Clear last week's unanswered client emails. Drafts only, and QA reviews each one before I see it."
4. Watch the Chief create cards assigned to `inbox`, linked to QA reviews. Cards created from a gateway chat report back to that chat when they finish (auto-subscribe). Approve or reject the drafts the Chief brings you.
5. Try a gated goal card by hand:
   ```bash
   hermes kanban create "Draft the client onboarding checklist" --assignee inbox \
     --body "Acceptance: ~/team-skills/onboarding/SKILL.md exists with frontmatter and 8+ steps." \
     --goal
   ```
   For deterministic gates on your own long tasks, use `/goal` in a chat with `/goal gate add --freeze <path> <command>`.

## Check
- One message from you produced cards for at least two agents, and the Chief reported back without being asked.
- Nothing was sent. Every outbound item reached you as a draft that QA had already reviewed.

## Artifact
The core loop: **owner → chief → specialist → qa → chief → owner.** Everything in Week 2 is more of this.
