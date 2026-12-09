# Day 5 — QA and the Kanban board

**Goal:** an independent `qa` agent, and your first Kanban card worked, reviewed and closed.

## Learn
- [`../reference/17-teams-and-orchestration.md`](../reference/17-teams-and-orchestration.md): the Kanban section.
- Kanban is the team's durable work queue (`~/.hermes/kanban.db`). The gateway's dispatcher spawns `hermes -p <assignee>` as a real process for each ready card. A worker ends every run with exactly one of: **complete**, **request review**, or **block**.
- **Same-card review:** a worker hands its card to a reviewer agent with `kanban_request_review` (naming `qa`); the reviewer ends with `kanban_complete` (pass) or `kanban_request_changes` (back to the worker).
- **Why QA comes second, before any specialist:** agents grading their own work is the most common way "done" turns out not to be. Build the checker before the workers.

## Do
1. Install QA:
   ```bash
   hermes profile install ~/.hermes/skills/hermes-mastery-hub/team/agents/qa --name qa --alias
   ```
2. Give `qa` **a different model from the agent it checks** (`qa model`), so it doesn't share the worker's blind spots. If you installed `qa` by hand rather than with `team/install.sh`, point its `skills.external_dirs` at your team-skills folder (Day 3).
3. Start the board: `hermes kanban init`, then `hermes kanban watch` in a spare terminal (or open Kanban in Desktop).
4. Create a card by hand:
   ```bash
   hermes kanban create "Check the business-brief skill for claims we can't back up" \
     --assignee qa \
     --body "Read ~/team-skills/business-brief/SKILL.md. List every claim with no proof. Pass only if none remain."
   ```
5. Watch it run. Read the result with `hermes kanban show <id>`. Fix what QA found in the skill.
6. Set up the reverse loop: ask the Chief (`chief chat`) to rewrite the brief, ending with `kanban_request_review` naming `qa`. QA either passes it or sends it back with changes.

## Check
- The card reaches `done` with a summary that names specific claims, not "looks good".
- At least one card went **review → changes requested → fixed → done**.
- `hermes kanban list --status done` shows both cards.

## Artifact
A checker that isn't the worker. From now on, nothing leaves the building without QA.
