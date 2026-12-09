# Hermes Mastery — the 14-day course (Hermes Agent 1.0)

**Outcome:** by the end you run a one-person business with an eight-agent Hermes team: a Chief of Staff you talk to,
six specialists who do the work, and a QA agent that checks it. Every agent runs on Hermes Agent **v1.0.0 "Olympus"**,
the first release out of beta.

Two ways through it:

| Path | Days | You finish with |
|---|---|---|
| **Fast path (7 days)** | Days 1–7 | Hermes 1.0 installed and always on, `chief` + `qa` + your first specialist working Kanban cards, a daily brief arriving on your phone |
| **Full course (14 days)** | Days 1–14 | The whole eight-agent team, connected to your tools, running a real revenue workflow and a content engine, hardened, backed up, and packaged so it installs on a fresh machine |

One lesson a day. Each day is **Learn → Do → Check → Artifact**. Don't advance until the Check passes: a day you skip
is a day that breaks later in a way that is hard to trace. Lessons take as long as they take; there are no clock
estimates here.

## What changed in 1.0 that shapes this course

- **Profiles are now called agents.** The docs, the Desktop and the Webapp all say *agent*; each one appears on the
  **Agents** page with its own Overview, History and Settings. The CLI still says `hermes profile …` and `hermes -p
  <name>`; there is no `hermes agent` command. This course writes "agent" and shows the real command.
- **Hermes stays on.** New installs start at login, channels connect without a restart, updates wait for your work.
  That is what makes an always-on team practical for one person.
- **Unattended turns can't ship code**, **`/yolo` is admin-only in a private chat**, and a remote agent touches your
  own computer **only when you allow it**. The team's approval matrix is built on these defaults.
- **Routines** (cron) deliver to an **Inbox**; **group chats run on the gateway** across machines; **subagents survive
  crashes**. These are the team's plumbing.

Full list with sources: [`../reference/20-whats-new-in-1.0.md`](../reference/20-whats-new-in-1.0.md).

## The 14 days

### Week 1 — Stand up the core team (the fast path)

| Day | Lesson | Artifact |
|---|---|---|
| [1](day-01-install-and-mental-model.md) | Install Hermes 1.0 and learn the mental model | Hermes 1.0 running at login; the coach loaded |
| [2](day-02-your-chief-of-staff.md) | Your first agent: the Chief of Staff | `chief` with a real SOUL, model, approvals and memory rules |
| [3](day-03-skills.md) | Skills: teach the team once | A shared team-skills folder and your first two skills |
| [4](day-04-phone-and-channels.md) | Reach your Chief from your phone | A bot you message; the Inbox and Hermes Mobile wired |
| [5](day-05-qa-and-kanban.md) | QA and the Kanban board | `qa` installed; your first card reviewed by QA |
| [6](day-06-first-specialist.md) | Your first specialist and the orchestration loop | A specialist working cards the Chief created, with a goal and a gate |
| [7](day-07-routines-and-daily-brief.md) | Routines and the daily brief | A morning brief and a weekly review arriving on their own |

### Week 2 — The full one-person business

| Day | Lesson | Artifact |
|---|---|---|
| [8](day-08-full-team.md) | Install the whole team | Eight agents on the Agents page; a Team group chat led by `chief` |
| [9](day-09-connections.md) | Connections: MCP, plugins, logins | Each agent connected to exactly the tools its job needs |
| [10](day-10-revenue-workflow.md) | The revenue workflow, end to end | One real lead taken from research to an approved send to a drafted invoice |
| [11](day-11-content-engine.md) | The content engine | A week of approved content from one routine |
| [12](day-12-safety-and-cost.md) | Safety and cost | Approval rules tested; a model and spend plan per agent |
| [13](day-13-always-on-and-cloud.md) | Always on: backups, cloud, many machines | A backup you have restored; an optional cloud agent |
| [14](day-14-capstone.md) | Capstone: run the business for a day | A scorecard, a packaged team, and your next-month plan |

## The team you are building

See [`../team/ROSTER.md`](../team/ROSTER.md). Eight agents: `chief`, `research`, `growth`, `sales`, `inbox`, `ops`,
`builder`, `qa`. Each ships as an installable distribution in [`../team/agents/`](../team/agents/).

## How to take it with a coach

Load this hub as a skill on any agent (see the main [README](../README.md)) and say:
**"Be my Hermes coach. Start day 1."** The coach teaches one day at a time, runs the checks with you, and logs results
in [`../agent-feed/DAILY_LEARNING_LOG.md`](../agent-feed/DAILY_LEARNING_LOG.md). To get one lesson a day without
asking, make it a routine on Day 7.

## Rules the whole course follows

1. **Draft → approve → execute.** No agent sends, publishes, spends, merges, deploys or deletes without your yes.
2. **Verify against the live source.** If a command here disagrees with `hermes <command> --help` or the
   [official docs](https://hermes-agent.nousresearch.com/docs), the live source wins. Tell the coach so it can patch the
   hub.
3. **Evidence or it didn't happen.** Every Check is something you can see: a command's output, a card's state, a
   message on your phone.
4. **One function per agent.** If an agent needs two unrelated sets of credentials, it is two agents.
