# 09 — Cron & Durable Background Systems

*Targets Hermes v1.0.0. Source: `user-guide/features/cron.md`, `loops.md`, `delegation.md`, `kanban.md` at tag v1.0.0. Verify with `hermes cron --help`.*

Four systems run alongside the main conversation loop. Know which one to reach for.

## Cron (durable scheduled jobs) — the always-on backbone

In the Desktop and Webapp, cron jobs are called **Routines** (the rail item "Routines" is a create/edit/pause page over plain cron jobs, so `hermes cron list` shows them too; the agent-side tool is `cronjob_manage`). Survives restarts. This is how a business agent sends a daily pipeline report, runs a nightly
backup, or polls Stripe for unpaid invoices — unattended.

```bash
hermes cron list                       # --all includes disabled
hermes cron create "0 9 * * *"         # daily 9am; also "30m", "every 2h", ISO timestamp
hermes cron edit ID                    # schedule / prompt / delivery
hermes cron pause|resume|run|remove ID
hermes cron status
hermes cron runs / incidents / doctor   # history, failures, diagnostics
hermes pause | hermes resume           # global emergency stop (no new cron fires, kanban dispatch or gateway turns)
```

Per-job knobs that matter: `skills` (preload), `model`/`provider` override, `script`
(pre-run data collection; `no_agent=True` makes the script the whole job — the classic
watchdog), `context_from` (chain job A's output into job B), `workdir` (run in a repo with its
`AGENTS.md` loaded), and multi-platform delivery.

**Delivery reality check:** a cron job only *messages* you if its `deliver` targets a
gateway-connected platform (e.g. `telegram`, `all`). A CLI/TUI-scheduled job with default
delivery is saved but not pushed into your terminal. **Inbox (1.0):** a job created in a Desktop or Webapp chat now delivers to
the **Inbox** by default (`deliver: "inbox"`): each run's own session is filed with an unread badge and a notification, and
replying turns it into a normal chat. It no longer posts a note into the chat that created it. Other tokens include
`bot-chat`, `bot-chat:<agent>` and comma lists.

**Business examples:**
- Daily pipeline summary → Telegram at 8am (`crm-lite` weekly-report pattern).
- Poll Stripe for `unpaid` estimates older than 3 days → nudge the owner.
- Nightly `crm.db` backup to cloud storage.

## Delegation (`delegate_task`) — parallel subagents

Spawn an isolated subagent with its own context + terminal. Single or batch (parallel, capped
by `delegation.max_concurrent_children`, **default 10**). **Async by default**: the call
returns a handle and the child's result re-enters the conversation when done. Steer or stop live
children with `delegate_task` `list/steer/stop` or `/agents`. Roles: `leaf` (default, can't
re-delegate) vs `orchestrator`. **No step cap by default (1.0):** `delegation.max_iterations` is unlimited unless you set
it. **Resumable, not lost:** each child has a durable record, so a child stopped by a restart, crash, usage limit or
provider refusal can be continued with `delegate_task(action="continue", subagent_id=..., message=...)` (a still-running
child is steered instead). `delegation.auto_resume: true` (default off) resumes them automatically. For work that must
outlive the process on a schedule, use cron or `terminal(background=True, notify_on_complete=True)`.

## Curator (skill lifecycle) — covered in `04-skills-system.md`

Background maintenance of agent-created skills. Never deletes (max action = archive). Free
inactivity sweep; the LLM "consolidate overlapping skills" pass is opt-in.

## Kanban (multi-agent work queue)

Durable SQLite board for multi-agent (CLI: profile) / multi-worker collaboration. `hermes kanban <init|
create|assign|link|comment|unblock|watch|tail|runs|diagnostics|swarm>`. The gateway dispatches
workers; each run ends with `kanban_complete`, `kanban_request_review` or `kanban_block`; the
orchestrator is woken by `notify+wake` subscriptions. Single board per host (agents on other machines connect with `hermes peer` or A2A). Full guide:
`17-teams-and-orchestration.md`.

## Cron upgrades, `/loop`, `/goal`

- Cron jobs have **memory and continuity**, per-job reasoning effort, `deliver: bot-chat:<agent>`,
  `catch_up_missed`, `hermes cron doctor`, a fresh thread per run, and model pinning (`--pin`). Jobs can't create jobs unless
  `cron.allow_agent_scheduling: true`. Unattended approvals default to deny.
- `/loop` re-runs a prompt on a timer or self-paced inside one session (`loops.max_ticks` 100; `--forever` lifts the cap,
  `--later` skips the immediate first run, `--times N`, `--until <cond>`). **`/heartbeat` and `/hb` are retired into
  `/loop`**: `/heartbeat every 10m X` is now `/loop 10m X --later --forever`. For overnight or unattended schedules use cron.
- `/goal` judge-driven loop in one session (`goals.max_turns` **250** since v1.0.4, was 20 in v1.0.0; the judge fails open: set your own cap for unattended goals). Add deterministic **quality gates**
  with `/goal gate add <command>` (the command must exit 0 before the goal can complete) and, new in 1.0,
  `/goal gate add --freeze <path> <command>` so the agent cannot pass a gate by editing the files it checks. On messaging
  platforms, adding a gate needs a gateway admin.

## Choosing between them

| Need | Use |
|---|---|
| Runs on a schedule, must survive restarts | **cron** |
| React to an external event | **webhooks** (`07-...`) |
| Parallelize a bounded subtask now | **delegate_task** |
| Long autonomous mission | spawn a `hermes` process (see skill's spawning section) |
| Coordinate a team of agents on one machine | **kanban** + the Agents view / group chats |
| Talk to an agent on another machine | **`hermes peer`** or **A2A** |
