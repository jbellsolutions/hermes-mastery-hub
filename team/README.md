# The One-Person Business Team (Hermes Agent 1.0)

Eight Hermes agents that run the work of a small business for one owner. The owner talks to the Chief of Staff; the
Chief runs a Kanban board; six specialists do the work; QA checks everything before the owner sees it.

```
                 Owner (phone / Desktop)
                        │  goals, approvals
                        ▼
                    ┌────────┐   daily brief · weekly review · one approval queue
                    │ chief  │◄──────────────────────────────────────────────┐
                    └───┬────┘                                               │
          Kanban cards  │                                                    │
   ┌─────────┬─────────┬┴────────┬─────────┬─────────┐                       │
   ▼         ▼         ▼         ▼         ▼         ▼                       │
research   growth    sales     inbox      ops     builder                    │
   │         │         │         │         │         │                       │
   └─────────┴─────────┴────┬────┴─────────┴─────────┘                       │
                            ▼  kanban_request_review → qa                    │
                         ┌─────┐  pass → chief · changes → worker            │
                         │ qa  │─────────────────────────────────────────────┘
                         └─────┘
```

| File | What it is |
|---|---|
| [`ROSTER.md`](ROSTER.md) | The eight agents: jobs, KPIs, approval matrix, model tiers, and how they map to the team built before |
| [`WORKFLOWS.md`](WORKFLOWS.md) | The standing workflows as card chains: revenue, content, inbox, month-end, build |
| [`CONNECTIONS.md`](CONNECTIONS.md) | Which agent holds which tool and key, and why (fill this in on Day 9) |
| [`agents/<name>/`](agents/) | One installable distribution per agent: `distribution.yaml`, `SOUL.md`, `config.yaml`, `cron/jobs.json`, `skills/` |
| [`team-skills/`](team-skills/) | Starter skills every agent shares: `business-brief`, `team-operating-rules` (shipped as `SKILL.md.template`; the installer writes them as `SKILL.md`) |
| [`install.sh`](install.sh) | Installs the team into your Hermes home |

## Install

Needs **Hermes Agent ≥ 1.0.0** (`hermes --version`). From a clone of this hub:

```bash
./team/install.sh --dry-run      # see exactly what it will run
./team/install.sh                # all eight
./team/install.sh --only chief,qa,inbox   # the fast-path core
./team/install.sh --prefix acme- # a second, separate team (acme-chief, …)
```

What it does, per agent:
1. Runs `hermes profile install agents/<name> --name <name> --alias -y`, which creates the agent from its distribution.
   It skips any agent that already exists.
2. Runs `hermes profile describe <name> --text "<job>"`. The Chief routes cards by these descriptions.
3. Turns on the Kanban toolset for `chief` (`hermes -p chief tools enable kanban`).
4. Writes the starter skills to `~/team-skills` (or `~/team-skills-<prefix>`) if that folder doesn't exist yet, and
   points every agent's `skills.external_dirs` there with an absolute path.
5. With `--prefix`, rewrites teammate names in each SOUL, routine and starter skill (`qa` → `acme-qa`), so two teams
   never cross-wire. `hermes profile update` restores the shipped text, so re-run the installer with the same
   `--prefix` after an update.

Shipped routines (the Chief's morning brief and weekly review, the Ops scorecard, the Builder's weekly Hermes update
check) **arrive paused**. Turn them on in Desktop → Routines once their inputs exist.

After installing, set each agent's model (`<name> model`) using the tiers in `ROSTER.md`, fill in
`~/team-skills/business-brief/SKILL.md`, and follow the course from [Day 4](../course/day-04-phone-and-channels.md).

## Make it yours

Copy `team/` into your own **private** repo, edit the SOULs and skills for your business, and install from there
(`hermes profile install github.com/you/your-team/agents/chief` only works if each agent is its own repo root, so for
a monorepo, clone it and install from the local folders). Never commit `.env`, `auth.json`, `memories/`, `sessions/`
or `state.db`; each agent folder ships a `.gitignore` that excludes them.

## What this team will not do

The SOULs, approval rules and Hermes 1.0's own defaults keep these with the owner:
- sending, publishing, spending, merging, deploying and deleting;
- letting a remote agent onto your computer (off by default).

Unattended turns (routines, webhooks, Kanban wakes) refuse merges, releases and pushes to `main` no matter what a
prompt says.
