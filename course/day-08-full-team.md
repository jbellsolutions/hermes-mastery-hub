# Day 8 — Install the whole team

**Goal:** all eight agents on the Agents page, each with its own job, model and description, plus a Team group chat the Chief leads.

## Learn
- [`../team/README.md`](../team/README.md): the install script and what it does.
- [`../reference/17-teams-and-orchestration.md`](../reference/17-teams-and-orchestration.md): group chats.
- In 1.0, **every group chat runs on the gateway**: it keeps going with Desktop closed, can seat agents from other computers, and can change members without losing history. A message that names nobody goes to **Everyone** (the default), to a **lead**, or to **Pick who answers automatically**.

## Do
1. Install the remaining agents (the script skips any that already exist):
   ```bash
   ~/.hermes/skills/hermes-mastery-hub/team/install.sh
   ```
   Add `--prefix acme-` to install a second, separate team for a client or a second business. It gets its own agent names, its own `~/team-skills-acme`, and routines and SOULs that point at its own teammates.
2. For each new agent, set its model (Day 12 has the full plan; for now, mid-tier for workers) and check the description it routes by: `hermes profile describe <name>`.
3. In Desktop, make an Agents **section** called **Team** and drag all eight in. Give each agent an avatar, so you can tell them apart at a glance.
4. Create a group chat called **Team** with all eight. In Room settings, set the **lead** to `chief`, so unaddressed messages go to the Chief and it hands them on.
5. If you also put bots in a Telegram, Discord or Slack group, keep them from talking in circles: require mentions, and leave `gateway.bot_loop_guard` on (it is on by default).
6. In the Team chat, ask: "Each of you: one line on your job and one thing you need from me to do it." Collect the needs into a `NEEDS-OWNER.md` list.

## Check
- `hermes profile list` shows `chief research growth sales inbox ops builder qa`.
- In the Team chat, an unaddressed message is answered by the Chief (as lead) and handed on, not answered by all eight at once.
- Every agent's description reads like a job title plus scope.

## Artifact
The roster, live. Tomorrow you connect each agent to its tools.
