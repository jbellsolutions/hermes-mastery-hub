# 24 — Architecture internals: how the pieces fit

*How the gateway, sessions, hooks, plugins, Kanban, goals/loops/heartbeat, rooms, memory, approvals, tool search, the
Desktop app and dashboard plugins actually fit together in Hermes **v1.1.1** (`4f19896848cf`). Written for people who
will build on Hermes (persistent agents, co-founder, Jarvis), not for end users. Research date 2026-12-25.*

**Citations.** `[d: path]` = docs page under `apps/docs/content/en/` at v1.1.1. `[s: path]` = source file or
directory at v1.1.1, checked to exist (`test -e` on a `git archive` export). Internals move fast (see #78647
"godfile eradication" in ref 23); re-check paths before relying on them in code. **Reading:** marks this hub's
interpretation.

## 0. One picture

```text
            Telegram / Slack / Discord / Teams / email / SMS / webhooks / API server / relay
                                         │  (platform adapters, plugins/platforms/<name>/)
 Desktop app ── local control socket ──┐ │
 Webapp (:9120) ── WebSocket/JSON-RPC ─┤ ▼
 Mobile ── tunnel → :9120 ─────────────┴─► GatewayRunner  (gateway/run.py + run_*.py mixins)
 CLI/TUI ── gateway-owned local sessions ┘   │ authorize → session key → slash cmd? → busy guard
                                             │ hooks: pre_gateway_dispatch, post_gateway_admission
                                             ▼
                        AIAgent  (run_agent.py facade; agent/conversation_loop.py, agent/turn_*.py)
         prompt (system_prompt.py/prompt_builder.py) · provider (runtime_provider.py) · 5 API modes
         tool dispatch: tools/registry.py → pre_tool_call → approval/gate.py → handler → post_tool_call
         agent-level tools: memory, todo, session_search, delegate_task (agent/tool_executor.py)
                                             │
     ┌──────────────┬───────────────┬────────┴───────┬────────────────┬──────────────────┐
     ▼              ▼               ▼                ▼                ▼                  ▼
 state.db       memories/       cron/ (jobs.json  kanban.db +      hosted rooms      plugins (in-process
 (SQLite WAL,   MEMORY.md,      + scheduler)      dispatcher       (gateway/hosted_  or plugins.isolation:
 FTS5, ledgers) USER.md +       ticked by the     inside the       room_*.py)        host), MCP, provider
                1 provider      gateway           gateway                            registries
```
Sources: [d: developer-guide/architecture.md], [d: developer-guide/gateway-internals.md],
[d: developer-guide/gateway-local-sessions.md]. **Reading:** the gateway is the hub of everything in v1.x. The
CLI, TUI, Desktop, Webapp and Mobile are increasingly *clients* of a gateway rather than separate runtimes.

## 1. Agents (profiles) and HERMES_HOME: the isolation unit

- An **agent** (formerly "profile", `hermes -p <name>`) is a directory: `<root>/profiles/<name>/` with its own
  `config.yaml`, `.env`, `state.db`, memories, skills, logs, hooks and plugins. `get_hermes_home()` resolves the home
  from a context-local override, then `HERMES_HOME`, then the platform default (`~/.hermes`,
  `%LOCALAPPDATA%/hermes`). [d: developer-guide/session-storage.md "Hermes home and agent isolation"]
- Child processes must be handed `HERMES_HOME` explicitly; "a subprocess that drops `HERMES_HOME` can fall back to
  the default agent", and changing `HOME` is not a safe way to select an agent. [same page]
- Design principle: "Each agent (`hermes -p <name>`) gets its own HERMES_HOME, config, memory, sessions, and gateway
  PID." [d: developer-guide/architecture.md "Design Principles"]

**Reading:** for Justin's fleet, "one agent = one profile directory" is the unit of backup, permissions, memory and
plugin enablement. Anything you script (cron wrappers, ops scripts) must pass `HERMES_HOME` or `-p`.

## 2. The gateway

### 2.1 Composition
`GatewayRunner` in `gateway/run.py` is a facade composing `gateway/run_*.py` mixins (startup, adapters, inbound,
turn, busy, goals, notifications, shutdown) and `gateway/slash_commands_*.py` handlers. Other key files:
`gateway/session.py` (SessionStore, session keys), `gateway/delivery.py` (outbound), `gateway/pairing.py`,
`gateway/hooks.py`, `gateway/mirror.py`, `gateway/status.py` (token locks), `gateway/platform_registry.py`
(adapter registry + deferred loaders). [d: developer-guide/gateway-internals.md "Key Files"; s: those files]

### 2.2 Message flow
1. An adapter normalises a platform event into a `MessageEvent`. Adapters extend `BasePlatformAdapter`
   (`gateway/platforms/base.py`) and implement `connect/disconnect/send/get_chat_info`.
2. **Two-level busy guard:** level 1 in the base adapter queues messages for an active session and sets an interrupt;
   level 2 in `gateway/run_inbound.py` intercepts `/stop`, `/new`, `/queue`, `/status`, `/approve`, `/deny`, and
   everything else interrupts the running agent. `/approve` etc. are dispatched inline to avoid races.
3. `_handle_message()` resolves the session key, authorises, dispatches slash commands (table-driven via
   `gateway/run_busy.py`), or creates an `AIAgent` with the session history and runs it.
4. The reply goes back through the delivery adapter. [d: developer-guide/gateway-internals.md "Message Flow"]

**Session key format:** `agent:{namespace}:{platform}:{chat_type}:{chat_id}`, e.g.
`agent:main:telegram:private:123456789`; build it with `build_session_key()`, never by hand. [same page]

**Authorization order:** per-platform allow-all → platform allowlist → DM pairing → global allow-all → **deny**.
[same page "Authorization"; d: user-guide/security.md "User Authorization (Gateway)"]

### 2.3 Multiplexing (one gateway, many agents)
- `gateway.multiplex_profiles` (default true at v1.1.1, ref 21 §2) runs every served agent in **one process**: each
  gets its own adapters, secrets, sessions and cron ticks; they share one event loop, HTTP listener, process lock and
  status surface. Design constraint: "agent A's turns must never observe agent B's state". [d: developer-guide/multiplexing-gateway.md "Overview"]
- Every inbound event carries a frozen `RoutingIdentity` (`gateway/session_identity.py`) with a `transport_profile`
  (the bot that received it) and a `runtime_profile` (the agent that executes). `gateway/authz_mixin.py` separates
  `_intake_adapter_for` from `_delivery_adapter_for`. A route to an unserved agent is dropped, never keyed into
  `agent:main`. [same page "Per-bot session lanes", "Intake vs delivery"]
- `SessionStore` resolves the DB at call time per agent (`profiles/<name>/state.db`). [same page "Per-agent persistence"]
- **Known limitations (still process-global):** MCP discovery and tool registration ("the first agent to start wins
  the discovery slot", tracked in #67605), terminal/sandbox env (`TERMINAL_*`), built-in tool registry, provider
  registries (with per-agent overlays), HTTP listener/relay/process lock. [same page "Known limitations"]
- Non-goal: multiplexing isolates *agents*, not *end users*. [same page "Non-goals"]
- Under multiplexing there is one gateway per host, owned by whichever agent launched it
  (`gateway/host_rendezvous.py` publishes PID/home/served set). [d: developer-guide/gateway-internals.md "Process Management"]

**Reading:** if two of Justin's agents need *different* MCP servers with conflicting names, or must never share an
MCP process, run them as standalone gateways (multiplexing off for that agent) until #67605 lands. Open issue #143547
(unified-gateway post-merge bugs, ref 23 §7) is the one to read before each upgrade.

### 2.4 Delivery and background work
- Delivery modes: direct reply, home channel, explicit target (`telegram:-100…`, also `hermes send`), cross-platform.
  **Cron deliveries are not mirrored into the gateway session**; they live in the cron session. [d: developer-guide/gateway-internals.md "Delivery Path"]
- Owed replies are rows in `delivery_obligations` (`gateway/delivery_ledger.py`). [d: developer-guide/session-storage.md "Architecture Overview"; s: gateway/delivery_ledger.py]
- Background maintenance inside the gateway: cron ticking, session housekeeping, memory flush before cache eviction,
  cache refresh. `terminal(background=true, notify_on_complete=true)` arms a watcher that starts a new agent turn on
  completion. [d: developer-guide/gateway-internals.md "Background Maintenance", "Background process notifications"]

### 2.5 Clients: Desktop, Webapp, Mobile, CLI
- Each gateway listens on a **local control socket**; public verbs `identify`, `resolve-profile`, `session-ticket`
  (to get a WebSocket ticket). Everything else is internal to Desktop/dashboard/updater. [d: developer-guide/gateway-internals.md "Local control socket"]
- The gateway can create fresh **CLI/TUI/GUI local sessions** itself (`session.create` over JSON-RPC) "without
  starting `tui_gateway`'s separate agent runtime"; `GatewayRunner`/`TurnRunner` own execution and approvals.
  [d: developer-guide/gateway-local-sessions.md]
- The **Webapp** is the Desktop workspace served by the gateway at `127.0.0.1:9120` (`hermes webapp`); binding beyond
  loopback turns on the sign-in gate. Mobile connects to the same listener through a tunnel. [d: user-guide/desktop.md; d: user-guide/mobile.md]

## 3. The agent loop

- `AIAgent` (`run_agent.py` facade; loop in `agent/conversation_loop.py` and `agent/turn_*.py`) with five API modes:
  `chat_completions`, `codex_responses`, `anthropic_messages`, `bedrock_converse`, `codex_app_server`. All converge on
  an OpenAI-style message format. [d: developer-guide/agent-loop.md "API Modes"]
- Turn lifecycle: build or reuse the cached system prompt → preflight compression if >50% of context → build API
  messages → inject ephemeral layers (budget warnings, context pressure) → caching markers → interruptible API call →
  tool calls loop, or persist + flush memory + return. [same page "Turn Lifecycle"]
- Tool execution: one call runs inline; several run concurrently in a `ThreadPoolExecutor` (interactive tools like
  `clarify` force sequential); each result is written to the session DB as soon as it finishes. Per call:
  resolve handler (`tools/registry.py`) → `pre_tool_call` hook → dangerous-command check (`approval/gate.py`) →
  handler → `post_tool_call`. [same page "Tool Execution"]
- Agent-level tools intercepted in `agent/tool_executor.py`: `todo`, `memory`, `session_search`, `delegate_task`.
- Budgets: `agent.max_turns` unlimited by default; subagents get independent budgets from `delegation.max_iterations`.
  [same page "Iteration Budget"]
- Prompt stability is a design principle: the system prompt does not change mid-conversation (cache), except
  explicit actions like `/model`. [d: developer-guide/architecture.md "Design Principles"]

## 4. Sessions and storage

- One SQLite DB per agent (`state.db`, WAL): `sessions`, `messages`, `messages_fts` + `messages_fts_trigram` (FTS5),
  `session_model_usage`, `gateway_routing`, `compression_locks`, `async_delegations`, `delivery_obligations`,
  `runtime_epoch`, `session_admissions`, `worker_executions`, `worker_receipts`, `schema_version` and more.
  [d: developer-guide/session-storage.md "Architecture Overview", "Other tables"]
- **Durable input FIFO and owner fence:** `session_admissions` (queued → started → terminal; `unknown` on owner loss,
  never replayed) and the `runtime_epoch` row (the gateway captures it at boot and checks every write; only the
  process holding the agent's gateway lock file (flock) may bump it). This is why a crash never silently re-runs a half-finished tool (ref 21 §3).
  [same page]
- **State compatibility gate:** a build that cannot read saved state refuses the takeover (`IncompatibleSavedState`);
  `persistence/sqlite/authority/state_compat.py`. This is what `hermes update --check-state-compat` checks (ref 21 §3).
  [same page]
- Session lineage via `parent_session_id` across compressions; `hermes sessions recover` copies row tables but not the
  runtime ledgers. [same page]
- Sessions are SQLite-only; a pluggable SessionDB (Postgres/MySQL) is RFC #23717, needs-decision (ref 23 §7).

## 5. Memory

- Built-in memory = two files in `<home>/memories/`: `MEMORY.md` (2,200 chars) and `USER.md` (1,375 chars), injected as
  a **frozen snapshot at session start**; writes during a session persist to disk immediately but reach the prompt only
  at the next session. [d: user-guide/features/memory.md "How It Works", "How Memory Appears in the System Prompt"]
- On messaging platforms a chat is one continuous session that survives restarts, so memory refreshes only on
  `/new`/`/reset`/`/resume`. "Practice: run `/new` at natural boundaries." [same page "Memory Needs Session Boundaries"]
- **External memory providers** (Honcho, Mem0, Hindsight, …) are `MemoryProvider` subclasses with their own loader;
  **exactly one active at a time** (`plugins/memory/__init__.py`). In the gateway, provider tools route
  `AIAgent._invoke_tool() → MemoryManager.handle_tool_call() → provider.handle_tool_call()`; `on_session_end()`
  flushes. [d: user-guide/features/plugins.md "Plugin sub-categories"; d: developer-guide/gateway-internals.md
  "Memory Provider Integration"; s: agent/memory_manager.py, agent/memory_provider.py]
- Multi-provider routing (#24770) is labelled **wontfix** (ref 23 §7).

**Reading:** for a co-founder/Jarvis agent, design memory as: built-in files for identity/preferences (small,
curated, `memory.write_approval: true` if a person should review), one external provider for shared cross-agent
recall, and `session_search` for history. Don't plan on two providers per agent.

## 6. Plugins, hooks and middleware: the extension points

### 6.1 Four kinds of "plugin" that share nothing
| Kind | Where | API | Docs |
|---|---|---|---|
| Python plugin (tools, hooks, commands, platforms, providers) | `~/.hermes/plugins/`, pip entry point `hermes_agent.plugins`, bundled `plugins/` | `register(ctx)` or `hermes_sdk` (0.1.0-beta) | [d: user-guide/features/plugins.md; d: developer-guide/plugins/sdk-guide.md] |
| Desktop plugin (UI) | `$HERMES_HOME/desktop-plugins/<id>/plugin.js` | `@hermes/plugin-sdk` (ESM, no build, hot-reload) | [d: developer-guide/desktop-plugin-sdk.md] |
| Dashboard plugin (UI, **deprecated**) | `manifest.json` + `window.__HERMES_PLUGIN_SDK__` | legacy | [d: user-guide/features/extending-the-dashboard.md] |
| Gateway hook | `<home>/hooks/<name>/HOOK.yaml + handler.py` | `handle(event, ctx)` | [d: user-guide/features/hooks.md] |

The desktop and dashboard SDKs "do not share code, APIs, or delivery. Only the backend `plugin_api.py` namespace
(`/api/plugins/<id>`) is shared". [d: developer-guide/desktop-plugin-sdk.md warning]

### 6.2 What a Python plugin can register
Tools, hooks, slash commands (run **in the gateway process**, so return text instead of printing), CLI commands,
injected messages (`ctx.inject_message`), live status messages (`ctx.post_message`), cards with no model turn
(`ctx.post_card`), bundled skills, platforms, image/video-gen backends, delegation providers, context engines, terminal
backends, computer-use drivers, **approval transports** (`ctx.register_approval_transport`), memory backends, a
host-owned LLM call (`ctx.llm.complete`), capability-gated MCP calls (`ctx.call_mcp`), model providers.
[d: user-guide/features/plugins.md "What plugins can do"]

Discovery order: bundled → user → project (not loaded by the gateway) → pip → Nix; later wins on name collision.
[same page "Plugin discovery"]

### 6.3 Isolation
`plugins.isolation: in_process` (default) imports third-party plugins into Hermes. `host` runs them in **one plugin
host process per agent** over a private pipe; crashes stay contained, and under multiplexing each host starts with only
that agent's environment and secrets. Secondary agents' dashboard plugins always run in their own host.
[d: user-guide/features/plugins.md "Running plugins out of process"] Open bug #174894 (secondary-profile plugin host
can't import dependencies) affects exactly this path (ref 23 §7). Some guard plugins (e.g. `airlock`) only work
in-process (ref 22).

### 6.4 Four hook systems
| System | Registered via | Runs in |
|---|---|---|
| Gateway hooks | `HOOK.yaml` + `handler.py` in `<home>/hooks/` (trusted by placement: no enable list, imported in-process at gateway start) | Gateway only |
| Plugin hooks | `ctx.register_hook()` | CLI + gateway |
| Shell hooks | `hooks:` block in `config.yaml` → scripts (can block / fail closed) | CLI, gateway, Desktop/TUI chat |
| Outbound webhooks | `hooks.outbound:` → signed HTTP events | CLI + gateway |
[d: user-guide/features/hooks.md intro and "Trust model"]

Plugin hooks fall into **directive/control** (`pre_tool_call`: any `block` beats any `approve`; `pre_llm_call`;
`pre_verify`; `pre_gateway_dispatch`; `post_gateway_admission`; `pre_background_review`), **transform**
(`transform_tool_result`, `transform_terminal_output`, `transform_llm_output`, `transform_api_error_classification`,
`pre_transcription`) and **observer** (session, API request, streaming, approval, human-input, subagent, room, Kanban
events). Full payload table: [d: user-guide/features/hooks.md "Shipped plugin-hook catalog"]; observer contract and
correlation IDs: [d: developer-guide/observer-hooks.md]; request/execution middleware for LLM and tool calls:
[d: developer-guide/middleware.md].

**Reading:** the hooks Justin's guards need are `pre_tool_call` (block/modify), `pre_llm_call` (inject context or
block), `llm_execution` middleware (hard cost cut-off, as `budget-leash` does), `pre_approval_request` /
`post_approval_response` (approval analytics), `subagent_start/stop` and the `kanban_*` observers (fleet health).

## 7. Approvals and safety, in execution order

For a tool call: plugin `pre_tool_call` (may block) → **hardline blocklist** (always-on floor) → user **deny rules**
(`approvals.deny`) → **per-tool policy** `approvals.tools` (strictest of deny > ask > allow; malformed rules *block*) →
dangerous-command detection in `approval/gate.py` with `approvals.mode` (`smart` default: an auxiliary LLM
auto-approves low-risk, auto-denies dangerous, escalates uncertain; `manual`; `off`) → permanent allowlist → prompt via
the surface (CLI, gateway card, Desktop, Mobile push, or a plugin approval transport) with timeout.
Unattended contexts (`cron_mode`, `single_query_mode`, `unattended_mode`) default to **deny**. A pre-confirmed internal
`terminal(force=True)` skips the approval layer but not the floor (deny rules, hardline block).
[d: user-guide/security.md sections "Approval Modes", "Hardline Blocklist", "User-Defined Deny Rules", "Per-Tool
Approval Policy", "Approval Flow (Gateway/Messaging)", "Permanent Allowlist"; s: approval/gate.py; defaults in ref 21 §2]

Also: protected paths and optional `HERMES_WRITE_SAFE_ROOT` for file writes; shared-chat approver rules
(`approvals.approvers`); `hermes approvals suggest` mines approval history. [same page] **Reading:** the exact ordering
between deny rules, `approvals.tools` and the gate is from the docs' section order and wording, not a code trace;
verify with `hermes approvals test` before relying on it.

## 8. Tool search (progressive disclosure)

`tools.tool_search.enabled: auto` (default). When a session has deferred tools (MCP and non-core plugin tools
automatically; cold built-ins named in `tools.tool_search.defer`, e.g. `computer_use`, `session_search`,
`image_generate`, `cronjob_manage`), the model sees three bridge tools instead: `tool_search(queries)`,
`tool_describe(names)`, `tool_call(calls)`. Working-set core tools (`terminal`, files, `memory`, `browser_exec`,
`web_search`, `delegate_task`, …) stay eager. `defer: []` keeps everything eager.
[d: user-guide/features/tool-search.md; s: tools/tool_search.py]

**Reading:** an agent with many Composio/MCP tools pays far less context per turn, but must "search" for a tool
first; if an agent seems unable to find a connected tool, check whether it is deferred.

## 9. Long-running work: goals, loops, heartbeats, cron, Kanban, delegation

| Primitive | Lives in | Driven by | Survives restart | Use for |
|---|---|---|---|---|
| `/goal` | one session | a judge model after each turn ("Ralph loop"), up to `goals.max_turns` (250) | state in `state_meta` as `goal:<session_id>`; `/resume` picks it up | one objective with a definition of done |
| `/loop` | one session | a timer (or self-paced) | persists per session, survives `/resume` and compression; not for unattended work (use cron) | polling / iterate-until-green while you work |
| `/heartbeat` | **retired** into `/loop … --later --forever` | timer | old heartbeats keep firing | — |
| cron job | outside sessions (`cron/jobs.py` → `jobs.json`) | `CronScheduler` provider, built-in ticks every 60 s in the gateway | yes | unattended schedules |
| Kanban card | board DB (`~/.hermes/kanban.db`, per-board DBs) | dispatcher inside the gateway (default every 60 s) | yes; crash → reclaim | multi-agent, durable, human-in-the-loop work |
| `delegate_task` | inside the calling session | the parent agent | finished/stopped children can `continue` | fan-out whose results belong in the parent's context |

Sources: [d: user-guide/features/goals.md "Goals vs Kanban"; d: user-guide/features/loops.md; d: user-guide/features/heartbeat.md;
d: developer-guide/cron-internals.md "Key Files", "Gateway Integration", "Fresh Session Isolation";
d: user-guide/features/kanban.md "Kanban vs. delegate_task", "Core concepts", "Gateway-embedded dispatcher"].
Code: `hermes_cli/goals/manager.py`, `hermes_cli/loops.py`, `cron/scheduler.py`, `cron/scheduler_provider.py`,
`hermes_cli/kanban_db.py`, `tools/kanban_tools.py`, `tools/delegate_task_tool.py`, `agent/subagents/`.

Key facts:
- `/goal` never creates Kanban cards; a card created with `--goal` borrows the same continuation engine inside its
  worker. [d: user-guide/features/goals.md]
- Cron jobs run in a **fresh session** each time (MEMORY.md/USER.md still load), cannot ask questions, and have the
  cron toolset disabled (recursion guard). A missing named cron provider falls back to the built-in ("cron is never
  left without a trigger"). [d: developer-guide/cron-internals.md]
- Kanban: task statuses `triage | todo | ready | running | blocked | review | done | archived`; comments are the
  inter-agent protocol; workspaces `scratch` (deleted on completion), `dir:<abs path>`, `worktree`; tenants are a soft
  filter, boards the hard isolation boundary. Each card runs in an isolated managed worker under the agent's gateway;
  its `delegate_task` children count against `delegation.max_concurrent_children`. The dashboard Kanban UI is a thin
  layer over `plugins/kanban/dashboard/plugin_api.py` writing through `kanban_db`. [d: user-guide/features/kanban.md]
- Delegation: `delegation.max_concurrent_children` (10) is the hard per-call limit; the v1.1.1 rolling queue and USD
  ceiling were removed again on `main` (ref 21 §5).

**Reading, the Jarvis pattern in Hermes terms:** a long-lived "chief of staff" agent on a multiplexed gateway; cron for
schedules (proactive suggestions approved by Justin); Kanban as the durable work queue between specialist agents
(named delegation routes or `advanced-delegation` profile routes); `/goal` inside cards for "keep going until green";
Mobile push for approvals.

## 10. Rooms (group chats)

- Desktop/Webapp **group chats** seat 2–6 agents in one visible conversation; each member keeps a hidden per-room
  session and gets every room message since its last turn (up to ~200 messages or 32,000 characters).
  [d: user-guide/bot-mode.md "Groups and group chats"]
- **Hosted rooms** run on a gateway using the canonical session authority; a room may seat the agents its gateway
  serves plus those named in `hosted_rooms.profiles`; destinations reverse-check room ownership and membership.
  [d: developer-guide/hosted-profile-owners.md] Code: `gateway/hosted_rooms.py`, `gateway/hosted_room_driver.py`,
  `gateway/hosted_room_router.py`, `gateway/hosted_room_policy_checkpoint.py` and siblings.
- Observer hook `on_room_member_activity` fires per runtime event of a member turn. [d: user-guide/features/hooks.md]
- Rooms follow their agents' machines: transcripts and membership are mirrored into each connected machine that runs
  one of the room's agents. [d: user-guide/bot-mode.md]

## 11. Desktop app and UI extension

- Desktop is "contribution-driven": panes, routes, sidebar nav, status bar, palette, keybinds and themes all register
  into one registry, core included. A plugin is one ESM file default-exporting a `HermesPlugin`, importing only
  `@hermes/plugin-sdk`. [d: developer-guide/desktop-plugin-sdk.md]
- Capability tiers: `host.state.*` (read-only app state), `host.*` actions (toast, navigate, tail logs, restart the
  gateway, subscribe to events), `host.request` (the gateway JSON-RPC door: sessions, config, skills, cron), `ctx.rest`
  / `ctx.socket` (your own `plugin_api.py` backend at `/api/plugins/<id>`), `ctx.preview` (JS in a preview page, closed
  by default and allowed per origin), `ui.*` (the app's own components). [same page "Mental model"]
- The same plugins work in the **Webapp**; the legacy **dashboard** (`hermes dashboard`) is deprecated and slated for
  removal. [d: user-guide/desktop.md; d: user-guide/features/extending-the-dashboard.md]

**Reading:** any "agent ops" panel Justin wants (fleet spend, approvals inbox, cron health) should be a Desktop plugin
with a small `plugin_api.py`, so it works in Desktop, the Webapp and (through the Webapp) remotely. Don't start new
work on the dashboard SDK.

## 12. Gaps and sharp edges to design around

1. MCP is process-global under multiplexing (#67605). [d: developer-guide/multiplexing-gateway.md]
2. One external memory provider per agent (#24770 wontfix).
3. SQLite-only sessions (#23717).
4. Plugin host for secondary agents has an open dependency-import bug (#174894) and no websockets (HTTP 501).
5. Old internal imports (`hermes_state`, etc.) are removed in **v1.3.0** (ref 21 §9): build on `hermes_sdk`.
6. Internals are being split out of large files (#78647); file paths here may move within weeks.
