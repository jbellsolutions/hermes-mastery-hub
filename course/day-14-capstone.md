# Day 14 — Capstone: run the business for a day

**Goal:** one full business day run by the team, a scorecard that shows it, and the team packaged so it installs fresh.

## Do
1. **Morning.** Read the brief. Answer every decision in one sitting, from your phone.
2. **Give the Chief the day's one goal** (the thing that moves revenue most this week). Let the team plan it, work it, QA it and bring you approvals. Don't do any specialist's work yourself; if you're tempted to, write down why. That's tomorrow's skill or connection.
3. **Afternoon.** Ask `ops` for the scorecard: cash collected, pipeline, content shipped, owner interruptions, spend per agent, cards done or blocked.
4. **Package the team.** Copy `team/agents/*` into your own private repo, put your real SOULs and skills in it (never `.env`, memories or sessions), and prove it installs fresh:
   ```bash
   HERMES_HOME=$(mktemp -d) hermes profile install ./agents/chief --name chief -y
   ```
   Or run the whole team installer with `--dry-run` on a fresh machine. See [`../team/README.md`](../team/README.md).
5. **Assess.** Run [`../agent-feed/ASSESSMENT.md`](../agent-feed/ASSESSMENT.md) parts A and B with the coach.
6. **Plan next month** as milestones, not dates. A milestone is one of:
   - a skill to write;
   - a connection to wire;
   - a routine to add;
   - an agent to promote from "drafts" to a standing rule for a narrow case.

## Check
- The scorecard exists and its numbers come from records, not from an agent's memory.
- A fresh install of your packaged team runs `chief chat` without your old machine.
- You interrupted the team fewer times today than you made decisions.

## You're done when
You can hand a stranger your team repo and the line "start with day 1," and they could rebuild your business's
operating system. That's the top 1%: not knowing every flag, but running a team that compounds.

## Keep it current
Hermes ships often. Run [`../maintenance/WEEKLY_UPDATE_CHECK.md`](../maintenance/WEEKLY_UPDATE_CHECK.md) as a weekly routine on `builder`, and have `qa` review the changes it proposes.
