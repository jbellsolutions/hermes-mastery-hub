# 22 — Plugin catalog shortlist (rated, for persistent agents)

*Snapshot of `plugin-catalog/` in `NousResearch/hermes-agent` at tag **v1.1.1** (`4f19896848cf`), 2026-12-25.
3,335 files = 3,334 entries + `removed.yaml`. This is a curated, opinionated shortlist for Justin's use cases
(persistent agents, co-founder, Jarvis). It is not an endorsement: every community plugin runs your code with your
privileges. Read [`18-plugins-mcp-and-extension-map.md`](18-plugins-mcp-and-extension-map.md) first.*

## Method

- **Source of every row:** `plugin-catalog/<name>.yaml` at v1.1.1 (fields `repo`, `sha`, `version`, `requires_hermes`,
  `tier`, `capabilities`, `description`, `known_issues`). Parsed with Ruby's YAML loader, read-only.
- **Repo signals** (stars, last push, license, archived) from `gh api repos/<owner>/<repo>` on 2026-12-25. Stars are
  weak evidence; most catalog repos were created in Oct–Dec 2026 and have 0–5 stars.
- **Tier** meanings come from the catalog docs: `official` = maintained by NousResearch; `verified` = verified by Nous to
  come from the vendor whose product it integrates; `community` = everyone else. Every entry is human-merged and pinned
  to an exact 40-hex commit; `requires_hermes` is enforced at install. [src: apps/docs/content/en/user-guide/features/plugin-catalog.md]
- **Catalog mix at v1.1.1:** 3,270 community, 29 official, 23 verified, 12 untiered; categories tools 1,620, desktop 574,
  models 232, automation 225, memory 179, general 168, web 128, platform 120, voice 80. Most common `requires_hermes`:
  `>=0.23.0` (515), `>=0.21.6` (490), none (411); only 87 require `>=1.0.0`.
- **Rating:** ★★★ = pilot now on one agent; ★★ = useful, pilot with the red flags handled; ★ = watch / reference
  design only. "Fit" is judged against Justin's stack; it is synthesis, not a source fact.
- **Install pattern for any of these** (do it on a test agent, never on the live install first):
  `hermes -p <test-agent> plugins install <name>` → read the capability consent screen → `hermes plugins validate`
  → run one real task → only then roll out. Turn off auto-update for community guards you depend on
  (`plugins.auto_apply` is on by default since v1.0.4; see ref 21).

## Top 10 for persistent agents

| # | Plugin | Tier | Version @ pinned sha | requires_hermes | Why it's in the top 10 | Red flags |
|---|---|---|---|---|---|---|
| 1 | `hermes-mobile-app-connector` | official | 2.0.4 @ `104633dfa7e0f3a8e9fe20462ddc7dd3f16c0060` | >=0.23.6 | Push for finished turns, **approvals**, questions, cron and webhook deliveries to Hermes Mobile; E2E-encrypted previews; `deliver: push`; `mobile_device` toolset (Calendar, Reminders, Health, Contacts, location, alarms). Installed by default on update. | Phone tools can read Health/Contacts/location; scope per agent. Needs a tunnel (Tailscale Serve recommended). v1.1.0 gateways broke mobile sign-in until v1.1.1 [RN1.1.1]. |
| 2 | `langfuse` | official | 2.1.1 @ `a42a3b2208a9ea3ab20e9a48b9878ed18a51f9d2` | >=0.21.7 | One trace per turn, generation per LLM call with Hermes' own cost, observation per tool call and subagent. The cheapest way to see what a 24/7 agent actually does and spends. | Content capture is sanitized by default; keep it that way. Self-host Langfuse if traces may contain client data. |
| 3 | `advanced-delegation` | official | 1.3.0 @ `efc918ec5612d89ed4ef1788556b5a130f1c10ae` | >=0.22.5 | `delegation.backend: profile_routes` runs a subagent *as one of your agents* (its model, credentials, skills, SOUL); `model_map` for fast/deep/local routes. This is the official way for a co-founder agent to hand work to specialist agents. | Profile routes carry that agent's credentials; pair with `approvals.tools` and a cost guard (the v1.1.1 `delegation.max_cost_usd_per_call` ceiling was removed again on `main` in `01d014afb4`, 2026-12-25, because it could silently never trigger). |
| 4 | `airlock` | community | 0.3.0 @ `4d3919745b97cd21d1448c04fc776b40f4552aa3` | >=0.21.6 | Taint-following guardrail: once a session reads untrusted content (web, email, MCP output, a customer's message), outbound messages, network writes, pushes, memory/skill/cron writes and browser input go through Hermes' own approval gate. Exactly the prompt-injection risk an inbox/Jarvis agent has. Apache-2.0, 17 stars. | Built for in-process plugins; under `plugins.isolation: host` it cannot tell third-party plugin tools from Hermes' own [catalog known_issues]. Last push 2026-10-29. |
| 5 | `budget-leash` | community | 0.1.2 @ `7b4126703e84826e8ff8a8926432057f7790686c` | >=0.22.0 | Hard per-session and per-day cost caps; blocks tool calls and cuts off model calls via `llm_execution` middleware with a synthetic reply (**fail-closed**), warns at 80%. The missing "spend guard" for unattended agents. | 0 stars, single maintainer, last push 2026-11-10; prices are estimates. Alternatives: `usage-guard` (subscription windows, 4 stars, active 2026-12-19), `cost-sentinel` (fleet-wide ledger + Desktop pane, **no license file**). |
| 6 | `hermes_otel` (repo briancaffey/hermes-otel) | community | 2.1.1 @ `1f01766ab64fe559c341cdc466d60d78661f8258` (subdir `hermes_otel`) | >=0.21 | OpenTelemetry traces/metrics/logs for sessions, LLM calls, tools, subagents, approvals **and Kanban events** (`kanban_task_*`, `on_kanban_dispatch_tick`). Best-maintained community observability plugin (96 stars, Apache-2.0, pushed 2026-12-26). | `content_capture` is **full and unclipped by default**: set preview/off before pointing it at a shared backend. |
| 7 | `hermes-watchdog` | community | 0.10.1 @ `c2d6774e1a46ad5789ba84b6e38f5b388e08025d` | >=0.22 | Cron health: when a scheduled job fails it retries / restarts / pauses, checks the next run, and only pings you when the fix didn't take; hands guesses to the agent with the error and output. | 2 stars; it can restart and pause things on its own: run in observe mode first. |
| 8 | `hermes-teammates` | community | 1.8.0 @ `28a7eb0d47afc09e75d535878e617775684f25da` | >=0.21.4 | A fixed team of named specialists with enforced toolsets and models (a reviewer limited to `todo` really gets no terminal), its own Kanban lane with Review, per-profile run ledger; uses the public `ctx.subagent_lifecycle`. 217 stars, active (2026-12-25). | Overlaps the v1.1.0 built-in "named delegation routes with tool caps" (#163290); prefer built-in where it's enough. |
| 9 | `hermes-verifier` | community | 0.4.1 @ `514ff4a7a937e391fca763ba3c9732103f351531` | >=0.21.5 | Independent verifier model reviews each turn delta, raises note/caution/blocker and can steer a blocker back before the main agent goes wrong; `VERIFIER.yml` roster of specialist reviewers. Fits the hub's "QA on a different model" doctrine. | 3 stars, last push 2026-10-12; adds model cost per turn. For code work, `foreman` (hackathon 1st place) is the deterministic complement. |
| 10 | `openshell` | verified | 0.1.2 @ `4deb6313c86bdffb53c8e4334a0a21ffb311713d` | >=0.23.6 | Runs a profile in an NVIDIA OpenShell sandbox: OS-enforced file/website limits, API keys and sign-ins masked as placeholders; toggle per agent (`hermes -p <agent> sandbox on`). The right containment for an always-on agent with broad tools. | **Beta**; downloads pinned NVIDIA binaries/images; on Windows the sandbox can reach every local service [catalog known_issues]. Linux-only alternative: official `bubblewrap` 1.5.6. |

Honourable mentions that just missed: `ariadne` (record/replay sessions to test a Hermes update before applying it),
`approved-send` (owner taps Send on a Telegram card before any iMessage/SMS/email leaves), `hermes-memory-wiki`
(official memory browser), `foreman` (deterministic "green check the agent did not rig").

## By category

Columns: tier · version @ sha · requires_hermes · repo signals (stars / last push / license, 2026-12-25) · what it does ·
red flags · rating. Full rows are in `plugin-catalog/<name>.yaml`.

### Spend and cost guards

Built-in first: `goals.max_turns` (250), `agent.max_turns`, `agent.run_budget_seconds` (wall-clock, null = off), `delegation.max_concurrent_children` (10), `cron.preflight`, `/usage`. Plugins add hard caps the core doesn't have.

| Plugin | Tier · version @ sha | req | Signals | What it does | Red flags | Rating |
|---|---|---|---|---|---|---|
| `budget-leash` | community · 0.1.2 @ `7b4126703e84826e8ff8a8926432057f7790686c` | >=0.22.0 | 0 / 11-10 / MIT | Per-session + per-day cost and tool-call caps; fail-closed via middleware | Estimates only; single maintainer | ★★★ |
| `usage-guard` | community · 0.7.0 @ `6dd1bfeb64064fbbac8d9006f24d644d01aa0d11` | >=0.21.6 | 4 / 12-19 / MIT | Stops at the subscription usage wall instead of paying overage (Anthropic/OpenAI Codex windows); covers chat, subagents, cron, Kanban, MoA | `/usage-guard` reports the launch profile's limit under multiplexing [known_issues] | ★★★ |
| `cost-sentinel` | community · 1.0.0 @ `969c7ea8d95617614cad31b912fe59419293f54b` | >=0.22.6 | 0 / 11-05 / **none** | Per-profile + fleet SQLite ledger priced by Hermes' engine; `/cost` budget rules; hard `pre_llm_call` gate; Desktop pane | **No license** in repo: legally unclear to fork/modify | ★★ |
| `cost-forecast` | community · 0.1.0 @ `dce09d9bf4fca14467246cb90ee87b6ef34c792b` (subdir `plugin`) | >=0.23.0 | 4 / 11-09 / MIT | Quotes P50/P90 cost before a task, pauses at soft/hard/daily caps, learns from your history | API-key billing only; cron/webhook runs get no quote [known_issues] | ★★ |
| `cron-budget` | community · 0.1.0 @ `1a355e85ea3e4df63d45197a5e5f7e49d655fb6f` | >=0.22.1 | 0 / 11-11 / MIT | Counts provider requests across profiles and holds cron jobs before they eat chat's allowance; observe mode default | Request counts, not dollars | ★★ |
| `loop-brake` | community · 0.2.1 @ `0026ead61c5c69bb8ae09e5f69d81ba3f99ebed1` | >=0.23.6 | 0 / 12-08 / MIT | Per-turn tool-call budget (400) and stop after 5 identical calls; asks the bot for a short report | New, unproven | ★★ |
| `spendwarden` / `agentpay-guard` / `aegis-spend-guard` | community · 0.1.0 / 0.3.0 / 1.1.2 | >=0.22.2 / >=0.23.0 / >=0.23.0 | 0 stars each | Guards for agents that **move money** (per-call/daily USD caps, payee allowlists, x402) | Heuristic classification; `agentpay-guard` catalog repo `tmdry4530/hermes-guard-plugin` now redirects to `chamdom-ai/hermes-guard-plugin`; in escalate mode `approvals.mode: smart` may approve without a person (use strict) [known_issues] | ★ (only if an agent pays) |
| `token-cost-meter` | community · 1.0.0 @ `18fbc2c15d3ddd1c3784e0f83feec314ac686152` | >=0.21.6 | — | Desktop status-bar tokens, USD estimate and cache savings; no network | Display only | ★★ |
| `session-receipts` | community · 1.2.1 @ `54088cdea3c808dda31406c18690ec27b7b882bc` | >=0.21.5 | 1 / 11-13 / MIT | One offline HTML "receipt" per session/date range/Kanban card: every tool call, failures, per-model spend, `--redact` share copy | Good for client reporting | ★★ |

### Approvals and safety

Built-in first: `approvals.mode: manual` for money/outbound agents, `approvals.tools` (v1.1.0), `approvals.deny`,
`/approvals preapproved`, `approvals.approvers_only`.

| Plugin | Tier · version @ sha | req | Signals | What it does | Red flags | Rating |
|---|---|---|---|---|---|---|
| `airlock` | community · 0.3.0 @ `4d3919745b97cd21d1448c04fc776b40f4552aa3` (subdir `airlock`) | >=0.21.6 | 17 / 10-29 / Apache-2.0 | Taint-based sealing after untrusted reads → approval gate | In-process only | ★★★ |
| `approved-send` | community · 0.1.1 @ `9281f45c99bc338cf23d599a89b2dfce5eda6e24` (subdir `approved_send`) | >=0.21.6 | 1 / 12-02 / MIT | Draft → Telegram card with exact recipient/body → owner taps Send; one-use grants; never retries "unknown" | Telegram-only owner channel | ★★★ |
| `delegation-gate` | community · 1.3.3 @ `bec2154c82c68f6ae10d2d9d01d12edd9f943708` | >=0.18.2 | 1 / 11-22 / MIT | Ask a person before `delegate_task` spawns subagents (shows goals/count); block mode for unattended | Approve mode needs a build after commit 36308f066 (Jul 2026) [known_issues] | ★★ |
| `mandate` (hackathon 6th) | community · 0.1.0 @ `4313f6196b6b8f0ccf35fd3bf499182d7814a7bf` | >=0.23.0 | 12 / 11-11 / MIT | Learns what a cron job does, proposes an argument-level least-privilege rulebook, blocks out-of-mandate calls after you approve | New | ★★★ for nightly jobs |
| `promise-keeper` (8th) | community · 0.2.0 @ `5a18ec00c5d680827f47388aba82540d818880f9` | >=0.23.0 | 17 / 12-01 / MIT | Plain-language rules ("never force push") compiled to deterministic `pre_tool_call` checks; only you can change them | — | ★★ |
| `plan-mode` (3rd) | community · 1.7.0 @ `75fa9e5be8e80438079970d36d63cfa85bf6cf69` | >=0.21.3 | 1,278 / 12-25 / MIT | Read-only exploration + plan; edit tools blocked until you approve | Codex app-server runtime and `/background`, `/btw` side agents are outside the block [description] | ★★ |
| `safe-swap` (7th) | community · 1.0.0 @ `6e66f5fe6651e25951fcd3592a7ac2e75787e7f6` | >=0.23.0 | 5 / 12-10 / MIT | Rewrites `git push --force` → `--force-with-lease`, `rm -r` → quarantine with `/unswap` | — | ★★ |
| `blast-radius` | community · 1.0.0 @ `dcdaa019be6807d61f35adbf7d07c6673dca34aa` | >=0.22.0 | 2 / 11-27 / MIT | Impact score at the approval prompt; recovery capsule for files git can't restore | Only terminal/execute_code/write_file/patch inspected [known_issues] | ★★ |
| `seedguard` (4th) | community · 0.1.2 @ `4809791d06471235fe3243fd1888c66eefb129e1` | >=0.19 | 22 / 11-10 / NOASSERTION | Secrets become placeholders before reaching the model; armed tools still use them | Rewrites requests, tool args, replies and inbound chat; license unclear | ★★ |
| `taint-sentry` | community · 0.1.0 @ `30cf647a80fb3d57eb3383bf6fb4f33326cfe668` | >=0.22 | 0 / 11-09 / MIT | Provenance stamps + `<untrusted>` wrapping; policy on side effects while tainted | Overlaps airlock | ★ |
| `approval-ledger` | community · 1.2.0 @ `4a2ef866a51f1c99ed1d77e423136450340d901b` (subdir `approval-ledger`) | >=0.21.5 | 0 / 12-23 / MIT | `/approval-log`: how often each rule asked, approve/deny/unanswered, time to answer | Metadata log only | ★★ (tune approval fatigue) |
| `ntfy-approval` | community · 1.0.1 @ `95d3a4b838073d6908c578ca1a9f04154349a2cf` | >=0.21.5 | 2 / 09-28 / MIT | Approve/deny from an ntfy push | **Anyone who can read the topic can approve** (codes in the notification) [description]; prefer the official mobile connector | ★ |
| `hermes-security` | official · 0.1.8 @ `7828002508f90f974b9381c6c0dcc5a72e044526` | >=0.21.5 | (official repo 1,003 stars) | Repo security review with parallel subagents; SARIF export; Desktop Security page | Cost of many subagents | ★★ |
| `openshell` / `bubblewrap` | verified 0.1.2 / official 1.5.6 | >=0.23.6 / >=0.22.6 | — | OS sandbox per profile (OpenShell: Win/macOS/Linux, beta) / Linux bwrap terminal backend | See top 10 | ★★★ / ★★★ (Linux VPS) |

### Composio and app triggers

Built-in first: hosted connectors (`hermes connectors`, per-agent disable since v1.1.0), webhooks with
`--cron-job --batch-window`, MCP. **There is no official Composio plugin in the catalog** (only 3 entries match
Composio/Zapier/n8n-style terms).

| Plugin | Tier · version @ sha | req | Signals | What it does | Red flags | Rating |
|---|---|---|---|---|---|---|
| `zapier` | community · 1.0.0 @ `d42ab6bdab59320619ca3c830a74365c35017f28` (subdir `plugins/hermes`) | >=0.21.6 | 477 / 12-18 / MIT (repo `zapier/mcp`, maintained by Zapier) | Zapier MCP: 10,000+ apps, triggers and actions that keep running after Hermes closes | Hosted; Zapier sees the calls. Vendor-made but **not** tiered verified | ★★ |
| `composio-connections` | community · 0.1.7 @ `4d707f7cfef14db6996bb25ee934193f921a5df5` | >=0.22.5 | 0 / 10-27 / MIT | Desktop/dashboard page to list, connect (OAuth) and disconnect Composio accounts via the Composio CLI | **UI only**: no agent tools or triggers; 0 stars. Use Composio's own MCP for tools | ★ |
| `ariadne-thread` | community · 0.2.2 @ `a4ca623e7fe45d5b09e1c313b4f90077b00434de` | >=0.22.0 | 0 / 11-11 / MIT | n8n-style Desktop view of every cron job, webhook route and skill as a flow with health bar and in-place edits | Reads cron/webhook/skill files; edits them | ★★ |

### Memory UX

| Plugin | Tier · version @ sha | req | Signals | What it does | Red flags | Rating |
|---|---|---|---|---|---|---|
| `hermes-memory-wiki` | official · (no version) @ `29d4315d151fed9cd4c8c4e196f3dc5007ad4167` (subdir `memory-wiki`) | >=0.21 | official | Memory Wiki tab + opt-in Desktop page: subject pages and daily logs from session history; read-only MEMORY.md/USER.md audit | Dashboard tab half targets the deprecated dashboard | ★★★ |
| `memory-manager` | community · 0.1.0 @ `3ae704f72ef399fd32a65489f640bda76d2850d4` | >=0.21 | 0 / 12-15 / MIT | Desktop editor for MEMORY.md/USER.md entries (char gauge, history, conflict detection) and agent-learned skills | Writes memory and skills | ★★ |
| `memory-review` | community · 1.2.1 @ `a10fb2b55ed38e6cdb0cf2faff1056443db57c5f` (subdir `public/memory-review`) | none | 73 / 12-25 / MIT | Checkbox UI for staged memory writes (pairs with `memory.write_approval: true`) | — | ★★ |
| `hermes-memory-ui` | community · 0.8.1 @ `af40500f152bae0aaa958590be6f14be2af018ee` | none | 85 / 12-13 / MIT | Viewer for built-in, Mem0, Honcho, Hindsight, ByteRover and other providers | Reads provider settings and keys server-side (never returned to UI) | ★★ |
| `honcho` / `mem0` / `hindsight` / `supermemory` | community (vendor-maintained) · 1.3.3 / 1.3.0 / 2.0.0 / 2.0.0 | none / none / >=0.21.4 / >=0.22.0 | 8.6k AGPL-3.0 / 71k Apache-2.0 / 76k MIT (catalog repo `vectorize-io/hindsight`, now redirects to `hindsightai/hindsight`) / 12 MIT | External memory providers (one active at a time) | Conversation turns leave the machine in cloud modes; **Honcho is AGPL**; mem0 PostHog telemetry on unless `MEM0_TELEMETRY=false` [description] | ★★ (pick one, for shared cross-agent memory) |

### Verification and checkers

| Plugin | Tier · version @ sha | req | Signals | What it does | Red flags | Rating |
|---|---|---|---|---|---|---|
| `hermes-verifier` | community · 0.4.1 @ `514ff4a7a937e391fca763ba3c9732103f351531` | >=0.21.5 | 3 / 10-12 / MIT | Advisor model reviews each turn; blockers steered back | Extra model cost | ★★★ |
| `foreman` (hackathon 1st) | community · 0.1.0 @ `ce9b01a2904edb2aadefcb4ae7111d5dc97622c8` (subdir `plugin`) | >=0.22.6 | 31 / 12-25 / MIT | Deterministic gate blocks commit/push/PR when tests are skipped/deleted, checks weakened, hooks bypassed or secrets added; second-model review; approve from Telegram | Code workflows only | ★★★ (builder/qa agents) |
| `delegation-receipts` | community · 0.3.0 @ `60cf2445a45d66df8592e21adae276ac64b035d8` | none | 0 / 11-09 / MIT | Children must end with a receipt; plugin hashes claimed files and matches claims to the child's own write history | Closed set of check forms | ★★ |
| `delivery-gate` | community · 0.1.1 @ `9665a67ba77bd41290faec61b0899bf3e8a353b7` | >=0.23.0 | 0 / 11-11 / MIT | Runs a task spec's deterministic checks; releases the deliverable only when all pass; hash-chained evidence | Runs spec shell commands (through Hermes' approval) | ★★ |
| `completion-proof` | community · 0.1.5 @ `4876d2b887ab113f6ad9d7c5c410c216beffc611` (subdir `completion-proof`) | >=0.22.7 | 0 / 11-07 / MIT | Revision-bound receipts; changed sources make passes stale | Checks run unsandboxed; tested only under WSL2 [known_issues] | ★ |
| `understudy` | community · 1.0.0 @ `e0920f9e3641f0e24afe6ee01b21322c070920fd` | >=0.22.6 | 2 / 11-06 / MIT | Replays your history on cheaper models with a blind judge; projected monthly cost | Spends tokens to audition | ★★ (model-cost decisions) |
| `ariadne` (hackathon 5th) | community · 0.2.0 @ `303599e6d31182b4570b25ce4aadb41ff555a57e` | >=0.23.0 | 9 / 12-25 / MIT | Record a session, replay it with no model/network on a new Hermes version to see what changed | Hooks every event | ★★★ (update safety) |

### Health monitoring and observability

| Plugin | Tier · version @ sha | req | Signals | What it does | Red flags | Rating |
|---|---|---|---|---|---|---|
| `langfuse` | official · 2.1.1 @ `a42a3b2208a9ea3ab20e9a48b9878ed18a51f9d2` | >=0.21.7 | official | Traces + cost per turn/call/tool/subagent | — | ★★★ |
| `hermes_otel` | community · 2.1.1 @ `1f01766ab64fe559c341cdc466d60d78661f8258` (subdir `hermes_otel`) | >=0.21 | 96 / 12-26 / Apache-2.0 | OTLP traces/metrics/logs incl. Kanban | Full content capture by default | ★★★ |
| `hermes-watchdog` | community · 0.10.1 @ `c2d6774e1a46ad5789ba84b6e38f5b388e08025d` | >=0.22 | 2 / 11-21 / MIT | Self-repairing cron failures | Acts on its own | ★★★ |
| `session-lens` | community · 0.55.1 @ `f9c6d779ba2ca70b444aa1d6b4e934d34a33fbd2` | >=0.23.3 | 4 / 11-20 / MIT | Read-only Desktop observability: per-turn cost and why, traces, recurring tool failures, quotas, prompt-cache health, cron history, gateway restarts | Reads every profile's `state.db` | ★★★ |
| `hermes-telemetry` | community · 0.10.0 @ `ce308e32a4a35257b686c613bfff998ca43edee5` | none | 54 / 11-23 / MIT | Local SQLite tokens/cost/latency per session and cron job; `/stats`, `/budget` | Fetches OpenRouter prices daily; default enforce mode | ★★ |
| `nvidia-compass` | verified · 0.1.0 @ `953ed34d464a751bd3cc0712b2a77d111e1d7b10` (subdir `integrations/hermes`) | >=0.22.0 | NVIDIA | Finds recurring problems (failing tools, wasted tokens, frustration) from NeMo Relay traces | Needs NeMo Relay; sends analysed sessions to your model endpoint | ★★ |
| `gateway-guardian` | community · 1.0.0 @ `f9959e4b1006ced16d1c6d6647dabe7c99f5aeb1` | none | — | Telegram/gateway reliability: 409 polling conflicts, duplicate pollers, stale locks → OK/DEGRADED/BLOCKED | Read-only; checklist recovery only | ★★ |
| `nurse` | community · 0.1.0 @ `a830f7c8a71490c69368cf2071b85b4476e561b0` | >=0.22.0 | — | pm2 + systemd triage and guarded repair on a Hermes host | Changes supervisor state | ★ |
| `hermes-worker-monitor` | community · 0.2.0 @ `6edb2d6e55133f57a3a7768ca4897c84e8adc00b` | >=0.21 | 0 / **archived** | Kanban worker health in the Desktop footer | **Repo archived** on GitHub: don't adopt; use `hermes-monitor` (its parent) or `hermes-team-radar` | — |

### Dashboard and Desktop UI panels

The legacy web dashboard is deprecated (ref 21 §10). Prefer plugins that ship a **Desktop** page.

| Plugin | Tier · version @ sha | req | Signals | What it does | Red flags | Rating |
|---|---|---|---|---|---|---|
| `hermes-alert-panel` | community · 0.7.0 @ `8fa4b762ccd7119c95364bbe7afdda070a86dced` | >=1.0.6 | 0 / 12-20 / MIT | Status-bar badge for Kanban cards blocked on you and open cron failures; `?` when a source is unreadable (never a false zero) | New | ★★★ |
| `mission-control` | community · 1.0.0 @ `3f0b984d653732c7b607db1be99f24cd090b4e79` | >=0.21.6 | 4 / 11-10 / MIT | Live tool waterfall, subagent cards, token/cost meters, budget and loop alerts | — | ★★ |
| `ultimate-dashboard` | community · 0.5.0 @ `f83dd7a142ccf95f1d0dd6e3188908c9161eb2db` (subdir `plugin`) | >=0.23.0 | 4 / 12-22 / MIT | 16-card Desktop/Webapp page: approvals you can answer, sessions, jobs timeline, spend, health, memory, workers | Answers approvals from the page: protect the Webapp | ★★ |
| `hermes-team-radar` | community · 0.4.0 @ `b08ecd5d27b609c6ec402489933259711d1c654e` | >=0.23.0 | 1 / 12-16 / MIT | Multi-agent radar: active workers, real vs fallback models, STALLED / HIGH BURN / loop warnings, CSV usage | — | ★★ |
| `kanban-viewer` / `board-insights` / `kanban-live-gantt` | community · 0.1.0 / 1.0.0 / 0.1.4 | >=1.0.0 / >=0.22.0 / >=0.21 | 0–1 stars | Read-only Kanban views: graph + workload / analytics / live Gantt | — | ★★ |
| `agent-org-chart` | community · 1.0.1 @ `5247635796d885431d3570c011521e69031f8b0c` | >=1.0 | 0 / 12-19 / MIT | Live org chart of agents with "busy" lights | Cosmetic | ★ |
| `hermes-context-bar` | community · 1.0.0 @ `d4d04155c7016e912626b7fe72e50ee191b56993` | >=0.21.0 | — | Context runway, tok/s, `/context`-style breakdown, multi-bot spend in the status bar; SDK-only | — | ★★ |

### Mobile

| Plugin | Tier · version @ sha | req | Signals | What it does | Red flags | Rating |
|---|---|---|---|---|---|---|
| `hermes-mobile-app-connector` | official · 2.0.4 @ `104633dfa7e0f3a8e9fe20462ddc7dd3f16c0060` | >=0.23.6 | official | See top 10 | — | ★★★ |
| `hermes-shortcuts` | community · 0.2.0 @ `750ee0c155baaf672f39708d1d581b41fbe19b8a` | >=0.23.1 | 25 / 12-17 / MIT | iOS Shortcuts / Android HTTP Shortcuts → token endpoint; Siri asks; replies to Telegram | No approval buttons on this surface; needs an HTTPS tunnel [known_issues] | ★★ |
| `pushover-hermes-plugin` | community · 1.2.0 @ `967fe2d476b384d51773529a7b34ab52e3fdebf1` | >=0.21 | 4 / 11-01 / MIT | Pushover outbound platform + lifecycle notifications (approvals, questions, Kanban blockers) | Sends reply excerpts to Pushover | ★★ |
| `hermes-android` | community · (no version) @ `ce7a1d4911df527a7ad11b86e17911de6860ae81` (subdir `hermes-android-plugin`) | >=0.23.0 | — | 57 `android_*` tools via a companion app and your own relay (E2E chat) | Huge capability surface (SMS, calls, camera, mic) | ★ |
| `hermes-mobile-voice` | community · 0.1.0 @ `2ae9c474f697c7ba27b7f6dea3f1b77ebb0d0e15` | >=1.0.0 | — | Transcribes Hermes Mobile voice notes that arrived as files (app 1.0.0–1.0.6) | Stopgap for issue #171166 | ★ |

Teknium's own pattern for phone control is a spare Android on the Hermes machine over USB ADB (X, 2026-12-18; see
ref 23), not a plugin.

### Voice

| Plugin | Tier · version @ sha | req | Signals | What it does | Red flags | Rating |
|---|---|---|---|---|---|---|
| (built-in) Voice Chat | core | v1.1.0 | — | GPT-Live, Grok Voice, Gemini Live, ElevenLabs Realtime; steer/cancel/approve by voice | Paid voice routes | use first |
| `fish-audio` | verified · 1.18.2 @ `9ed2b1023edc1d5474c39b8c11d3b98cc9996e4f` | >=0.21.5 | Fish Audio | TTS/STT provider, voice cloning/design, Desktop Voices page | Normaliser alters some markup [known_issues] | ★★ |
| `hermes-call-me` | community · 0.2.0 @ `78d7b14f69eeb81879a604fc4478ea03c19ddca5` | >=0.21.6 | 0 / 11-09 / MIT | Agent phones you before a risky action; PIN + one-time code; no answer is never approval | Third-party telephony (CALL-E) | ★★ |
| `call-me` | community · 0.2.0 @ `ad39680516e79988735eb71f7d56c0c277045697` | >=0.21.5 | — | A phone line for the agent via the /call-me app | Third-party service | ★ |
| `housemate` (hackathon 2nd) | community · 0.1.0 @ `09c1a1d0a88bfa8762cee6b3ccf94271b0f172c5` | >=0.23.0 | — | Old phones/laptops become room speakers with a wake word | Home use | ★ |

### Kanban and teams

| Plugin | Tier · version @ sha | req | Signals | What it does | Red flags | Rating |
|---|---|---|---|---|---|---|
| `advanced-delegation` | official · 1.3.0 @ `efc918ec5612d89ed4ef1788556b5a130f1c10ae` | >=0.22.5 | official | `profile_routes` / `model_map` delegation backends | See top 10 | ★★★ |
| `hermes-teammates` | community · 1.8.0 @ `28a7eb0d47afc09e75d535878e617775684f25da` | >=0.21.4 | 217 / 12-25 / MIT | Fixed specialist team with enforced toolsets + Kanban lane | Overlaps built-in routes | ★★★ |
| `advanced-kanban` | community · 1.2.0 @ `bbdc152266506972f3875944af5b7de14d80d04e` (subdir `advanced-kanban`) | >=0.23.5 | 2 / 12-24 / MIT | `kanban_wait_then`: park a card until CI/review/merge/time, then return it to Ready | — | ★★ |
| `hermes-kanban-capacity` | community · 0.13.1 @ `5b7a246edb89f658b4c4d2571fa5255a6eeaf8b7` | >=0.23.5 | 2 / 12-24 / MIT | Worker caps, pool usage, token report; edits `kanban.*` limits via Hermes' config writer | Writes core config | ★★ |
| `kanban-board-context` | community · 0.3.0 @ `cb5e8930ea88c3643708cf4694343bd06e61a6f4` | >=0.23.1 | — | Injects active board/project/routing hint into non-worker prompts | Imports an undocumented core module [known_issues] | ★ |
| `hermes-teamops` | community · (no version) @ `c7ab7104306e63149a3b13015e0d5dc80035e592` (subdir `teamops`) | >=0.21.4 | 1 / 11-18 / **none** | Deploy a whole team from a blueprint, verify, rollback, cron-gap and dead-model checks | **No license**; large surface | ★ (reference for `team/install.sh`) |
| `hermes-issue-orchestrator` | community · 0.1.0 @ `9996a56a4dbdcf2bcd56f31f6940425b205af8da` | >=0.22.0 | — | GitHub issues as the task queue | **Posts public comments and can close/reassign issues without a Hermes approval prompt** [description] | ★ |

### Browser and computer use

Built-in first: `browser_exec` (local Chromium, per-chat Browser pages in Desktop since v1.1.0), computer use with
grouped steps (v1.1.0), `hermes machines` for other computers.

| Plugin | Tier · version @ sha | req | Signals | What it does | Red flags | Rating |
|---|---|---|---|---|---|---|
| `cua-spaces` | verified · 0.4.0 @ `82bb8d31517d2d1b8f1ef7f64701558dcac8aea9` | >=0.21.6 | 112 / 10-30 / MIT (trycua) | Terminal backend + computer use + browser inside an isolated Cua Space you can watch live | Everything the agent does goes to the Space (cloud) | ★★★ (sandboxed computer use) |
| `camofox` | official · 1.2.3 @ `29d4315d151fed9cd4c8c4e196f3dc5007ad4167` (subdir `camofox`) | none | official | Self-hosted anti-detection Firefox browser backend | Anti-detection use may breach site terms | ★★ |
| `browser-on-demand` | community · 0.1.1 @ `5faa7ec21fa7ae783ee4f9e632cf3c08ceb72638` | >=0.23.3 | 0 / 12-05 / MIT | Local Chromium by default; sessions named `cloud-*` go to Browser Use with a live-view link | Paid cloud sessions | ★★ |
| `hermes-vnc` | community · 0.2.5 @ `2f1f8b906746dba670c526b06c87aa2859730d34` | >=0.23.0 | 6 / 11-11 / MIT | Computer-use backend over VNC (screenshot lane) | Pixels only, no accessibility tree | ★★ |
| `permission-canvas` | community · 0.5.13 @ `3a3086066051f5cc7a6ee52c20d62395b814da3f` | >=0.23.0 | 0 / 11-08 / MIT | Per-control Allow / Read only / Ask / Hide for computer use, enforced before every input | New | ★★ |
| `aside-browser` | community · 0.3.0 @ `ffd4e0e0de4b3a8624f3d83f98c378b88d6f9581` | >=0.21.0 | 0 / 10-12 / MIT | Uses the signed-in Aside browser as Hermes' browser via the Aside CLI | **Runs model-written JavaScript in your signed-in browser without a Hermes approval prompt** (Aside's own permission covers `aside_exec` only) [description] | ★ (only with Aside's ask mode) |
| `simular-sai` / `anchorbrowser-mcp` | community (vendor) · 0.1.2 / 0.1.0 | >=0.21.6 | — | Hand screen tasks to hosted computer-use agents (Simular) / Anchor's hosted browser MCP (56 tools) | Hosted, API keys | ★ |

### Persistent / proactive agents

Built-in first: `cron.proactive` suggestions (v1.1.0), `/loop`, `/goal`, Kanban, `hermes pause`.

| Plugin | Tier · version @ sha | req | Signals | What it does | Red flags | Rating |
|---|---|---|---|---|---|---|
| `hermes-proactive-radar` | community · 0.3.2 @ `4485ffc3204b88febd30d4d16243a5434f0701a8` | >=0.22.0 | 39 / 12-21 / MIT | Follows mail, calendar, GitHub, jobs and chats as long-lived tasks; writes first only when something is yours to decide; sending email always asks; paying/booking/deploying/merging never run alone | Runs `hermes chat --oneshot` children (2 at a time, 100/day default) [description] | ★★★ (Jarvis pattern) |
| `proactive-continuity` | community · 0.1.1 @ `f268527bd990c14d102425512b76f7e280c56dc2` | >=0.23.1 | 6 / 11-18 / MIT | Continues multi-step work, lists open Kanban cards per session, catch-ups after idle, asks before send/post/pay/deploy | Self-injects "continue" messages (max 6/session/hour) | ★★ |
| `proactive-hermes` | community · 1.0.0 @ `8b9cf5514ab7bfa85be6e8db0b13ab753c00af27` | >=0.23.5 | — | Executive-assistant desk: drafts, meeting prep, promises tracker, one numbered digest | Broad account access; Outlook has no push [known_issues] | ★★ |
| `hermes-autonomous` | community · 0.7.2 @ `04437ac14ee200839cd3fa55ccf615f30a810c1f` | >=0.22.2 | — | Event-driven personal follow-ups with cooldown and quiet hours | Personal tone, not business | ★ |
| `super-agent` | community · 0.2.6 @ `8745abce903a75a75a40ea6a15522eeeb80d378f` (subdir `super-agent`) | >=0.22.0 | — | Secretary-style turn governance: keeps chat responsive, gates and briefs subagents, stops repeating subagents | Wraps tool execution middleware | ★ |

## What the catalog does *not* have (gaps worth building)

- **No official or verified spend guard.** All hard-cap guards are 0–4-star community repos. Given Justin's "build the
  missing piece" rule, a small in-house guard on the public `llm_execution` middleware + `pre_tool_call` hook, with a
  fleet ledger, is a reasonable project; `budget-leash` and `cost-sentinel` are the reference designs.
- **No Composio trigger plugin.** Composio is reachable via its MCP server or a webhook route; the only catalog entry is
  a connections UI.
- **No official "approval inbox" across agents.** Approvals surface per chat, in Desktop, and on Mobile via the official
  connector; `ultimate-dashboard` and `hermes-alert-panel` are the closest community aggregators.

## Removed from the catalog

`plugin-catalog/removed.yaml` at v1.1.1 lists `or-picker` (folded into `openrouter-picker`, 2026-09-28) and
`flowcanvas` (renamed `arachne-flow`, 2026-11-19). Those are its only two entries.

## Re-running this shortlist

```bash
git -C ~/.hermes/hermes-agent fetch --tags origin        # read-only
git -C ~/.hermes/hermes-agent archive <tag> plugin-catalog | tar -x -C /tmp/hc
ls /tmp/hc/plugin-catalog/*.yaml | wc -l
grep -l '^tier: official' /tmp/hc/plugin-catalog/*.yaml | wc -l
grep -l '^tier: verified' /tmp/hc/plugin-catalog/*.yaml | wc -l
```
Re-check each shortlisted entry's `sha`, `version` and `requires_hermes` against its YAML, and the repo's archive flag
and license with `gh api repos/<owner>/<repo>`.
