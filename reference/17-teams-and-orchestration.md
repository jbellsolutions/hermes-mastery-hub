# 17 — Teams & Orchestration (one orchestrator, many employees)

*Source: `user-guide/features/delegation.md`, `guides/delegation-patterns.md`, `features/kanban*.md`, `messaging/a2a.md`,
`messaging/relay.md`, `bot-mode.md`, `features/bot-screen.md`, `features/goals.md`, `loops.md`, `heartbeat.md`, `cron.md`,
`messaging/telegram.md`, `messaging/discord.md`, `developer-guide/multiplexing-gateway.md` (tag v1.0.0).
Defaults confirmed in `hermes_cli/config_defaults.py`. Items marked INFERRED are synthesis, not doc statements.*

> **A worked example.** `../team/` is this course's reference one-person team: eight agents (CLI: profiles) — `chief`,
> `research`, `growth`, `sales`, `inbox`, `ops`, `builder`, `qa` — wired with the patterns below. The Hermes docs do not
> prescribe a one-person-business setup; that framing is the course's own, built from the roster, Kanban and cost-strategy
> patterns the docs do describe.

## The menu — pick the smallest thing that works

| Pattern | What it is | Survives restart? | Crosses machines? | Use it for |
|---|---|---|---|---|
| **Skills on one agent** | One agent, many procedures | yes | no | Solo operator; roles that share memory |
| **Subagent delegation** (`delegate_task`) | Child agents forked in-process, fresh context, summary returns | **resumable** (durable record; `continue` or `auto_resume`) | no | Research fan-out, reviews, parallel drafting |
| **Kanban board** | Durable SQLite work queue; cards assigned to agents; gateway dispatches workers | yes | **no** (one board per host) | Orchestrator → employee work with audit trail, review, unblocking |
| **Agents view + group chats** (formerly Bot Mode) | Each agent is a named teammate with a permanent "Bot Chat"; group chats of 2–6 agents run **on a gateway** and can seat agents from other machines | yes (keeps going with Desktop closed) | **yes** (through each machine's gateway) | Team chat, @-mention handoffs, routines |
| **`hermes peer`** | Hermes-to-Hermes DMs and long runs over the peer's `api_server` | yes | **yes** | Your agents on different VPSs/Mac minis; always-on headless delivery |
| **A2A v1.0** | Open Agent2Agent protocol over HTTP JSON-RPC/SSE | yes | **yes** | Talking to non-Hermes agents (LangChain, CrewAI, ADK) or across orgs |
| **Cron (Routines) / `/loop` / `/goal`** | Schedules and self-driving loops for one agent | cron yes | — | Standups, reports, monitors, "keep going until done" (`/heartbeat` is retired into `/loop`) |
| Relay (experimental) | Holds platform bot tokens off-box; gateway dials out | — | — | Hosting/NAT — **not** agent-to-agent |

## 1. Delegation (fast, disposable)

- Async by default: the call returns a handle; the result lands as a new turn.
- Defaults: `max_concurrent_children: 10`, `max_spawn_depth: 1` (flat), **no step cap** (`max_iterations` is unlimited unless
  you set it; it was 250 before 1.0), `subagent_auto_approve: false`, `worktree_isolation: false`, `max_summary_chars: 24000`.
- **Resume, don't redo.** Every child has a durable record. One stopped by a restart, crash, usage limit or provider refusal
  is *resumable*: `delegate_task(action="continue", subagent_id=..., message=...)` rebuilds it from its saved transcript
  and gives it a follow-up (a still-running child is steered instead). `delegation.auto_resume: true` (default off) does it
  automatically, checking every 15 seconds and giving up after 2 attempts or 360 minutes; nested children never auto-resume.
- **Worktrees.** `delegation.worktree_isolation: true` gives each child its own git worktree
  (`<repo>/.worktrees/subagent-<id>`). Clean, unchanged trees are pruned; dirty or committed ones are kept. A `worktrees:`
  config block adds a sweep that archives dirty or unpushed idle trees to `refs/hermes/archive/<tree>`
  (`archive_retention_days`, default 30); `hermes worktree restore` brings one back.
- Children inherit the parent's tools but **cannot** use `clarify`, `memory`, `send_message`, `cronjob`, `start_chat`, or delegate
  further unless given `role="orchestrator"`.
- Control: `delegate_task` actions `list` / `steer` / `stop` / `continue`; `/agents` (F6 in the CLI, Ctrl+T in the TUI, a panel with Steer/Stop in Desktop); `output_schema` for JSON results.
- Pin a cheap worker model globally with `delegation.model` / `delegation.provider`.
- **Children know nothing** — pass every fact they need in `context`.

## 2. Kanban (the durable team backbone)

```bash
hermes kanban init
hermes kanban create "Draft 3 cold-email variants for gyms" --assignee copy --skill cold-email
hermes kanban create "QA the variants" --assignee qa --model <cheap-model>
hermes kanban link <parent> <child>   # parent → child dependency
hermes kanban watch | tail | runs | diagnostics
hermes kanban swarm ...            # workers → verifier → synthesizer
/kanban ...                        # from any chat
```

- The dispatcher runs inside the gateway (`kanban.dispatch_in_gateway: true`, ticks every 60s) and spawns
  `hermes -p <assignee> chat -q` as a real OS process.
- Every worker run must end with exactly one of `kanban_complete`, `kanban_request_review`, `kanban_block`.
- Orchestrator agent: enable the `kanban` toolset (`hermes -p boss tools enable kanban --platform slack`). Orchestrator
  guidance is injected automatically. It reads each employee's description (`hermes profile describe`, or `--description` at
  create time) to route work; `hermes kanban decompose` fans a triage task into child tasks routed the same way.
- Reporting back: subscriptions with `--delivery-mode notify+wake` wake the orchestrator for a real turn when a card
  completes, blocks, or requests review. `hermes kanban notify-subscribe` can also target a team group chat (set the
  destination with its notify-target arguments).
- Limits: `max_in_progress`, `max_in_progress_per_profile` (per-agent cap), `failure_limit` (2), `dispatch_stale_timeout_seconds` (4h).
- Workers can't see sibling cards — **stamp shared decisions into every card body**.
- Scratch workspaces are deleted on completion unless files are declared as `artifacts`.

## 3. The Agents view (the team chat layer, formerly Bot Mode)

- In 1.0 the Desktop/Webapp **Agents** view turns your agents into a roster of named teammates (Bot Mode is the old name).
  Each agent has one permanent **Bot Chat** (a forever-chat: `/new` inside it is rerouted to `/compact`), a hub with
  Overview, History and Settings, and optional sections to organize the roster. The CLI opens the same agent with
  `hermes -p <agent> chat`.
- **Routines** are the agent's cron jobs (the Overview lists them with on/off toggles and "+ New routine"; the CLI is still
  `hermes cron`). A job created in a Desktop or Webapp chat delivers to the **Inbox** by default (unread badge, reply to
  continue); `deliver: bot-chat:<agent>` hands a report to an agent so the orchestrator processes it as a real turn.
- **Group chats (2–6 agents):** every new group chat is owned by a gateway, so it keeps running when you close Desktop and
  can seat agents from other computers (only text is sent to remote agents). You can change members in a live chat and keep
  its history. Hard caps of 3 serial rounds and 10 messages per send pause the discussion with **Continue** / **Stop**;
  `@user` escalates to you. A message that names nobody is routed by a room setting: **Everyone** (default), a **lead**,
  or **Pick who answers automatically** (a router model, `auxiliary.group_router`). A "Waiting on teammates" card lists
  unanswered messages to other agents. Stop holds the members until `@all`/`@everyone` releases them.
- `message_agent(target=…)` lets agents DM each other (fire-and-forget, with a completion notification); it works from the
  canonical Bot Chat.
- Headless setups: a chat only counts as a Bot Chat if it's titled exactly `Bot Chat` and some `profile.yaml` has
  `ui_meta: {hermes-bots: {}}`.
- **Bot Screen:** each agent can get its own Xfce desktop on a Linux host, streamed into Desktop so a human can take over
  for login, 2FA, CAPTCHA or payment.
- **Execution on This Computer** (Settings → Machines → Your computer, **off by default**): lets a remote, SSH or Hermes
  Cloud agent run `terminal`, `read_file`, `write_file`, `patch` and `search_files` on the computer where Desktop is open
  (`device="user"`). Since v1.1.0: a per-agent On/Off switch set by a one-time "Let <agent> use this computer?" card (the old machine-wide Off / Ask every time / Always allow modes are gone; ref 21 §7). Desktop-only; dangerous-command approvals still apply.

## 4. Group chats with multiple bots (Telegram/Discord)

This is the messaging-platform version (separate from the Desktop group chats above). Put each agent's bot in one group and stop them talking in circles:

```yaml
telegram:
  require_mention: true
  exclusive_bot_mentions: true
  bots_require_mention: true
gateway:
  bot_loop_guard: {enabled: true, max_events: 20, window_seconds: 300, cooldown_seconds: 600}  # the defaults
```
Plus `TELEGRAM_ALLOW_BOTS=mentions` in `.env`. Discord has `DISCORD_ALLOW_BOTS` and inline-mention handoffs.

## 5. Across machines

**`hermes peer`** (Hermes ↔ Hermes)
```bash
hermes peer add spark --url http://spark.lan:8377 --key <peer's API_SERVER_KEY>   # key stored in ~/.hermes/.env
hermes peer dm spark "status?"
hermes peer run spark "..." --idempotency-key weekly-report-2026-10-12
hermes peer status | stop
```
Then `message_agent(target="spark/researcher")`. NAT is one-way: laptop → VPS works; VPS → home needs Tailscale/VPN.

**A2A** (Hermes ↔ anything)
- Outbound: `hermes tools enable a2a --platform …` → `a2a_discover`, `a2a_call`, `a2a_orchestrate` (all/first/best).
- Inbound: `gateway.platforms.a2a` on port 9900; Agent Card at `/.well-known/agent-card.json`.
- No token → localhost only. Remote exposure needs `A2A_BEARER_TOKEN` or `A2A_PEER_TOKENS` **and** `A2A_HOST`.
  Rate limit 60/min, HMAC-signed push webhooks, audit log `~/.hermes/a2a_audit.jsonl`.
- `A2A_MAX_PINGPONG_TURNS` defaults to 5 (hard max 20). Long tasks: raise `A2A_REPLY_TIMEOUT` (300s) or use push.

**Kanban does not span hosts.** Use one board per machine, and peers, A2A or gateway-run group chats between machines. Cross-machine group chats and the Inbox need no extra setup beyond adding each machine under Settings → Machines.

## 6. Blueprint: a "pod" (one orchestrator + N employees)

INFERRED synthesis of the native pieces above:

```
one machine (VPS / cloud computer / Docker)
└── one multiplexed gateway
    ├── agent: boss       ← orchestrator. toolsets: kanban, memory, gateway. Strong model.
    ├── agent: sdr        ← employee. own SOUL, skills, bot token, cheap model
    ├── agent: content    ← employee
    ├── agent: ops        ← employee
    └── agent: qa         ← independent checker (reviews other employees' cards)

work:      boss creates kanban cards → employees claim → complete / request_review / block
reporting: notify+wake subscriptions → boss; routines (cron) → Inbox, or deliver: bot-chat:boss
team chat: a gateway-run group chat in Desktop/Webapp, or one Slack/Telegram group (mention-only + loop guard)
human:     you DM any bot directly, or talk to boss in its Bot Chat
cross-pod: hermes peer / A2A / group chats that seat agents from other machines
template:  each employee is an agent distribution (git repo) → `hermes profile install … --name client-x-sdr`
safety:    unattended turns (cron, webhook, Kanban wake) refuse merges, releases and pushes to main by default
```

The course's eight-agent version of this pod (`chief`, `research`, `growth`, `sales`, `inbox`, `ops`, `builder`, `qa`) is laid out in `../team/ROSTER.md`.

What still needs your glue (INFERRED): routing a human's group-chat request into cards (orchestrator SOUL/prompt), daily
roll-ups (cron prompts you write), cost reporting per employee, and onboarding interviews. External CLIs (Codex/Claude
Code) as kanban workers are "not yet a paved path."

## Footguns

- **Spend multiplies:** depth 3 × 3 children = 27 leaves, and subagents have **no step cap** unless you set `delegation.max_iterations`. Every loop tick and bot-chat delivery is a full turn.
- `/goal`'s judge **fails open** — the turn budget (`goals.max_turns`, **250** since v1.0.4; it was 20 in v1.0.0) is the real backstop, so lower it for unattended agents.
- Two gateways with `kanban.dispatch_in_gateway: true` on one board race for claims. Exactly one dispatcher.
- Worker exit codes: 75 = rate-limited (requeued), 78 = bad credential/model (blocked first try).
  3 protocol violations auto-block a card. Linking a support card under a blocked parent deadlocks both.
- systemd installs need `loginctl enable-linger` or workers die with your SSH session.
- Delivery is at-least-once. Don't resend `message_agent`/`peer dm` when the outcome is unknown — use idempotency keys.
- Unattended approvals default to deny; subagents never get an interactive approval prompt.
- Cron jobs can't create cron jobs unless `cron.allow_agent_scheduling: true`.
- Bot-room members need history compression or they start returning empty replies.
