# 20 — What's new in Hermes Agent 1.0 (v0.21.7 → v1.0.0 "Olympus")

*Covers every release from v0.21.7 (2026-10-12) to v1.0.0 (2026-12-08): v0.22.0 "Threshold", v0.22.1–7, v0.23.0
"Hearth", v0.23.1–6 and v1.0.0. For July → October see [`14-whats-new-since-july.md`](14-whats-new-since-july.md).*

## Read this first: the 1.0 picture in ten lines

1. **Out of beta.** v1.0.0 "Olympus" shipped 2026-12-08: free, open source, MIT. Hermes Cloud is the paid hosted option.
2. **Profiles are now "agents."** The docs, Desktop and Webapp say agent; the CLI still says `hermes profile` / `hermes -p`. There is no `hermes agent` command.
3. **New Desktop and Webapp:** a rail (Chats, Agents, Connections, Capabilities, Library, Routines, Settings), a sidebar grouped by machine, agent and project, and a hub per agent. Classic is one switch away.
4. **Stays on:** starts at login, channels connect live, updates restart only when idle, subagents can be continued after a crash (`delegation.auto_resume`).
5. **One question to start:** `hermes setup` → Free (`nous/welcome`), Nous Portal, own key, Full, or Blank Slate.
6. **Hermes Cloud:** machines appear after Nous sign-in; Backup & Transfer moves your whole Hermes home, with Undo; `hermes cloud transfer` does it over SSH.
7. **Team plumbing:** group chats run on the gateway across machines; Routines (cron) deliver to an Inbox; `/loop` replaced `/heartbeat`; `/goal` gates gained `--freeze`.
8. **Safety:** unattended turns can't merge, release or push to `main`; `/yolo` needs an admin in a private chat; remote agents touch your computer only if you allow it.
9. **MCP and plugins:** `/mcp` is one screen for every server; the catalog has 2,900+ entries with official/verified/community tiers; Hermes Market in Desktop.
10. **Cheaper:** `prompt_caching.cache_ttl: auto`, about 2,600 fewer prompt tokens per request, and a shared cache for sibling subagents.

## How to read the details below

- `[src: path]` is a file in the [NousResearch/hermes-agent](https://github.com/NousResearch/hermes-agent) repo at tag `v1.0.0`.
- `[RN1.0 Lnn]` is a line of the [v1.0.0 release notes](https://github.com/NousResearch/hermes-agent/releases/tag/v1.0.0). `[RN0.22.0]`, `[RN0.23.x]` are those releases' notes. `[old: path]` is the same file at `v0.21.7`.
- **INFERRED** marks anything not stated verbatim in a cited file. Where release notes and code disagree, **the code wins**; see "Release-note vs. source conflicts" at the end.
- Nothing here was observed by running the Desktop app; UI labels come from the release notes and docs.

## 1. Profiles vs "Agents"

### 1a. Terminology in the v1.0 docs

- The docs page `profiles.md` is now titled "Agents: Running Multiple Agents" (v0.21.7 title: "Profiles: Running Multiple Agents"). The URL/file stays `user-guide/profiles.md`; the anchor `#profiles-running-multiple-agents` is kept. [src: website/docs/user-guide/profiles.md L5; old: website/docs/user-guide/profiles.md L5]
- Definition now: "An agent is a separate Hermes home directory." It says: "Agents were called profiles before, which is why the CLI manages them with `hermes profile`." [src: website/docs/user-guide/profiles.md, sections "What are agents?" and "Agents, running agents, and bots"]
- The glossary in that page now defines five terms:
  - **Agent** = persistent home for config and data.
  - **Running agent** = the Hermes process using it ("Hermes Agent" also names the product).
  - **Roster agent** = an agent shown as a named entry in the Desktop/Webapp Agents roster, with avatar and persistent agent chat.
  - **Messaging bot** = an account on Telegram/Discord/Slack, connected through the gateway.
  - **Subagent** = child spawned by `delegate_task`, "a separate conversation is different from a separate agent".
  [src: website/docs/user-guide/profiles.md, "Agents, running agents, and bots"]
- v0.21.7 glossary was "Profile / Agent / Bot Mode bot". The "Bot Mode bot" term is gone from that page. [old: website/docs/user-guide/profiles.md, "Profiles, agents, and bots"]
- `bot-mode.md` is now titled "Agents" (heading `# Agents {#bot-mode}`; v0.21.7: "Bot Mode"). Opening line: "The **Agents** view turns your Hermes agents into a roster of named teammates." It says "An agent **is** an isolated Hermes home... The Agents view is a UI over that primitive" and "`hermes -p <bot> chat` opens the same agent, and agent routines appear in `hermes cron list`." [src: website/docs/user-guide/bot-mode.md L1-L22; old: website/docs/user-guide/bot-mode.md L1-L4]
- Section renames in that page: "Bots pane" -> "Finding your agents: Agents sidebar and Classic Bots pane"; "Creating a Bot" -> "Creating an agent"; "Bot-to-bot messaging" -> "Agent-to-agent messaging"; "Bots across machines" -> "Agents across machines"; "Warm Bot Backends" -> "Local agents and the gateway (how many agents run at once)". [src: website/docs/user-guide/bot-mode.md headings vs old: website/docs/user-guide/bot-mode.md headings]
- The word "Bot" is **not** fully gone. Still used: "Bot Chat" (the one permanent chat per agent), "Classic Bots tab", "Bot Screen" (`user-guide/features/bot-screen.md`), the config key `bot_mode.envelope_ttl_seconds`, and the release-note section "Bot Mode & Group Chats". [src: website/docs/user-guide/bot-mode.md "The canonical Bot Chat is a forever-chat" and L272; RN1.0 L134-L137]
- `reference/profile-commands.md` is now headed "Agent Commands Reference" (anchor `#profile-commands-reference` kept). Top-level `hermes profile` is described as "Top-level command for managing agents." [src: website/docs/reference/profile-commands.md L7-L12; old: same file L5 "Profile Commands Reference"]
- Kanban page title: "Kanban — Multi-Agent Collaboration" (was "Multi-Agent Profile Collaboration"). [src: website/docs/user-guide/features/kanban.md L7]

### 1b. Desktop / Webapp UI ("Agents" rail, hub, orbs)

- The redesigned Desktop and Webapp is the default. One left navigation rail: Chats, Agents, Connections, Capabilities, Library, Routines, Settings; sidebar grouped by machine, agent and project; a hub per agent with Overview, History, Settings; "Simple or Engineer layout"; classic layout is one switch away at Settings -> Appearance. [RN1.0 L20, L122]
  - Source-docs caveat: `desktop.md` lists a shorter rail (Chats, Agent settings, Capabilities, Library, Routines, plus a gear for settings). The release note's seven-item list is the fuller one. [src: website/docs/user-guide/desktop.md L50-L58]
- "256 agent orbs synced across Desktop, Bot Mode and the gateway." This is in the release notes only; I found no docs page describing orbs (docs describe "Blob faces", geometric faces, uploaded image, AI portrait, pixel pet). [RN1.0 L123; src: website/docs/user-guide/bot-mode.md "Avatars"]
- Agents are grouped by machine; clicking an agent's name or avatar opens its permanent Bot Chat; `/new` inside it is rerouted to `/compact`. [src: website/docs/user-guide/desktop.md L66-L70; website/docs/user-guide/bot-mode.md "The canonical Bot Chat is a forever-chat"]
- Agent Overview (right-side pane) lists the agent's routines with enable/disable toggles; release notes add "an agent's Overview shows its computer screen" and "+ New routine". [src: website/docs/user-guide/bot-mode.md L117; RN1.0 L159]
- Agent "sections" (user folders) and hiding agents exist. [src: website/docs/user-guide/bot-mode.md "Organize agents into sections"]
- Agents "run recurring routines, deliberate together in group chats, and message each other directly." [src: website/docs/user-guide/bot-mode.md L9]

### 1c. CLI: unchanged

- CLI is still `hermes profile ...` and `hermes -p <name>` / `--profile`. cli-commands: "`--profile <name>`, `-p <name>` Select which Hermes agent to use"; "`hermes profile` Manage agents — multiple isolated Hermes instances." [src: website/docs/reference/cli-commands.md L28, L113]
- No `hermes agent` command exists. Dispatch table in `hermes_cli/main.py` lists `"profile"` and no `"agent"`; the string "hermes agent " does not appear in the docs as a command. [src: hermes_cli/main.py L2214, L2514; grep of website/docs]
- Subcommands: `list, use, create, describe, delete, show, alias, rename, export, import, migrate-identity, purge-identity, install, update`. [src: website/docs/reference/profile-commands.md; website/docs/user-guide/profiles.md "Managing agents"]
- Each agent still becomes its own command alias (`coder chat`, `coder gateway start`), which is `hermes -p coder` underneath. [src: website/docs/user-guide/profiles.md "Command aliases"]
- Docs filenames not renamed: `user-guide/profiles.md`, `user-guide/bot-mode.md`, `reference/profile-commands.md`, `user-guide/multi-profile-gateways.md`. [src: website/sidebars.ts L33, L64, L869]
- `hermes profile create` now goes through the running gateway when one exists (CLI, dashboard and Desktop create through the same process). [src: website/docs/user-guide/profiles.md "Blank agent"; RN1.0 L111]
- Default agent can get a display name via `hermes profile rename default <Name>` (presentation only; ID stays `default`). [src: website/docs/user-guide/profiles.md "Naming the default agent"]
- Sharing an agent: `hermes profile export/import`, and "Publish a distribution" with `hermes profile install github.com/you/research-bot --alias` / `hermes profile update`. [src: website/docs/user-guide/profiles.md "Sharing an agent"]

### 1d. What is isolated per agent

- Per agent: `config.yaml`, `.env`, `SOUL.md`, memories, sessions, skills, cron jobs, state database. [src: website/docs/user-guide/profiles.md "What are agents?"]
- `HERMES_HOME` is "the agent boundary": Hermes config, `.env`, memory, sessions, skills, logs, cron jobs, gateway state. [src: website/docs/user-guide/profiles.md "How it works"]
- Per-agent bot tokens with token locks (Telegram, Discord, Slack, WhatsApp, Signal). [src: website/docs/user-guide/profiles.md "Safety: token locks"]
- **Not isolated:**
  - Agents are not sandboxes: on the local backend the agent has your user's filesystem access. [src: website/docs/user-guide/profiles.md "Agents vs workspaces vs sandboxing"]
  - On host installs tool subprocesses keep your real OS `HOME`, so `git`, `ssh`, `gh`, Claude Code, Codex credentials are shared unless `terminal.home_mode: profile`. [src: website/docs/user-guide/profiles.md "How it works"]
  - Single-use OAuth logins (Anthropic, OpenAI Codex, xAI) are shared from the root `auth.json`, not copied. [src: website/docs/user-guide/profiles.md "OAuth logins are shared, not copied"]
- Cloning rules: `--clone` copies config, `.env`, SOUL, skills, MEMORY.md/USER.md, plugins; not sessions/cron. `--clone-all` copies everything except history and cron jobs. Messaging channels (bot tokens, allowlists) are **never** cloned unless `--clone-channels`. [src: website/docs/user-guide/profiles.md "Clone config only", "Clone everything", "Messaging channels are never cloned"]
- Never point two running agents at one home (memory cross-contamination). Shared memory should use an external memory provider. [src: website/docs/user-guide/profiles.md caution block]
- Gateway: since v0.22.0, one multiplexing gateway per machine serves all agents, each keeping its own credentials, allowlists, cron jobs and sessions; `hermes update` folds per-agent gateways in. [RN0.22.0 "One backend and one gateway for every profile"; src: website/docs/user-guide/multi-profile-gateways.md L101-L105, website/docs/reference/cli-commands.md L332]
  - Docs conflict: `profiles.md` "Running gateways" still says "Each agent runs its own gateway as a separate process". Multiplexing on by default is documented in `multi-profile-gateways.md`. Treat `profiles.md` there as stale. [src: website/docs/user-guide/profiles.md "Running gateways"]
- Kanban workers: each is "a full OS process with its own identity". [src: website/docs/user-guide/features/kanban.md L11]

---

## 2. Install and setup

### 2a. `hermes setup`: one question, free model

- Fresh-install `hermes setup` "asks one question, **How do you want to power Hermes?**", options: Free (start now), Sign in to Nous Portal, Use my own API key or subscription, Full Setup, Blank Slate. [src: website/docs/getting-started/quickstart.md L103-L110; old: same file lists three modes "Quick Setup (Nous Portal) / Full / Blank Slate"]
- Free option: no account, no key; "runs on the free `nous/welcome` model, once per OS user, when you answer setup yourself in a terminal (never in a container, CI or a scripted run). Shown only when it is available." [src: website/docs/getting-started/quickstart.md L105]
- The one-question flow shipped in v0.23.3 ("one-question first-run CLI setup with the free tier included"). [RN0.23.3]
- The `nous/welcome` free trial model first appeared in v0.22.0's desktop onboarding chat (once per OS user). [RN0.22.0 "A first launch that sets itself up"]
- First three choices skip terminal backend, messaging and service screens; add later with `hermes setup terminal`, `hermes setup gateway`, `hermes tools`. [src: website/docs/getting-started/quickstart.md L113]
- Release notes: "setup never installs a background service you did not ask for." [RN1.0 L34] Nuance: the setup service prompt is a `[Y/n]` question defaulting to Yes ("Run Hermes in the background at login?") asked in `hermes setup`, quick setup and `hermes gateway setup`. [src: website/docs/developer-guide/gateway-internals.md L379-L383; hermes_cli/gateway_setup_service.py L16]
- `hermes setup --portal` still exists (logs in to Nous, sets provider, turns on Tool Gateway). [src: website/docs/getting-started/quickstart.md L90-L96]
- Install commands unchanged: Desktop installer, `curl -fsSL https://hermes-agent.nousresearch.com/install.sh | bash`, Windows `iex (irm https://hermes-agent.nousresearch.com/install.ps1)`. [src: website/docs/getting-started/quickstart.md "1. Install Hermes Agent"]
- `agent-importers` plugin: fresh `hermes setup` offers to import from OpenClaw, Claude Code, Codex CLI, Cursor when found. [src: website/docs/getting-started/quickstart.md L101; RN0.23.0 "agent importers moved into plugins"]

### 2b. Starts at login

- New installs run Hermes in the background at login; opt out in setup or Settings -> System -> Startup; "CI, Docker, Nix and non-interactive installs are unchanged"; existing installs unchanged. [RN1.0 L24, L58, L151]
- Docs: Hermes-Setup and Desktop onboarding show a switch, on by default: "Run Hermes in the background at login"; the choice is stored in `gateway.service_install_choice` (`null | install | decline`). Manual path: `hermes gateway install`. [src: website/docs/developer-guide/gateway-internals.md L379-L395; scripts/install.sh L94; scripts/install.ps1 L9]
- Windows: login auto-start uses a Scheduled Task with Startup-folder fallback; `HERMES_GATEWAY_INSTALL_START_ON_LOGIN` env var. [src: website/docs/user-guide/windows-native.md L220-L250]
- Adding a channel needs no restart: adding a bot token or turning on a channel connects it within seconds; changing settings restarts only that adapter. [RN1.0 L101]

### 2c. Update

- Channel model (since v0.22.0): official source installs track the latest published stable `vX.Y.Z` release, not `main`. `hermes update --set-channel main|stable`, `hermes update --channel main` (one run). [src: website/docs/getting-started/updating.md L23-L45; RN0.22.0 "Stable release channels"]
- "Polite restart": `hermes update` / `/restart` keep the gateway serving and restart at the first idle moment; no timer kill. `gateway.restart_drain_timeout` comment now says "restart when idle... Live work is never interrupted on a timer". Old default was a 30-minute drain then kill. [src: hermes_cli/config_defaults.py (diff vs old: hermes_cli/config_defaults.py L118-L122); RN1.0 L102]
- `hermes update --force` (Linux/macOS): stops each gateway at once, interrupts chat turns/cron/background delegations (delegations as resumable), kills a gateway still alive about 12 s later. On Windows `--force` also lets the update proceed when another `hermes.exe` is detected. [src: website/docs/getting-started/updating.md L211, L559-L560]
- `hermes update` ends fully applied or fully rolled back. [RN1.0 L197]
- Update-method table by install type: managed source -> `hermes update`; MSIX/Store; macOS app and Linux AppImage via `electron-updater`; Docker pull; Nix; Termux `pkg upgrade hermes-agent`. [src: website/docs/getting-started/updating.md L10-L21]
- "Bundles": packaged desktop bundles land in `$XDG_DATA_HOME/hermes/bundles/<version>-<commit>-<build time>/`; the app and its base runtime update together; user data stays. Linux AppImage delta updates; Windows MSIX stages while running (about 20 s downtime). Packaged requirements: macOS 13+ Apple Silicon, Windows 11 22H2+, Ubuntu 22.04/Debian 12 (x86_64) or 24.04/Debian 13 (arm64). [src: website/docs/getting-started/updating.md L73-L160; RN1.0 L147]
- Desktop bundles no longer ship Chromium; the first browser task downloads it (about 200 MB / "about 200 MiB smaller"). [RN1.0 L59, L198]
- Windows: signed per-architecture `.msixbundle`; remote install/upgrade from over an hour to about 5 min. [RN1.0 L198]
- Updating waits for work: Desktop/Webapp list the chats an update is waiting on, with jump/continue/cancel. [RN1.0 L166]

### 2d. Desktop and Webapp

- Webapp (v0.23.0): the full Desktop workspace served from your own gateway, off by default (`webapp.enabled` or Web Access). [RN0.23.0 "Your Desktop workspace in a browser tab"]
  - 1.0: `hermes webapp` "turns on `webapp.enabled`, restarts a gateway that predates the change, and accepts `--host`/`--port`." [RN1.0 L154; src: website/docs/reference/cli-commands.md L111]
  - Webapp sign-in docs: `user-guide/features/webapp-auth.md` (new since v0.21.7). [src: website/docs/user-guide/features/webapp-auth.md]
- Desktop "Settings -> Appearance -> Redesigned interface" is the switch to classic. [src: website/docs/user-guide/desktop.md L47-L50]
- First launch: a setup chat on the free `nous/welcome` model, "Skip setup", "Settings -> Advanced -> Run again". [RN0.22.0; src: website/docs/user-guide/desktop.md L40-L50]
- Desktop-first onboarding was v0.22.0; Windows desktop is MSIX-only (Win 11 22H2+); macOS Apple Silicon only. [RN0.22.0 upgrade notes; src: website/docs/getting-started/updating.md L73]

### 2e. Hermes Cloud

- Sign in to Nous and every Hermes Cloud machine on the account appears on the Settings -> Machines page in Desktop and the Webapp, with status, saved as a connection; "sleeping machines are never woken by background polls"; one machine can be disconnected without signing out. [RN1.0 L22, L150]
- Machines kinds: Local, Remote machine, SSH, Hermes Cloud. Docs: "A hosted instance discovered through your Hermes Cloud account", auth = portal sign-in. Everything lives on **Settings -> Machines**. [src: website/docs/user-guide/multi-connection-desktop.md L8, L33-L47]
- Backup & Transfer (new page `backup-and-transfer.md`): **Settings -> Backup & Transfer** (called "Backup" on a Cloud-served Webapp).
  - **Back up** runs `hermes backup` -> one zip of the whole home including keys and logins (`.env`, `auth.json`); restore with `hermes import <zip>`.
  - **Transfer to Hermes Cloud** replaces one cloud agent with this one; the cloud agent backs itself up first (the undo point); **Undo** is offered afterward.
  - Comes over: memory, SOUL.md, skills, conversations, scheduled jobs, every agent, settings, API keys and logins (not Nous Portal).
  - Cloud agent keeps: its Nous Portal sign-in, model/provider, Cloud tools, dashboard sign-in, scheduler settings.
  - Messaging bots arrive **switched off**; routines arrive **paused**.
  - "Hermes Desktop cannot create agents yet; `hermes cloud transfer --new` can."
  [src: website/docs/user-guide/backup-and-transfer.md L8-L40]
- CLI: `hermes cloud list`, `hermes cloud transfer [--agent NAME | --new NAME] [--yes]`, `hermes cloud undo --agent NAME --archive <undo point>`; needs `hermes auth add nous` with "Open, create and start your Hermes Cloud machines" ticked. Manual path: `hermes backup -o x.zip` then `hermes import x.zip --keep-host`. [src: website/docs/user-guide/backup-and-transfer.md L44-L64; website/docs/reference/cli-commands.md L85]
- **Pricing: not documented.** The docs say `--new` "says what it costs a day" at runtime but give no number; I found no dollar figures for Hermes Cloud in `website/docs`. Public pricing is at portal.nousresearch.com/cloud (external, not verified here). [src: website/docs/user-guide/backup-and-transfer.md L64; grep of website/docs]
- Manage cloud from a local agent: Nous Portal MCP server with tools `agents` (list/get/status/cost_estimate) and `agent` (start/stop/restart/create/destroy/update_env/update_image). [src: website/docs/guides/manage-hermes-cloud-with-mcp.md L14-L30]
- Hermes Cloud default quirk: on a Portal-run cloud agent (`HERMES_HOSTING=nous_cloud`), `dashboard.sessions` defaults to `legacy`. [src: website/docs/user-guide/features/web-dashboard.md L256]
- SSH machines: Desktop attaches an SSH connection to the gateway already running there; opt out with `--no-ssh-gateway-attach`. [RN1.0 L152]

---

## 3. Teams

### 3a. Kanban

- Still the multi-agent board: `~/.hermes/kanban.db`, agents drive it via `kanban_*` tools, humans via `hermes kanban` / `/kanban` / dashboard. Tools listed: `kanban_show, kanban_list, kanban_complete, kanban_request_review, kanban_request_changes, kanban_block, kanban_heartbeat, kanban_comment, kanban_attach, kanban_attach_url, kanban_attachments, kanban_create, kanban_link, kanban_unblock`. [src: website/docs/user-guide/features/kanban.md L29-L35]
- Docs diff v0.21.7 -> v1.0.0 for kanban.md is small: retitle, new heading "Scheduled parks wake on their deadline" (was "Scheduled task starts (`scheduled_at`)"), "Multi-agent setups: delivery is agent-owned". PR completion contracts (`--completion-contract OWNER/REPO`) were already present in v0.21.7. [src: website/docs/user-guide/features/kanban.md; old: website/docs/user-guide/features/kanban.md]
- 1.0 release notes: Kanban workers survive gateway stalls; cap edits apply without a restart; "Kanban wake" turns can't ship code (see section 4). [RN1.0 L115, L89]
- `kanban.auto_decompose` default true; `hermes kanban decompose` fans a triage task into child tasks routed by agent description; `hermes profile create --description "<role>"` / `hermes profile describe` feed the router. [src: website/docs/reference/cli-commands.md L873; website/docs/user-guide/profiles.md "Blank agent"]
- Kanban vs `delegate_task`: delegate = children inside one conversation, summaries return to it; Kanban = durable queue where every handoff is a row any agent or human can read. [src: website/docs/user-guide/features/kanban.md L97-L112]
- Cost pattern documented: "frontier orchestrator, inexpensive workers" via per-agent `config.yaml`. [src: website/docs/user-guide/features/kanban.md "Cost strategy: frontier orchestrator, inexpensive workers"]

### 3b. Delegation / subagents

- **No step cap.** `delegation.max_iterations` default is `None` (unlimited); in v0.21.7 it was `250`. [src: hermes_cli/config_defaults.py L1307-L1308; old: hermes_cli/config_defaults.py L1361; RN1.0 L56, L75]
- **`delegate_task(action="continue", subagent_id=..., message=...)`** gives a finished or stopped child a follow-up; rebuilt on the same route, history from its saved transcript, same `subagent_id`/session; refused for a still-running child (use `steer`). New in docs (0 hits in v0.21.7). [src: website/docs/user-guide/features/delegation.md L559; old: grep count 0]
- **Resumable after restart/crash:** each child has a durable record in `state.db`; children stopped by shutdown, crash, usage limit or provider refusal are "resumable"; worktree pinned for `delegation.resumable_ttl_hours` (48), at most `delegation.max_resumable` (32). [src: website/docs/user-guide/features/delegation.md L561-L571; hermes_cli/config_defaults.py L1342]
- **`delegation.auto_resume`**: opt-in, default `false`; gateway checks every 15 s; gives up after 2 attempts or `auto_resume_deadline_minutes` (360). Nested children never auto-resume. [src: website/docs/user-guide/features/delegation.md L573-L586; hermes_cli/config_defaults.py L1342]
- Worktrees: `delegation.worktree_isolation: true` (default false) gives each child its own worktree `<repo>/.worktrees/subagent-<id>`; this option already existed in v0.21.7. Unchanged-and-clean worktrees are pruned; dirty/committed ones are kept with a `hermes worktree restore` note. New in 1.0: a `worktrees:` config block with a sweep that archives dirty/unpushed idle trees to `refs/hermes/archive/<tree>` (`archive_retention_days` 30). [src: website/docs/user-guide/features/delegation.md L759-L781; hermes_cli/config_defaults.py L472-L481; old: delegation.md]
- **"N branches" list**: Desktop/Webapp composer shows branches, owner and PR state when subagents use worktrees. Release-note only (no docs page found). [RN1.0 L28, L163]
- Other config now in defaults: `max_concurrent_children: 10`, `max_spawn_depth: 1`, `orchestrator_enabled: true`, `child_timeout_seconds: 0` (inactivity cap, 0 = none), `oneshot_max_children: 2`, `subagent_auto_approve: false`. [src: hermes_cli/config_defaults.py L1299-L1342]
- Delegation is pluggable (v0.23.0): official `advanced-delegation` plugin; `/delegation` switch; docs `delegation.backend` strategies. [RN0.23.0 "Choose how subagents are run"; src: website/docs/user-guide/features/delegation.md "Delegation strategies (`delegation.backend`)"]
- Subagent approvals are resolved non-interactively; new docs section "Approvals from background children". [src: website/docs/user-guide/features/delegation.md; hermes_cli/config_defaults.py L1337]
- Sibling subagents share a prompt cache (OpenAI) and Claude subagents share almost the whole prompt. [RN1.0 L69]
- Visible subagent monitor (v0.22.0): F6 in CLI, Ctrl+T in TUI, Desktop panel with Steer/Stop. [RN0.22.0 "See and steer your subagents live"]

### 3c. Group chats across machines

- 1.0: every group chat runs on a gateway, so it keeps going with Desktop closed and can seat bots (named agents included) from other computers' gateways; dialog says "Runs on <owner>, including when this Desktop is closed. Only text is sent to agents on other computers." [RN1.0 L32, L135; src: website/docs/user-guide/bot-mode.md L183-L186]
- Change members in a live group chat and keep history; each bot's reply records which tools it ran; a "Waiting on teammates" card lists unsettled messages to other bots. (The "Waiting on teammates" strip first shipped in v0.23.3.) [RN1.0 L136, L158; RN0.23.3]
- Routing for messages that name nobody: **Everyone** (default), a **lead**, or **Pick who answers automatically** via a router model `auxiliary.group_router`. (Lead/router first shipped in v0.23.0.) [src: website/docs/user-guide/bot-mode.md L180; RN0.23.0 "Group Chats that run themselves"]
- Stop semantics: Stop cancels queued continuations and holds members; `@all`/`@everyone` releases them; "Detect stop directives" setting. [src: website/docs/user-guide/bot-mode.md L110-L140 ("Groups and group chats")]
- Direct agent-to-agent messaging: tool `message_agent(target=..., message=...)`, fire-and-forget with completion notification; only in canonical Bot Chat sessions. [src: website/docs/user-guide/bot-mode.md L198]

### 3d. Inbox and Routines

- **Routines** is the Desktop/Webapp name for cron jobs ("backed by plain Hermes cron jobs (`hermes cron list`)"). Rail item "Routines" opens a create/edit/pause page; structured schedule picker; results default to save-only (kept in Runs). The CLI is still `hermes cron <list|create|edit|pause|resume|run|remove|status|runs|incidents|doctor|tick>` and the agent tool is `cronjob_manage`. [src: website/docs/user-guide/bot-mode.md L117; website/docs/reference/cli-commands.md L800-L803; website/docs/user-guide/features/cron.md L9]
- **Inbox:** jobs created in a Desktop/Web chat deliver to the Inbox by default (`deliver: "inbox"`); it files each run's own session with an unread badge and notification; replying turns it into a normal chat. [src: website/docs/user-guide/features/cron.md L711, L770-L782; RN1.0 L60, L126]
  - Behavior change: previously a scheduled job from a Desktop/Web chat posted a note into that chat. [RN1.0 L60]
- Cron delivery tokens also include `bot-chat`, `bot-chat:<agent>`, `all`, comma lists. [src: website/docs/user-guide/features/cron.md L711-L717]
- Cron: fresh thread per run (`cron_fresh_thread_per_run`), `--no-wrap-response`, `--continuity`, `--pin`/`--unpin` to lock a job's model, `cron.model` fleet default, per-job stop, event-triggered jobs via webhook `cron_job`. [RN1.0 L114; src: website/docs/user-guide/features/cron.md L19-L30, L1237]
- Global emergency stop: `hermes pause` / `hermes resume` (no new cron fires, kanban dispatch or gateway turns). [src: website/docs/reference/cli-commands.md L71]
- Automation Blueprints: `/blueprint <name>` schedules a ready-made cron job (e.g. `morning-brief`); catalog at `reference/automation-blueprints-catalog.mdx`. [src: website/docs/reference/automation-blueprints-catalog.mdx L7-L25]

### 3e. `/loop`, `/goal`, gates, `--freeze`

- **`/heartbeat` is retired into `/loop`** (and the `/hb` alias). Typing it runs nothing and answers "`/heartbeat` is now `/loop … --later --forever`." Mapping: `/heartbeat every 10m X` -> `/loop 10m X --later --forever`; status/pause/resume/clear -> `/loop status|pause|resume|stop`. `/proactive` is also retired into `/loop`. [src: website/docs/user-guide/features/heartbeat.md L1-L25; hermes_cli/commands.py L409-L411]
- `/loop` re-runs a prompt or slash command on an interval inside the current session; fixed interval (`30s`, `5m`, `1h30m`) or self-paced (starts at 1 min floor, backs off to 15 min); `--later` skips the immediate first run. It is "Hermes' take on Claude Code's /loop". For unattended/overnight use cron instead. [src: website/docs/user-guide/features/loops.md L9-L45]
- **`/goal`** still exists: standing objective judged by an aux model after each turn (default `goals.max_turns: 20` in v1.0.0; **raised to 250 in v1.0.4**, see ref 21), "our take on the Ralph loop". Subcommands include `/goal gate add|list|remove|clear`, `/goal gate add --freeze <path> <command>`. [src: website/docs/user-guide/features/goals.md L8-L12, L70-L76; hermes_cli/config_defaults.py goals block]
  - **Quality gate** = a deterministic shell command that must exit 0 before the goal can complete. `--freeze <path>` hashes files/dirs at gate-add time so the agent cannot pass the gate by editing them. On messaging platforms `/goal gate add` requires a configured gateway admin. [src: website/docs/user-guide/features/goals.md L137-L170, L80]
  - Quality gates already existed in v0.21.7 (`/goal gate add` and the "Quality gates" section are in the old goals.md). **`--freeze` is new since v0.21.7** (0 hits in the old goals.md; present in the new one). The release notes do not list gates or `--freeze` among 1.0 highlights. [old: website/docs/user-guide/features/goals.md L70, L136; src: website/docs/user-guide/features/goals.md L71, L161-L170]
  - `/goal` is single-session and never creates kanban cards; a kanban card created with `--goal` runs the same continuation engine inside that card's worker. [src: website/docs/user-guide/features/goals.md "Goals vs Kanban"]
- `/mute`: silence one chat until `/mute` again; slash commands keep working. [RN1.0 L103; src: hermes_cli/commands.py L208]

### 3f. `hermes peer` and A2A

- **`hermes peer`** (unchanged from v0.21.7: 11 hits in the old cli-commands): `hermes peer add <name> --url http://host:port --key <API_SERVER_KEY>`, `list`, `dm <peer>[/<agent>] "message"`. "The transport behind cross-machine agent-to-agent messaging", recommended for always-on headless delivery (Desktop-courier delivery requires a Desktop/Webapp tab to stay connected). [src: website/docs/reference/cli-commands.md L64, L567-L572; website/docs/user-guide/bot-mode.md L15, L272, L276]
- 1.0 adds: peers reach a hosted agent through `/api/peer` with a short-lived pass; signed A2A agent cards. [RN1.0 L143, L286]
- **A2A** (Linux Foundation Agent2Agent v1.0): Hermes A2A plugin works both directions (call other A2A agents as tools; receive tasks over HTTP). Enable via `hermes gateway setup` -> A2A or `gateway.platforms.a2a.enabled: true`, `extra.port: 9900`. Guidance: same-machine -> delegation or Kanban; A2A is for crossing machine/framework boundaries. It is a platform plugin under `plugins/platforms/a2a`. [src: website/docs/user-guide/messaging/a2a.md L1-L30; plugins/platforms/a2a]

---

## 4. Safety

- **Unattended turns can't ship code.** When `cron_mode`/`unattended_mode` is `deny` (the default), a turn Hermes started by itself (cron, webhook/API/unattended platform, a Kanban wake, background-process notification, delegation result) refuses: `gh pr merge`; `gh release create/delete/edit`; `gh api` writes (POST/PUT/PATCH/DELETE, field flags, GraphQL mutations); `git push` to `main`/`master` including `HEAD:main`, `+main`, `--delete main`, `--all`, `--mirror`. Pushes to other branches still run. Allow one by adding its rule key to `command_allowlist` or setting the mode to `approve`. [src: website/docs/user-guide/security.md L259-L282; hermes_cli/config_defaults.py L1601-L1625; RN1.0 L38, L89]
  - A `hermes chat -q` that a Hermes turn launched counts as that turn's request, not yours (under `single_query_mode: deny` it refuses the same writes); your own typed `-q` is yours. [src: website/docs/user-guide/security.md L270-L279]
  - This "Remote repository writes with nobody present" section is **new since v0.21.7**. [old: website/docs/user-guide/security.md (heading absent); src: website/docs/user-guide/security.md L259]
- **`/yolo`:** session-scoped toggle (also `--yolo`, `HERMES_YOLO_MODE=1`); saved with the session. On a messaging platform, turning it **on** needs a gateway admin (`allow_admin_from` / `group_allow_admin_from`) **and** a chat only you are in (DM or per-user group session); refused in shared threads/groups. Turning it off has no admin check. `/new` and `/resume` start the next conversation with approvals back on. [src: website/docs/user-guide/security.md L68-L88; RN1.0 L38]
  - `approvals.deny` globs block commands **before** yolo is consulted ("yolo-with-exceptions"). Hardline blocklist and `sudo -S` guard still apply under yolo. [src: website/docs/user-guide/security.md L173, L192]
  - Paid-tool spend limits ask even in YOLO (v0.23.0). [RN0.23.0 "Price tags and spend limits for paid tools"]
- **Approvals:** `approvals.mode` default `smart` (manual | smart | off), `timeout: 300`, `cron_mode: deny`, `single_query_mode: deny`, `unattended_mode: deny`, `approvers` (default `["*"]`) and `approvers_only`. [src: website/docs/user-guide/security.md L30-L54; hermes_cli/config_defaults.py L1620-L1625]
  - Hardening in 1.0: more wrapped/quoted/encoded dangerous commands caught; Windows disk wipes/drive-root deletes blocked even with approvals off; heredoc-follow commands seen; fetch-then-run and pipe-to-interpreter flagged. [RN1.0 L90, L194]
  - `execute_code` scripts: messaging/API/gateway sessions ask once for the whole script. [src: website/docs/user-guide/security.md L286]
  - Tool-loop guardrails: warnings everywhere; unattended platforms halt on same-tool failure by default. [src: hermes_cli/config_defaults.py L548-L551]
- **Remote agent access to your computer (new in 1.0):** page `execution-on-this-computer.md` ("Execution on This Computer"). A remote, SSH or Hermes Cloud agent can run `terminal`, `read_file`, `write_file`, `patch`, `search_files` on the computer where Desktop is open, through an optional `device="user"` parameter (default `device="agent"`). Modes: **Off** (default), **Ask every time** (card: Allow once / Allow for this chat / Deny), **Always allow**. Dangerous-command approvals still apply; release notes add that API keys are stripped from what it runs and that it can "drive the screen". [src: website/docs/user-guide/features/execution-on-this-computer.md L1-L25, L38-L50; RN1.0 L18]
  - **Menu path:** release notes say "Settings -> Machines -> Your computer"; the docs page says "Settings -> Your computer". Desktop source comment confirms "Settings > Machines > Your computer" (`apps/desktop/src/app/settings/user-device-section.tsx` L54). [RN1.0 L18; src: website/docs/user-guide/features/execution-on-this-computer.md L19]
  - It is Desktop-only (never the web dashboard). [src: same file L28-L29]
- **Secret masking:** secrets masked in more places (reasoning fields, exports, spills, logs) with fewer false positives; cron/delivery output is secret-redacted on the way out; MCP tool error messages sanitized to `[REDACTED]`; terminal secrets carried in memory not in the on-disk shell snapshot; sudo password only to `sudo` via an askpass helper. [RN1.0 L90, L191-L192; src: website/docs/user-guide/features/cron.md L718-L719 (delivered output redaction); website/docs/user-guide/security.md L860-L862]
- **Vault / password managers:** browser agent logs in with 1Password, Bitwarden or the Hermes encrypted vault; "the model never sees the password"; `browser_vault` tool (`fill`); `hermes vault add`, `hermes vault sources --disable bitwarden`; docs now include `user-guide/secrets/{bitwarden,onepassword,command,index}.md`. The **vault + password-manager fill first shipped in v0.22.0**; 1.0 adds the address-bar key button (fills but "never submits the form") and "Use My Real Browser Profile". [RN0.22.0 "Sign in to websites with your password manager"; RN1.0 L40, L128; src: website/docs/user-guide/features/credential-vault.md L46-L99; website/docs/user-guide/secrets/]
- **OTP / 2FA:** TOTP seed saved with a login -> Hermes generates the code ("2FA auto" badge); code sent to phone/email -> a small private prompt, "The code never enters the conversation"; passkeys/hardware keys/app approvals -> user completes on device. 1.0 extends the code prompt to Slack and Discord: an **"Enter code"** button opens a private form only for you; model never sees it, not posted or logged. [src: website/docs/user-guide/features/credential-vault.md L58-L74; plugins/platforms/discord/adapter_vault_code.py L42, L94; RN1.0 L106]
  - Telegram and Discord code entry first appeared in v0.23.2 notes; Slack path is in 1.0 notes only. [RN0.23.2; RN1.0 L106]
- Dashboard/Desktop hardening: Files API and previews refuse credential stores and SSH keys; logout ends basic-auth sessions; link prefetch refuses private addresses; chat links to programs/installers are revealed, not run. [RN1.0 L144, L256]
- Skills guard: optional skills from third-party repos name that repo; decoding bypasses closed. [RN1.0 L223]
- MCP trust: servers marked `trust: untrusted` need approval even for "read-only" tools; tool text stripped of invisible Unicode. [RN1.0 L212]
- Webhook security: see section 6.

---

## 5. MCP, plugins, skills

- **`/mcp`** (CLI-only slash) opens an interactive picker over configured and plugin MCP servers: toggle individual tools live (no reconnect), reconnect, enable/disable, authenticate/deauthenticate OAuth. A bare `hermes mcp` opens the same three-screen picker (select a server -> tools -> actions). `hermes mcp enable|disable` and `hermes tools` can switch plugin-bundled servers; Desktop's Connections page does the same. [src: website/docs/reference/slash-commands.md L105; hermes_cli/commands.py L242; RN1.0 L30, L208]
- **`/reload mcp` / `/reload skills`** replace `/reload-mcp` / `/reload-skills`; `/reload` also reloads `.env` (terminal). Old names are in `RETIRED_COMMANDS` and answer with the new spelling. [src: hermes_cli/commands.py L292-L293, L389-L390; RN1.0 L55, L209]
- MCP reliability: auto-reconnect after server restart; start-failure backoff 5 min -> hourly; mTLS; opt-in `supports_parallel_tool_calls`; Google/Entra/monday.com OAuth fixes; `hermes mcp login <name>`; MCP servers can request a form via elicitation. [RN1.0 L130-L131, L210-L213]
- `hermes mcp serve` became the `mcp-serve` plugin in v0.23.0 (`hermes mcp-serve`). [RN0.23.0 upgrade notes; src: website/docs/reference/cli-commands.md L97]
- MCP config doc: `mcp_servers` block in `config.yaml`; `hermes mcp add <name> --url ... [--auth oauth]`; Hermes identifies itself via a Client ID Metadata Document with DCR fallback. [src: website/docs/user-guide/features/mcp.md L28-L65, L256]
- **Tool Search:** `tools.tool_search.enabled: "auto"` (tiered: bridge tools `tool_search` / `tool_describe` / `tool_call`; MCP and non-core plugin tools deferred). It already existed in v0.21.7 (same config block, `"auto"`). New in 1.0: text-to-speech and `manage_connections` are now deferred through Tool Search; six core tool schemas tightened; "about 2,600 fewer prompt tokens per request". Core tools (`terminal`, `read_file`, `browser_*`, `web_search`, `delegate_task`, etc.) stay eager. [src: website/docs/user-guide/features/tool-search.md L1-L30; hermes_cli/config_defaults.py L1932-L1941; old: hermes_cli/config_defaults.py L1990-L1996; RN1.0 L46, L83]
- **Plugin catalog:** 1.0 notes say 2,918 entries (from 1,051 at v0.23.0). I measured `plugin-catalog/*.yaml`: 2,972 files at v1.0.0 vs 551 at v0.21.7. The 2,972 vs 2,918 gap is probably files added after the note's count or non-entry files (INFERRED). [RN1.0 L44, L235; measured: plugin-catalog/ at v1.0.0 and v0.21.7]
- **Tiers:** `official` (maintained by NousResearch), `verified` (verified by Nous to come from the reputable company whose product it integrates), `community`; only Nous maintainers set official/verified. Measured at v1.0.0: 28 `tier: official` and 20 `tier: verified` yaml entries; at v0.21.7: 0 verified. Release notes: Verified grew from 9 to 20 (Adaption, Apify, Fish Audio, NVIDIA Compass, NVFLARE, Switchyard, Obsidian, OpenShell, Stream, Together, Tripo3D...). The Verified tier itself was introduced in v0.23.0. [src: website/docs/user-guide/features/plugin-catalog.md L46; plugin-catalog/*.yaml; RN1.0 L228, L236; RN0.23.0 "Plugins that keep themselves current"]
- **Default plugins:** a catalog entry with `default: true` (official or verified only) is installed and enabled in every Hermes home on install, `hermes update`, and agent creation; removing or disabling it sticks. At v1.0.0 exactly one entry has `default: true`: `hermes-mobile-app-connector` (tier official). At v0.21.7: none. [src: website/docs/user-guide/features/plugin-catalog.md L54; plugin-catalog/hermes-mobile-app-connector.yaml L1-L9; RN1.0 L186]
  - **Hermes Mobile connector:** installs once per profile on Hermes 0.23.6+; push notifications plus calendar, reminders, health and location tools for a paired phone; "stays quiet until you pair a phone". The catalog file is named `hermes-mobile-app-connector`. (A separate community entry `hermes-mobile` is a WebSocket platform for your own app; do not confuse the two.) [RN1.0 L44, L227; plugin-catalog/hermes-mobile.yaml L6-L8]
  - Feishu was also installed by default per v0.23.6 notes, but the catalog has no `default: true` on it at v1.0.0 (INFERRED: replaced by "defaults can start at a given Hermes version"). [RN0.23.6; RN1.0 L237; plugin-catalog grep]
- **Hermes Market:** the Plugins & skills catalog in Desktop is now called Hermes Market. The docs-site Skills and Plugins Hubs point to the Marketplace. [RN1.0 L170, L229]
- **Plugin CLI:** `hermes plugins install|update|validate|config <name>` (new `config`), `hermes plugins auto-update on` (**on by default since v1.0.4**: `plugins.auto_apply: true`; turn off with `hermes plugins auto-update off`, see ref 21), `hermes pm repair` (missing Python dependencies). [RN1.0 L185, L219; src: hermes_cli/config_defaults.py L1669]
- Plugin API: published list of importable modules (`developer-guide/plugins/public-api.md`, new), `ctx.register_rpc`, `ctx.post_card`, `ctx.register_session_env`, `ctx.redact_text()`, hooks `on_session_open` and `post_curator_run`. [RN1.0 L216-L217; src: website/docs/developer-guide/plugins/public-api.md]
- **Curator:** background maintenance of **agent-created** skills: active -> stale (14 d) -> archived (30 d), never auto-deletes; runs after `interval_hours` (7 d) and `min_idle_hours` (2 h); `hermes curator run --dry-run`; `curator.prune_builtins` opt-in; pinned skills and skills referenced by any cron job are skipped. v0.23.0 added `hermes curator lock`. 1.0 adds the `post_curator_run` plugin hook. [src: website/docs/user-guide/features/curator.md L8-L35; RN0.23.0 "A leaner skill set you can lock"; RN1.0 L217]
- **`skills.external_dirs`:** exists, unchanged; default `[]`, example `["~/.agents/skills", "/shared/team-skills"]`; new agent-created skills still go to `~/.hermes/skills/` (or `skills.create_dir`). [src: hermes_cli/config_defaults.py L1397; website/docs/user-guide/features/skills.md L411-L425; old: same lines]
- New `skills.index_desc_limit` (60..1024, default 60) controls how much of each skill description the model sees. [src: hermes_cli/config_defaults.py L1398; RN1.0 L222]
- Built-in skill set: v0.23.0 cut bundled skills from 58 to 44 and merged Word/PowerPoint/Excel into one `microsoft-office` skill. Docs diff confirms `productivity-microsoft-office.md` added and docx/powerpoint/xlsx pages removed. [RN0.23.0; src: website/docs/user-guide/skills/bundled/productivity/productivity-microsoft-office.md; old: .../productivity-docx.md, -powerpoint.md, -xlsx.md]
- Connectors (v0.22.0): Desktop "Connectors" page puts hosted apps (Linear, Notion...) and MCP servers in one list; `/connectors`, `hermes connectors`. In 1.0 the rail item is "Connections". [RN0.22.0 "Connectors: Hermes works inside your apps"; RN1.0 L20]

---

## 6. Breaking changes / renamed things an older course gets wrong

- **Webhooks:** body-only `X-Webhook-Signature` (V1) is rejected; senders must use `X-Webhook-Signature-V2` + `X-Webhook-Timestamp` (HMAC-SHA256 hex of `<timestamp>.<body>`, timestamp within +/-300 s). GitHub (`X-Hub-Signature-256`), GitLab (`X-Gitlab-Token`), Linear (`Linear-Signature`) and Standard Webhooks/Svix headers still work. New per-route `signature:` pin (`generic|github|gitlab|linear`), `hermes webhook subscribe` writes `signature: generic`. **Rejected V1 gets HTTP 404, not 401** (see conflicts). [src: website/docs/user-guide/messaging/webhooks.md L83, L610-L626; gateway/platforms/webhook.py L10, L70, L570-L572, L915-L920]
- **Slash commands:** retired names (answer with the new spelling, run nothing): `/reload-mcp` -> `/reload mcp`, `/reload-skills` -> `/reload skills`, `/sessions` `/session` `/switch` -> `/resume`, `/focus` -> `/verbose focus`, `/heartbeat` `/hb` -> `/loop ... --later --forever`, `/proactive` -> `/loop`, `/subgoal` -> `/goal add`, `/export` -> `backup export`, `/import` -> `backup import`, `/snapshot` `/snap` -> `backup snapshot`, `/battery` -> `statusbar battery`, `/indicator` -> `statusbar indicator`, `/egress` -> `status`, `/codex-runtime` -> `model --runtime`, `/hatch` `/generate-pet` -> `pet hatch`, `/topup` -> `billing topup`, `/subscription` `/upgrade` -> `billing upgrade`, `/platform` `/gateway` -> `platforms`, `/set-home` -> `sethome`, `/commands` -> `help`. [src: hermes_cli/commands.py L383-L412]
  - `/verbose` is the one detail command (cycles off/new/all/verbose, plus `focus`). [src: hermes_cli/commands.py L200-L203; RN1.0 L55]
  - Docs conflict: `profiles.md` still says "In chat, the same two live as `/export` and `/import`", but those names are retired in code. [src: website/docs/user-guide/profiles.md "Managing agents"; hermes_cli/commands.py L387-L388]
  - `/mute` is new. `/rewind` still exists (`CommandDef("rewind", "Rewind to an earlier prompt to edit & resend it, or fork from there (Esc Esc)")`); in 1.0 the Esc-Esc **list picker** was replaced by an inline transcript browser (arrows between your prompts, Enter to edit and resend, `f` forks), classic CLI and TUI. [src: hermes_cli/commands.py L108; RN1.0 L103, L179; RN0.23.0]
- **`dashboard.sessions`:** `hermes dashboard` / `hermes serve` chats now run in the agent's gateway by default (`dashboard.sessions: gateway` or unset); `legacy` keeps the old in-process behavior; both commands print a deprecation notice pointing to Webapp/Desktop; on a Portal-run Hermes Cloud agent the default stays `legacy`. An on-demand gateway started for the dashboard connects no bots and runs no jobs. Old backends are moved with `hermes gateway migrate --backends [--apply|--restore|--status]`. [src: website/docs/user-guide/features/web-dashboard.md L247-L256; website/docs/reference/cli-commands.md L332; RN1.0 L57, L155]
- **Memory providers:**
  - v0.22.0: Honcho, Supermemory, Hindsight, Mem0, OpenViking, Holographic left core for catalog plugins (existing users migrated); ByteRover and RetainDB stayed bundled. [RN0.22.0 upgrade notes; old: plugins/memory/{byterover,retaindb} still present]
  - 1.0: ByteRover and RetainDB left core too: `plugins/memory/` at v1.0.0 has no provider directories; catalog now has `byterover.yaml` and `retaindb.yaml`. Existing users are switched with a one-time notice; new users run `hermes plugins install byterover` (or `retaindb`). [RN1.0 L54, L94; src: plugins/memory/ listing; plugin-catalog/byterover.yaml, retaindb.yaml]
  - Doc note: external memory providers (Honcho etc.) still the answer for shared memory between agents. [src: website/docs/user-guide/profiles.md caution block]
- **Messaging platforms to plugins:** Feishu/Lark, Weixin, QQ Bot, DingTalk, WeCom, Yuanbao are now plugins. Weixin, QQ Bot, Feishu = official plugins; DingTalk, WeCom, Yuanbao = unsupported Hermes Labs plugins. Homes that used them get the plugin installed automatically; a home that only set them up in `.env` gets a notice and runs `hermes plugins install dingtalk` (or `wecom`). Verified: at v0.21.7 `plugins/platforms/` had dingtalk, feishu, wecom and `gateway/platforms/` had weixin, qqbot, yuanbao; at v1.0.0 none of those are in core and the catalog has `dingtalk, feishu, feishu-card2, feishu-new-topic, qqbot, weixin, wecom, yuanbao`. Also moved out: Google Meet and the Teams meeting pipeline (opt-in official plugins), Camofox, `mcp-serve`, agent importers, Singularity (v0.23.0). [RN1.0 L53, L109, L226; src: plugins/platforms/ listing; plugin-catalog/; old: plugins/platforms/, gateway/platforms/]
- **Chromium not bundled:** Desktop no longer ships Chromium; the browser tool installs it on first use (`hermes pm install chromium`; config `browser.executable_path`). Built-in `browser_*` tools were removed in v0.23.0; only `browser_exec` remains; `browser.backend` key dropped by config migration v52. [RN1.0 L59, L198; RN0.23.0 upgrade notes; src: hermes_cli/config_defaults.py L412-L435]
- **Subagent step cap removed** (250 -> unlimited). [src: hermes_cli/config_defaults.py L1308; old: L1361]
- **Clarify timeout** `agent.clarify_timeout` 3600 -> 90 s; a message you type while a clarify is pending cancels it and runs. [src: hermes_cli/config_defaults.py L219 (old: L231); RN1.0 L248]
- **Prompt cache default:** `prompt_caching.cache_ttl` `"5m"` -> `"auto"`. [src: hermes_cli/config_defaults.py L689; old: hermes_cli/config_defaults.py L702]
- **Compaction/prune:** proactive tool-result prune on by default; old tool output archived to disk (local backend). [RN0.23.3; RN1.0 L70]
- **Update behaviour:** restart drains until idle instead of up to 30 min then kill. [src: hermes_cli/config_defaults.py L107-L111]
- **Plugin authors:** `SessionDB` and `hermes_state` modules gone; a stand-in warns once and is removed in v0.27.0 (note: `hermes_state.py` still exists at the repo root at v1.0.0, so "gone" refers to the plugin-facing import). [RN1.0 L61; src: hermes_state.py]
- **`hermes mcp serve` -> `hermes mcp-serve`** (v0.23.0). [RN0.23.0]
- **Tool renames (v0.22.0):** `todo` -> `todo_list`, `cronjob` -> `cronjob_manage`, `process` -> `process_manage`; old names still work. [RN0.22.0 upgrade notes; src: website/docs/user-guide/features/cron.md L9]
- **Session auto-prune default flipped back to OFF:** `sessions.auto_prune` was `True` in v0.21.7 (docs: "on by default since #54189", ended sessions inactive 90 days pruned at startup; v0.22.0 notes repeat this). At v1.0.0 it is `False` ("Off by default (deleting history is opt-in)"); while the key is unset, Hermes asks once when the disk holding `state.db` runs low (`hermes_cli/prune_advisor.py`). `session_reset` idle/daily modes were retired in v0.22.0. [src: hermes_cli/config_defaults.py L2217-L2223; website/docs/user-guide/sessions.md L1225-L1226, L1235; old: hermes_cli/config_defaults.py L2269, website/docs/user-guide/sessions.md L1077, L1086; RN0.22.0 upgrade notes]
- **Webapp** off by default (v0.23.0). **Windows** desktop MSIX-only; macOS needs 13+ (v0.22/v0.23). [RN0.23.0; RN0.22.0]

---

## 7. Prompt caching and models

### 7a. Prompt caching

- `prompt_caching.cache_ttl` default is `"auto"` (accepts `"auto" | "5m" | "1h"`; `"off"`/`false`/`none` disables; other values = `"5m"`); also `route_ttl_ceilings`. [src: hermes_cli/config_defaults.py L685-L689; website/docs/user-guide/configuration.md L1598-L1612]
- "One prompt-cache lifecycle per chat": a cache clock records what each request asked to be cached and what the provider kept; `/context` shows how long the cache is guaranteed warm; cheap keep-alives while that costs less than re-sending (including while a long reply is generating); when keep-alives stop paying, the idle chat is compacted before the cache expires; Nous Portal gets the full 1-hour lifecycle; status bar shows "Cache live · 4m" countdown and `/usage` shows it. [RN1.0 L26, L68, L130; src: agent/prompt_cache_clock.py; agent/prompt_cache_lifecycle/]
- **What `auto` actually does (per shipped docs; differs from release-note wording):** a chat a person types into (CLI, TUI, Desktop, messaging) **starts on `5m`**, with idle keep-alives on the 5-minute cache (about 17 minutes covered by 3 keep-alives); it moves to `1h` the first time its 5-minute cache expires (first message after that) and stays on `1h` for the session; `/new` restarts on `5m`. Machine-paced sessions (subagents, cron, `hermes -q`, webhooks, Kanban workers, API server, curator, batch) stay on `5m`; delegated subagents are always clamped to `5m`. 1h writes cost 2x base input, 5m writes 1.25x. [src: website/docs/user-guide/configuration.md L1610]
- Nous Portal ships a `1h` route ceiling; the model catalog decides which models get cache markers (those with an `input_cache_write` rate). [src: website/docs/user-guide/configuration.md L1612]
- `compression.idle_compact_after_seconds` (default 0 = off) compacts idle chats in the background when set. [src: hermes_cli/config_defaults.py L681; RN1.0 L110]
- `/model` mid-chat resets the prompt cache (cache key includes the model). [src: website/docs/reference/slash-commands.md L82]
- Docs also describe the migration: config v54 removes `cache_ttl: "5m"` only when it is the old template line. [src: website/docs/user-guide/configuration.md L1610]

### 7b. Models list in 1.0

- Release notes: Gemini 4 Neon, Hydrogen, Carbon (Nous Portal, OpenRouter, Vertex); GPT-6.2 Astra and Sol (+ Pro), with a `-900k` choice on a Codex subscription; Claude Fable 5.2, **Claude Mythos 5.2** with `/fast` and 1M context; MiniMax-M4 and M3.1-Flash; Amazon Ergo 1.0; Qwen4 35B-A3B in the local catalog. [RN1.0 L42, L78]
- Shipped curated model-catalog manifest `website/static/api/model-catalog.json` (updated_at 2026-12-03T09:08:46Z), default model `z-ai/glm-5.3` for both `openrouter` and `nous`. Contents of the manifest (both providers carry the same lead list): `anthropic/claude-fable-5.2, claude-opus-5.5, claude-sonnet-5.5, claude-haiku-5.5`; `openai/gpt-6.2-astra`, `-astra-pro`, `-sol`, `-sol-pro`, `gpt-6.1-terra`, `gpt-6-luna`, `-luna-pro`, `gpt-5.5`, `-pro`, `gpt-5.4-mini`; `google/gemini-4-neon, -hydrogen, -carbon, -argon`, `gemini-3.1-pro-preview`, `gemini-3.8-flash`; `x-ai/grok-4.7`; `deepseek/deepseek-v4-pro, v4.1-flash` (+ dated variants); `qwen/qwen3.8-max-0902, qwen3.8-flash`; `moonshotai/kimi-k3`; `minimax/minimax-m3`; `z-ai/glm-5.3, -flash, -flashx`; `xiaomi/mimo-v2.6-*`; `tencent/hy4-preview`; `stepfun/step-3.7-flash`; `nvidia/nemotron-3-super-120b-a12b`; `meta/muse-spark-1.3`; `sakana/fugu-ultra`; `upstage/solar-pro4`; `amazon/ergo-1.0`; OpenRouter also `openrouter/pareto-code`, free `nvidia/nemotron-3-ultra-550b-a55b:free`, `nvidia/nemotron-3.5-lightning:free`. [src: website/static/api/model-catalog.json]
- v0.21.7 manifest (2026-10-07) had `claude-fable-5.1, fable-5, opus-5.5, opus-5, opus-4.8, sonnet-5.5, haiku-5.5, haiku-4.5`, `gpt-6-astra/sol/luna` families, `gemini-3.7-flash`, `grok-4.6`, `glm-5.2`, `stealth/space-bunny-alpha`; those older ids were dropped ("Pickers drop delisted ids"). [old: website/static/api/model-catalog.json; RN1.0 L78]
- Not found in that manifest: Claude Mythos 5.2, MiniMax-M4, Qwen4. The manifest is remotely hosted and refreshed, so the live picker may differ from the in-repo snapshot (INFERRED; Mythos appears only in tests, e.g. `tests/agent/test_model_metadata_mythos.py`). [src: website/docs/reference/model-catalog.md L8-L12; tests/agent/test_model_metadata_mythos.py]
- v0.22.0 added the Claude 5.5 / GPT-6 wave (Fable 5.1, Opus 5.5, Sonnet 5.5, Haiku 5.5, GPT-6 Astra/Sol/Luna, GPT-6.1 Sol, Gemini 4 Argon) plus star-favorites and plan-usage display in the picker. [RN0.22.0]
- Model-picker UX 1.0: Favorites, sorting, "Best for" filters; `reasoning_efforts` per custom model; `/model --reasoning <level>`; `hermes fallback check [--live] [--json]`. [RN1.0 L164, L172, L181; src: website/docs/reference/slash-commands.md L82]
- Fallback/credential pools: fallback is announced immediately; a short throttle benches a key for 30 s instead of an hour; Codex/Anthropic logins rotate to a healthy sibling; agent-CLI providers can hold several logins per profile. [RN1.0 L80, L187]
- Local models (v0.22.0): one-click llama.cpp runtime from Settings -> Providers -> Local Models or `hermes model` -> Local models. [RN0.22.0]
- Free: `nous/welcome` (free onboarding model) and free-tier limit cards offering "View plans" or "Send when it resets". [RN1.0 L132; src: website/docs/getting-started/quickstart.md L105]

---

## 8. Running a business / one-person team / recommended multi-agent setups

- **No page in the v1.0 docs targets "run a business" or "one-person team".** Searches of `website/docs` (user-guide, guides, getting-started, index, user-stories) for one-person/solo/company-of-one/business found only unrelated hits ("Hermes is an agent for one person" in the Nix docs, which means one OS user). So any such framing in the course is the course's own, not Hermes's. [src: website/docs/getting-started/nix-setup.md L109, L619; grep results]
- What the docs do offer as multi-agent setup guidance:
  - Agents "turn... into a roster of named teammates — each with its own chat, role, model, memory, skills, and avatar", sections like **Clients** and **Team**. [src: website/docs/user-guide/bot-mode.md L3, L8]
  - Example topologies in `multi-profile-gateways.md`: "A personal assistant on one Telegram bot and a coding agent on another; one agent per family member or one per Slack workspace; sandbox + production instances; a research agent + a writing agent + a cron-driven bot". [src: website/docs/user-guide/multi-profile-gateways.md L19-L27]
  - Kanban use-case list: research triage, scheduled ops (daily briefs), digital twins (persistent named assistants like `inbox-triage`, `ops-review`), engineering pipelines (decompose -> implement in parallel worktrees -> review -> iterate -> PR), fleet work (one specialist managing 50 social accounts / 12 services). [src: website/docs/user-guide/features/kanban.md L38-L45]
  - Cost strategy: frontier model for the orchestrator, cheaper models for workers (per-agent `config.yaml`). [src: website/docs/user-guide/features/kanban.md "Cost strategy: frontier orchestrator, inexpensive workers"]
  - Same machine: prefer delegation or Kanban; across machines/frameworks: A2A or `hermes peer`. [src: website/docs/user-guide/messaging/a2a.md L14-L16; website/docs/user-guide/bot-mode.md L272-L276]
  - Guides that read as team/ops: `team-telegram-assistant.md` (shared Telegram bot with per-user authorization), `daily-briefing-bot.md`, `github-pr-review-agent.md`, `delegation-patterns.md`, `secure-hermes-on-a-work-machine.md`, `agent-email-address.md`, `operate-teams-meeting-pipeline.md`. [src: website/docs/guides/]
  - Automation Blueprints for ready-made scheduled automations. [src: website/docs/reference/automation-blueprints-catalog.mdx]
  - Docs index also links "User Stories & Use Cases" (community stories collage). [src: website/docs/user-stories.mdx]

---

### Default value changes (full values diff of `hermes_cli/config_defaults.py`, v0.21.7 -> v1.0.0)

| Key | v0.21.7 | v1.0.0 | Source |
|---|---|---|---|
| `prompt_caching.cache_ttl` | `"5m"` | `"auto"` (+ `route_ttl_ceilings: {}`) | config_defaults.py L689 / old L702 |
| `delegation.max_iterations` | `250` | `None` (unlimited) | L1308 / old L1361 |
| `delegation.auto_resume` (+ `resumable_ttl_hours` 48, `max_resumable` 32, `auto_resume_deadline_minutes` 360) | absent | `False` (opt-in) | L1342 |
| `delegation.backend` / `backends` | absent | `"default"` / `{}` | config_defaults.py (delegation block) |
| `agent.clarify_timeout` | `3600` | `90` | L219 / old L231 |
| `sessions.auto_prune` | `True` | `False` | L2223 / old L2269 |
| `webapp` | absent | `{enabled: False, host: "127.0.0.1", port: 9120, public_url: ""}` | config_defaults.py (webapp block) |
| `gateway.service_install_choice` | absent | `None` (`install`/`decline`) | config_defaults.py (gateway block) |
| `display.program_status` / `program_resume` | absent | `True` / `True` | L838 |
| `display.inline_images` | absent | `"auto"` | config_defaults.py (display block) |
| `display.cli_layout` | absent | `"modern"` | config_defaults.py (display block) |
| `skills.index_desc_limit` | absent | `60` | L1398 |
| `auxiliary.group_router` | absent | `_aux(20)` | config_defaults.py (auxiliary block) |
| `auxiliary.skills_hub` | `_aux(30)` | removed | diff |
| `worktrees.{archive_dirty True, archive_max_file_mb 50, archive_retention_days 30, max_total_gb 0, install_state_retention_days 14, prepare_ahead False}` | absent | new block | L472-L481 |
| `browser.backend`, `snapshot_threshold`, `record_sessions`, `allow_unsafe_evaluate`, `restrict_evaluate`, `extension_control`, full `camofox` block | present | removed (camofox -> `{}`, plugin) | diff; config migration v52 |
| `browser.executable_path`, `user_data_dir`, `chromium_args` | absent | `""`, `""`, `[]` | diff |
| `approvals.approvers` / `approvers_only` | absent | `["*"]` / `False` | L1620 area |
| `approvals.discord_prompt_timeout` | absent | `300` | security.md L49 |
| `gateway.bot_loop_guard` | `{enabled, max_events 20, window 300, cooldown 600}` | adds `max_hops: 4`, `bot_replies_expect_reply: False` | diff |
| `terminal.process_wait_auto_notify` | absent | `True` | diff |
| `terminal.singularity_image` | present | removed (Singularity is a plugin) | diff |
| `security.redact_phone_numbers` | absent | `True` | diff |
| `voice` | inline block | `VOICE_DEFAULTS` (moved to `config_defaults_voice.py`) | diff |
| `runtime.malloc_arena_max` | absent | `4` | diff |
| `_config_version` | `50` | `57` | diff |

Checked and unchanged: `approvals.mode` default `smart`, `goals.max_turns` 20 (at v1.0.0; 250 from v1.0.4, see ref 21), `skills.external_dirs` `[]`, `cron`/`kanban.auto_decompose` True, `tools.tool_search.enabled` `"auto"`. Values-only diff: `diff old new | grep -E '^[<>]\s+"[a-z_0-9]+": '`.

## Release-note vs. source conflicts (verify before quoting)

1. **Webhook V1 rejection status:** release notes say the old header is "rejected with a 401, even from loopback" [RN1.0 L52]. Code and docs at v1.0.0 return the same **404** as an unknown route ("V1-only requests receive the same `404` as an unknown route, including on loopback"). [src: gateway/platforms/webhook.py L570-L572; website/docs/user-guide/messaging/webhooks.md L611]
2. **`cache_ttl: auto` meaning:** release notes say auto is "1 hour for chats a person types into, 5 minutes for subagents, cron and one-shot runs" [RN1.0 L68]. The shipped docs say interactive chats **start on 5m and move to 1h after the first 5-minute expiry**. [src: website/docs/user-guide/configuration.md L1610]
3. **Execution-on-this-computer location:** RN says "Settings -> Machines -> Your computer"; docs page says "Settings -> Your computer". Desktop source supports the RN wording (`apps/desktop/src/app/settings/user-device-section.tsx` L54). [RN1.0 L18; src: website/docs/user-guide/features/execution-on-this-computer.md L19]
4. **ByteRover/RetainDB:** v0.23.6 notes say they are "removed"; 1.0 notes say "moved to Hermes Labs plugins". Catalog at v1.0.0 has both as installable entries, so "moved" is correct. [RN0.23.6; RN1.0 L54; src: plugin-catalog/byterover.yaml]
5. **Desktop rail contents:** RN lists seven items (incl. Connections, Settings); `desktop.md` lists five plus a gear. [RN1.0 L20; src: website/docs/user-guide/desktop.md L50-L58]
6. **Per-agent gateway text:** `profiles.md` "Running gateways" describes one process per agent; `multi-profile-gateways.md` says multiplexing (one gateway) is on by default. [src: website/docs/user-guide/profiles.md; website/docs/user-guide/multi-profile-gateways.md L101]
7. **`/export` `/import` in chat:** `profiles.md` still names them; `commands.py` retires them to `backup export` / `backup import`. [src: website/docs/user-guide/profiles.md; hermes_cli/commands.py L387-L388]
8. **Catalog count:** RN says 2,918 entries; `plugin-catalog/` holds 2,972 yaml files. [RN1.0 L44; measured]
9. **Setup background service:** RN says setup "never installs a background service you did not ask for"; docs say setup asks `[Y/n]` defaulting to Yes (but the free/portal/own-key paths skip the service screen). [RN1.0 L34; src: website/docs/developer-guide/gateway-internals.md L379-L383; website/docs/getting-started/quickstart.md L113]
10. **Claude Mythos 5.2 / MiniMax-M4 / Qwen4** are in the release notes but not in the in-repo `model-catalog.json` snapshot. [RN1.0 L42, L78; src: website/static/api/model-catalog.json]

## Not found / not verified

- Hermes Cloud pricing: not documented in `website/docs`.
- Agent orbs (256) and "N branches" composer list: release-note only; no docs page.
- Desktop UI claims (rail labels, Overview/History/Settings hub, Simple/Engineer layout, orbs): not verified by running the app, and my greps of `apps/desktop/src` for "Engineer", "orb" and a literal rail-label list found nothing conclusive (strings may live in i18n catalogs under `locales/`). Source: release notes and `desktop.md`/`bot-mode.md` text only. Treat these labels as INFERRED from the release notes.
- **Confirmed in Desktop source:** the Execution-on-this-computer control is a section of **Settings > Machines > Your computer** (`apps/desktop/src/app/settings/user-device-section.tsx` L54 comment; the settings home card is titled "Your computers" in `settings-home-copy.ts`). The release-note path is right; the docs page's "Settings -> Your computer" is shorthand. A code comment in `apps/desktop/src/components/assistant-ui/tool/user-device-badge.tsx` also says "Settings > Your computer", so both spellings exist in the repo.
- `hermes update --force` behavior on macOS/Linux and the Windows MSIX update times: taken from docs/release notes, not run.
- Nothing in this sheet was tested by running Hermes v1.0.0.

---

## Course corrections (v0.21.7-era statement -> v1.0 statement)

1. "Hermes **profiles** are isolated agents." -> The docs now call them **agents** ("Agents were called profiles before"). The CLI is unchanged: `hermes profile ...`, `hermes -p <name>`. There is no `hermes agent` command. Use "agent (CLI: profile)" on first mention. [Section 1]
2. "**Bot Mode** is the Desktop feature that turns profiles into bots." -> It is the **Agents** view (roster of named teammates). "Bot Chat" (the permanent per-agent chat) and "Bot Screen" are still used; the Classic layout still has a "Bots" tab. [Section 1a]
3. "Desktop has Sessions/Bots tabs." -> The redesigned workspace is the default: a navigation rail (Chats, Agents, Connections, Capabilities, Library, Routines, Settings), machine-grouped agent sidebar, per-agent Overview/History/Settings. Classic is Settings -> Appearance. [Section 1b]
4. "Each profile runs its own gateway process." -> One multiplexing gateway per machine serves all agents (default since v0.22.0); each agent keeps its own tokens, allowlists, cron and sessions. [Section 1d]
5. "`hermes setup` offers Quick (Portal) / Full / Blank Slate." -> It asks one question: Free (`nous/welcome`, no account or key), Nous Portal, own key/subscription, Full, Blank Slate. [Section 2a]
6. "You need an API key or paid account to start." -> A free start exists (`nous/welcome`, once per OS user, interactive terminal only). [Section 2a]
7. "Start the gateway yourself / install a service manually." -> New installs and Desktop onboarding default to running Hermes in the background at login (opt out in setup or Settings -> System -> Startup); CI/Docker/Nix/non-interactive unchanged. Channels connect without a restart. [Section 2b]
8. "`hermes update` pulls the latest commit and restarts the gateway after a drain timeout." -> Official source installs follow stable releases (`--set-channel main` for bleeding edge); updates wait for in-flight work and restart when idle; `hermes update --force` stops everything at once. [Section 2c]
9. "Hermes Desktop bundles Chromium." -> Not anymore; the first browser task downloads it (about 200 MB). [Section 6]
10. "To move to Hermes Cloud, rebuild your agent by hand." -> Settings -> Backup & Transfer, or `hermes cloud transfer` over SSH; bots arrive off, routines paused, Undo available. Cloud machines appear on Settings -> Machines after Nous sign-in. [Section 2e]
11. "Subagents stop at 250 iterations" (`delegation.max_iterations: 250`). -> Unlimited by default (`None`); set the key to cap. [Section 3b]
12. "A stopped or crashed subagent is lost." -> It can be continued (`delegate_task(action="continue", ...)`) and, with `delegation.auto_resume: true` (default false), resumed automatically. [Section 3b]
13. "Use `/heartbeat` for recurring in-session checks." -> `/heartbeat` and `/hb` are retired; use `/loop 10m <prompt> --later --forever`. Durable/unattended schedules remain `hermes cron` / Routines. [Section 3e]
14. "`/goal` is just a judge loop." -> It also supports deterministic quality gates (`/goal gate add <cmd>`, already in v0.21.7) and, new since then, `--freeze <path>` so the agent can't pass a gate by editing the checked files. [Section 3e]
15. "Scheduled jobs from Desktop post into your chat." -> Jobs created in a Desktop/Web chat deliver to the Inbox (unread badge; reply to continue). Desktop calls cron jobs "Routines"; CLI is still `hermes cron`. [Section 3d]
16. "Group chats run inside Desktop." -> Every new group chat runs on a gateway, survives Desktop closing, can seat agents from other machines, and can be edited after creation. Classic Desktop-run group chats are legacy. [Section 3c]
17. "You can run `/yolo` anywhere." -> On messaging platforms `/yolo` on needs a gateway admin and a private/per-user chat. Unattended turns (cron, webhook, Kanban wake) refuse `gh pr merge`, releases, `gh api` writes and pushes to main/master by default. [Section 4]
18. "A remote/cloud agent can only touch its own machine." -> With Execution on This Computer (off by default) it can run commands and edit files on the computer where Desktop is open (`device="user"`), per-action approval by default. [Section 4]
19. "Type `/reload-mcp` / `/reload-skills`." -> `/reload mcp` and `/reload skills`. `/mcp` now opens an interactive server/tool picker; `hermes mcp` alone does too. `hermes mcp serve` is `hermes mcp-serve` (plugin). [Section 5]
20. "Generic webhooks sign the body with `X-Webhook-Signature`." -> Use `X-Webhook-Signature-V2` + `X-Webhook-Timestamp` (HMAC of `<timestamp>.<body>`); the old header is rejected (HTTP 404 in code, even on loopback). Pin routes with `signature:`. [Section 6]
21. "Feishu, WeCom, DingTalk, Weixin, QQ Bot, Yuanbao are built-in platforms." -> Plugins now (`hermes plugins install feishu|weixin|qqbot|dingtalk|wecom|yuanbao`); migrated automatically for existing users. [Section 6]
22. "ByteRover / RetainDB are bundled memory providers." -> Plugins (`hermes plugins install byterover|retaindb`). Honcho, Mem0, Hindsight, Supermemory, OpenViking, Holographic already left core in v0.22.0. [Section 6]
23. "The dashboard (`hermes dashboard` / `hermes serve`) runs its own chats." -> By default they run in the agent's gateway (`dashboard.sessions: gateway`); `legacy` restores the old mode; both commands are deprecated in favor of the Webapp (`hermes webapp`) and Desktop. [Section 6]
24. "Prompt caching defaults to a 5-minute TTL." -> `prompt_caching.cache_ttl` defaults to `auto` (v0.23.3 onward): 5m start for interactive chats, moves to 1h after first expiry; machine-paced runs stay 5m; keep-alives and idle compaction; countdown in the status bar and `/usage`. [Section 7a]
25. "The plugin catalog has about 500-600 plugins and no tiers." -> 2,900+ entries in the release notes (2,972 yaml files measured); tiers official / verified / community; Verified = vendor-built (20 at v1.0.0); default plugins auto-install (Hermes Mobile connector). [Section 5]
26. "Browser tools are `browser_navigate`, `browser_click`..." -> Only `browser_exec` remains (removed in v0.23.0). [Section 6]
27. "Model lineup: Claude Fable 5.1 / Opus 5.5, GPT-6 Astra, Gemini 4 Argon" -> 1.0 adds Claude Fable 5.2 (and Mythos 5.2 per release notes), GPT-6.2 Astra/Sol (+ Pro), Gemini 4 Neon/Hydrogen/Carbon; default catalog model is `z-ai/glm-5.3`. [Section 7b]
28. "Old sessions are auto-pruned after 90 days by default." -> `sessions.auto_prune` defaults to **off** at v1.0.0 (it was on in v0.21.7); Hermes asks once when the disk is low. [Section 6]
29. "Hermes docs show how to run a one-person business with agents." -> They do not; the docs give agent-roster, Kanban and cost-strategy patterns only. Present business framing as the course's own. [Section 8]
