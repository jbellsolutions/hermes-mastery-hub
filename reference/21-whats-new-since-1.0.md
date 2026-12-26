# 21 — What's new since Hermes 1.0 (v1.0.0 → v1.1.1)

*Covers every stable tag from v1.0.0 "Olympus" (2026-12-08) to v1.1.1 (2026-12-24), plus a look at `main` up to
2026-12-25. For v0.21.7 → v1.0.0 see [`20-whats-new-in-1.0.md`](20-whats-new-in-1.0.md). Research date: 2026-12-25.*

## How to read the citations

- `[RNx.y.z]` = the GitHub release notes for that tag: `https://github.com/NousResearch/hermes-agent/releases/tag/vX.Y.Z`
  (read 2026-12-25 with `gh release view`). `[RN1.1.0 §Security]` points at a section of those notes.
- `[src: path]` = a file in `NousResearch/hermes-agent` at tag **v1.1.1** (`4f19896848cf7d09d934ec99c12f1c2e6c7de6ec`).
  `[old: path]` = the same file at **v1.0.0** (`2e0157dd930767521e3f9ed1a7f61a7b59a0576d`).
- Docs live in `apps/docs/content/en/**` since the docs moved to Fumadocs (see 1 below). Before v1.0.1 they lived in
  `website/docs/**`.
- `#NNNNNN` is a PR number in that repo. **INFERRED** marks anything not stated verbatim in a cited source. Where release
  notes and code disagree, the code wins.

## Read this first: the ten things that changed

1. **Eleven stable tags in 16 days.** v1.0.1 → v1.0.8 were roll-up patches with short notes; **v1.1.0 "The Marquee
   Release"** (2026-12-23) documents all of them; v1.1.1 (2026-12-24) fixes mobile sign-in. [RN1.0.1 … RN1.1.1]
2. **Hermes Mobile shipped** (iOS and Android, announced 2026-12-16). It talks to *your* gateway's Webapp listener
   (port 9120) through Tailscale Serve or Cloudflare Tunnel, with Nous Portal OAuth and an official connector plugin
   for push. [src: apps/docs/content/en/user-guide/mobile.md; RN1.0.6; RN1.1.1]
3. **Per-tool permissions: `approvals.tools`.** allow / ask / deny for any tool (messages, file writes, browser, MCP),
   down to one argument, e.g. `"send_message(target=discord:*)": deny`. Strictest rule wins. `hermes approvals test`
   previews. `/approvals preapproved` runs a chat on already-approved actions only. [RN1.1.0 §Security;
   src: apps/docs/content/en/user-guide/security.md "Per-Tool Approval Policy"]
4. **`/goal` budget went from 20 to 250 turns** (`goals.max_turns`). Set a cap on unattended agents.
   [src: hermes_cli/config_defaults.py `goals.max_turns: 250`; old: same file `max_turns: 20`; RN1.1.0 §Upgrade notes]
5. **Hermes now suggests scheduled jobs on its own** (`cron.proactive: true`), but nothing is saved until you approve
   the card. [src: hermes_cli/config_defaults.py `cron.proactive`; RN1.1.0 §Cron]
6. **Plugins auto-update daily by default** (`plugins.auto_apply: true`); updates that need new permissions wait for
   you, except official plugins already in use. Opt out with `hermes plugins auto-update off`.
   [src: hermes_cli/config_defaults.py `plugins.auto_apply`; RN1.1.0 §Plugins and memory]
7. **Python Plugin SDK (beta), `hermes_sdk` 0.1.0-beta.** One decorator makes a tool; same package covers hooks,
   middleware, commands, platforms, providers; `TestHost` runs plugins offline. `register(ctx)` is deprecated for new
   Python plugins (no removal date). [RN1.1.0 §Python plugin SDK; src: apps/docs/content/en/developer-guide/plugins/sdk-guide.md]
8. **skills.sh and ClawHub are gone as skill sources**, and a revoked-skills list now blocks named skills even if
   installed (`--force` does not override). Install from GitHub: `hermes skills install owner/repo/path`.
   [RN1.1.0 §You may need to act; src: apps/docs/content/en/user-guide/features/skills.md]
9. **Secrets no longer reach terminal commands.** Hermes, plugin and MCP-header secrets are stripped from commands the
   agent runs; allow one with `terminal.env_passthrough`. `hermes proxy` needs its own token. [RN1.1.0 §You may need to act]
10. **The docs moved to `hermesagent.com`** (old host redirects; installers still served from both). The docs app
    moved from Docusaurus `website/docs` to Fumadocs `apps/docs`. [src: apps/docs/content/en/getting-started/official-domains.md;
    RN1.0.1 "a docs site rebuilt on Fumadocs and Next.js"; live page fetched 2026-12-25]

## 1. Release timeline

| Tag | Date (published, UTC) | Commit | What the notes headline |
|---|---|---|---|
| v1.0.0 "Olympus" | 2026-12-08 | `2e0157dd93` | Out of beta (covered in ref 20) |
| v1.0.1 | 2026-12-11 | `1432f26bd6` | ~311 PRs roll-up; fixes **GHSA-jhq9-2fj9-wjvq** (High, dashboard git-review routes accepted option-shaped revisions → file overwrite); docs rebuilt on Fumadocs; `gateway.api_port`; Stable/Canary/Main channel picker for the Webapp [RN1.0.1] |
| v1.0.2 | 2026-12-11 | `750c82d8c6` | Ships the desktop builds v1.0.1 left out (macOS, Windows x64/arm64, Linux AppImages); `hermes import` restores memory-provider files only under declared paths [RN1.0.2] |
| v1.0.3 | 2026-12-12 | `0d1146454c` | ~372 PRs; Windows Store-style app on v1.0.0–1.0.2 must end the gateway (`python.exe`) to update (error 0x80073D02); Gemini Transcribe 1, ElevenLabs Realtime and Grok live voice, goals that resume themselves, compaction summary prepared ahead [RN1.0.3] |
| v1.0.4 | 2026-12-14 | `3158e0779a` | ~146 PRs; plugin auto-update on by default; remote execution on this computer as plain On/Off; config writes under a cross-process lock; `security.require_https_downloads` [RN1.0.4] |
| v1.0.5 | 2026-12-16 | `e84079c395` | 358 PRs; named SSH machines as agent devices and `hermes machines`; plugins can keep skill edits out of background reviews [RN1.0.5] |
| v1.0.6 | 2026-12-16 | `bfc3c81caa` | Mobile push on Hermes Cloud/Team Gateway fixed (#171223); crash-recovery notice in Desktop [RN1.0.6] |
| v1.0.7 | 2026-12-18 | `364f658202` | 148 PRs; next-prompt ghost text in Desktop; Inkling 2 Mini local runtime; plugins can call Nous Portal through a credentialed request [RN1.0.7] |
| v1.0.8 | 2026-12-20 | `a6a705983d` | 416 PRs; share projects across agents; cron `--jitter-seconds`; webhook batching; shell hooks can wake idle sessions; copy agents to a Cloud machine alongside existing ones [RN1.0.8] |
| **v1.1.0 "The Marquee Release"** | 2026-12-23 | `064c0c9df2` | ~9,880 commits / ~2,250 PRs / ~810 issues since v1.0.0; video direction, Plugin SDK beta, faster computer use, live Voice Chat, background compaction, offline-wait, per-tool approvals, skills.sh/ClawHub removal [RN1.1.0] |
| v1.1.1 | 2026-12-24 | `4f19896848` | Fixes Hermes Mobile sign-in against a v1.1.0 gateway (#175946); 45 PRs incl. **subagent fan-outs in a rolling window with a spend ceiling**, choice of browser profile for real-profile browsing, prompt-cache-miss explainer view [RN1.1.1] |

Every release since v1.0.2 also publishes desktop installers from `hermes-assets.nousresearch.com` and the
`nousresearch/hermes-agent:stable` Docker tag [RN1.0.2 … RN1.1.1 §Updating]. Release notes list CI legs that were
waived at publish (mostly Desktop E2E shards) [RN1.0.2 … RN1.1.0 notes]; treat a fresh patch as "accepted with known
flaky tests", not "all green".

**Tag scheme (unchanged since ref 20):** stable `vX.Y.Z`; candidates `rc.N-vX.Y.Z`; nightly canaries
`canary.<UTC stamp>-vX.Y.Z` (`git tag -l` on the checkout, 2026-12-25). Note the canary tag format is now
`canary.<stamp>-vX.Y.Z` (prefix), not the `vX.Y.Z+canary.<stamp>` suffix form the hub's weekly check assumed.

## 2. Changed defaults (v1.0.0 → v1.1.1)

All from `hermes_cli/config_defaults.py` at the two tags (`git diff v1.0.0 v1.1.1 -- hermes_cli/config_defaults.py`).
`_config_version` went 57 → 61.

| Key | v1.0.0 | v1.1.1 | Why it matters |
|---|---|---|---|
| `goals.max_turns` | 20 | **250** | `/goal` can spend 12x longer before auto-pause. Set it for unattended agents. |
| `cron.proactive` | (absent) | **true** | Hermes proposes routines; you approve each card. `false` stops it. |
| `plugins.auto_apply` | false | **true** | Daily unattended plugin updates (consent-needing ones skipped). |
| `display.prompt_suggestions` | (absent) | **true** | One extra model request per suggestion (reuses prompt cache; skipped on local servers). |
| `compression.prepare_ahead` | false | **true** | Background compaction summary; ~0.1 s compaction when ready [RN1.1.0]. |
| `compression.codex_responses_native` | false | **"auto"** | Codex sign-ins compact on OpenAI's side. |
| `lsp.enabled` / `lsp.install_strategy` | true / auto | **false / manual** | A saved `lsp.enabled: true` is reset once [RN1.1.0 §Changed defaults]. |
| `agent.offline_wait_minutes` | (absent) | **360** | A dropped network pauses the turn for up to 6 h instead of failing it. |
| `delegation.max_tasks_per_call` / `max_cost_usd_per_call` | (absent) | **0 / 0** | New in v1.1.1: queue large fan-outs in a rolling window and cap their USD cost (0 = off). **Already removed again on `main`** (`01d014afb4`, 2026-12-25): do not build on them. |
| `approvals.tools` | (absent) | **{}** | Per-tool allow/ask/deny map; no rules by default. |
| `approvals.shared_chat_always` | (absent) | true | Set `false` to drop **Always** from shared-chat approvals. |
| `privacy.private_account_usage` | (absent) | false | Keep account usage private in shared chats. |
| `webapp.isolate_listener` | (absent) | false | Linux opt-in: run the Webapp listener separately. |
| `gateway.api_port` | (absent) | 0 | Pin the private loopback port for native/SSH clients. |
| `worktree_min_free_gb` | (absent) | 2 | New worktrees refused when the disk is nearly full. |
| `security.require_https_downloads` | (absent) | false | `true` refuses a plain-http npm mirror. |
| `model_catalog.url` | `hermes-agent.nousresearch.com/docs/api/model-catalog.json` | `hermes-assets.nousresearch.com/api/model-catalog.json` | Catalog moved off the docs host. |
| `display.file_mutation_verifier` | true | **removed** | [RN1.1.0 §Smaller changes] |
| `stt` default | paid key if present | free Nous transcription when signed in, else local Whisper | Set `stt.provider` to keep a paid transcriber [RN1.1.0]. |

**Unchanged load-bearing defaults** (re-checked at v1.1.1): `approvals.mode: smart`, `cron_mode` /
`single_query_mode` / `unattended_mode: deny`, `agent.max_turns: null`, `delegation.max_iterations: null`,
`delegation.max_concurrent_children: 10`, `delegation.max_spawn_depth: 1`, `sessions.auto_prune: false`,
`curator` 14/30 days with `consolidate: false`, `prompt_caching.cache_ttl: auto`, `gateway.multiplex_profiles: true`,
`memory.write_approval: false`, `cron.allow_agent_scheduling: false`, `telemetry.shared_metrics.enabled: false`.
[src: hermes_cli/config_defaults.py]

## 3. Agent loop, context and reliability

- **Offline wait:** a turn shows "Waiting for network" and continues the same request when the connection returns, up
  to 6 h; Esc stops; `agent.offline_wait_minutes: 0` disables. (#170408, #170737) [RN1.1.0 §Agent Loop]
- **Background compaction:** the next summary is written ahead of time; `/compress` reuses it; survives Stop and reopen.
  `compression.context_hard_ceiling_seconds` (off) caps waits on slow local models. (#168687, #168742) [RN1.1.0]
- **Long input arrives whole:** webhook, hook, cron and Kanban text up to 100,000 characters; bot-to-bot messages up to
  100,000 (was 16,000). Runs that were cut before now use more tokens. (#175152) [RN1.1.0]
- **Interrupted tools are not silently repeated:** after a crash the agent is told what never ran and what may have
  acted. (#170006 and others) [RN1.1.0]
- **Provider outages:** Cloudflare 502 retried in under a second; longer outages share one 1-hour retry budget that
  survives restarts. Fallbacks now trigger when the main provider cannot start. [RN1.1.0]
- **Agent commands run at lower CPU priority** on Linux/macOS so chats stay responsive during builds. (#175148)
- **Full-disk protection:** 16 MB reserve, `hermes worktree prune --emergency`. (#163253)
- **`hermes update --check-state-compat`:** refuses an update whose new version cannot read your sessions (git and
  Windows ZIP installs; not desktop bundles yet). (#173412) [RN1.1.0 §Install]

## 4. Goals, loops, cron, webhooks, Kanban

- `/goal` gets 250 turns, `/goal continue [N]`, `/goal draft <text>` (structured completion contract), `/goal show`,
  `/goal wait <pid>` / `unwait`; a goal waiting on you resumes when your reply clears the blocker; the classic CLI
  re-checks outside conditions at ~2, 5 and 10 minutes. Judge verdicts now include `wait`, `needs_user`,
  `needs_external`, `blocked`. [src: apps/docs/content/en/user-guide/features/goals.md; reference/slash-commands.md; RN1.1.0]
- **Stop means stop:** Stop on a `/goal` ends it; `/stop` cancels pending confirmations; a stopped turn stays stopped
  after a restart. [RN1.1.0 §Messaging gateway]
- Cron: proactive suggestions (each job its own approval card when it posts elsewhere or runs scripts),
  `--jitter-seconds N`, `hermes cron resume ID --at <ISO>` / `--run-now`, quiet monitors leave no empty session,
  `hermes cron runs` separates refused from maybe-delivered messages. [RN1.1.0 §Cron; src: user-guide/features/cron.md]
- Webhooks: `--cron-job JOB --batch-window 30` hands a burst of distinct events to one run (crash loses waiting events);
  `hermes webhook pending|flush <name>`; idempotent `delivery_id` with replay receipts. [RN1.1.0; src: user-guide/messaging/webhooks.mdx]
- Kanban: Desktop edits respect worker limits, boards can use any agent's projects, comments carry your name, workers no
  longer die after their first turn (#167462), PR **completion contracts** (`--completion-contract OWNER/REPO`) gate
  completion on required checks. [RN1.1.0; src: user-guide/features/kanban.md "PR completion contracts"]

## 5. Delegation and subagents

- **Named delegation routes** can carry standing instructions and a tool cap (caps can only remove tools), e.g. a
  read-only scout. (#163290) [RN1.1.0 §Tools & Delegation]
- **Checks a subagent ran are recorded** so the parent trusts them instead of re-running (parent's post-return time 0.32x
  in 64 live trials). (#174306)
- **Worktree isolation follow-ups** restore the subagent's own copy. (#175014)
- **Rolling window + spend ceiling (v1.1.1):** `delegation.max_tasks_per_call` queues more tasks than the concurrency
  limit; `delegation.max_cost_usd_per_call` stops queued starts past a USD ceiling. [RN1.1.1; src: hermes_cli/config_defaults.py]
  **Removed on `main` one day later** (commit `01d014afb4525ede36cb2043d2de82342c75236d`, 2026-12-25, "refactor(delegation):
  remove queued fan-outs and the spend ceiling"): the commit says the ceiling counted unknown-price and subscription
  routes as $0 so it "could silently never trigger", and `max_concurrent_children` is again the hard limit (a longer
  list is refused). Expect both keys to be gone in v1.2.0; keep using `max_concurrent_children` and a cost plugin.
- Docs also describe `delegation.subagent_auto_approve`, `delegation.worktree_isolation`, `fail_fast` groups and an
  `effect_fence` that refuses tools. [src: apps/docs/content/en/user-guide/features/delegation.md]

## 6. Security and approvals

- `approvals.tools` (per-tool allow/ask/deny with argument globs; strictest wins), `hermes approvals test`,
  `/approvals preapproved` (classic CLI + messaging only; not TUI/Desktop yet). (#173731, #173749, #173705) [RN1.1.0]
- Shared chats: approval cards say who can answer and why; opt-ins `approvals.shared_chat_always: false`,
  `group_sessions.recall_scope: sender`, `privacy.private_account_usage`. [RN1.1.0]
- More actions ask first: `browser_exec` from messaging/API, shutting down a remote machine over SSH; unreadable deny
  rules now block; removing an **Always allow** takes effect in open chats. [RN1.1.0]
- Secrets kept out of terminal commands; keys never sent to another provider's address or across a redirect;
  `hermes proxy` requires its token (`HERMES_PROXY_TOKEN` / `~/.hermes/proxy_token`). [RN1.1.0; src: user-guide/features/subscription-proxy.md]
- Dashboard no longer puts its session token in a page and opens through a one-use link (`dashboard.public_url` behind a
  host-rewriting proxy); Docker no longer mounts your home folder as the workspace; imported profiles need hooks and
  plugin grants re-approved. [RN1.1.0]
- Advisories published around this window (from `gh api repos/NousResearch/hermes-agent/security-advisories`, 2026-12-25):
  **GHSA-jhq9-2fj9-wjvq** (High, 2026-12-16, fixed in v1.0.1), **GHSA-rfch-f32v-386j** (Medium, 2026-12-07, plugin
  enable-gate bypass via `--no-enable`), **GHSA-8hwc-9vw4-p6q9** (High, 2026-12-02, any allowed chat user could run host
  shell commands through `/goal gate add`), **GHSA-p22p-9ph6-gmrh** (High, 2026-11-19, Bot Desktop screen env file).
  The advisories' `patched_versions` fields are 1.0.1, 0.23.4, 0.21.1 and 0.23.2 respectively, so any install on
  ≥ v1.0.1 is patched for all four. Note the publish date is often *after* the fix shipped (GHSA-8hwc was patched in
  0.21.1 but published 2026-12-02).
- **Skill supply chain:** skills.sh and ClawHub refused for search/install/update; revoked-skills list
  (`~/.hermes/cache/revoked-skills.json`); `hermes skills install --yes` needs `--force` to replace a local skill the Hub
  does not manage; Hermes Market shows a skill's instructions, files and source before install. [RN1.1.0; src: user-guide/features/skills.md]

## 7. Machines, Cloud, Mobile

- `hermes machines add devbox user@host` saves an SSH machine the agent can run commands on from the same chat
  (agent access allowed unless `--no-agent`; older saved SSH connections stay off until `hermes machines allow NAME`).
  (#169734) [RN1.1.0 §Machines; src: hermes_cli/subcommands/machines.py]
- **Remote agents ask once before using your computer:** per-agent Allow/Don't allow card replaces the machine-wide
  Off / Ask / Always setting; an earlier machine-wide choice is not carried over. (#172397) [RN1.1.0]
- **Cloud transfer adds agents side by side** (chats, files, saved keys); provider sign-ins stay behind, bots arrive off,
  schedules paused; `--replace` restores old behaviour; `hermes cloud undo`. (#172699) [RN1.1.0; src: user-guide/backup-and-transfer.md]
- **Hermes Mobile:** connect over Tailscale Serve (recommended) or Cloudflare Tunnel to `127.0.0.1:9120`; never
  port-forward 9120 without TLS; the official `hermes-mobile-app-connector` plugin (installed by default on update unless
  `security.allow_lazy_installs` is off) does pairing, end-to-end encrypted push previews and a `mobile_device` toolset
  (Calendar, Reminders, Health, Contacts, location, alarms, timers). [src: user-guide/mobile.md; plugin-catalog/hermes-mobile-app-connector.yaml]
- v1.1.1: mobile apps against a v1.1.0 gateway failed sign-in (Android) or stalled after token expiry (iOS); updating the
  gateway fixes it, no app update needed. [RN1.1.1]

## 8. Voice, media, models

- Voice Chat on GPT-Live, Grok Voice, Gemini Live, ElevenLabs Realtime; first words 1.2–2.2 s (was 8.8–12.5 s); steer,
  cancel and answer approvals by voice. New installs pick a live voice automatically; existing installs opt in at
  Settings → Voice. [RN1.1.0 §Voice]
- Video generation (off by default): FAL picker 21 → 49 models, reference images/clips/audio, edits, extensions,
  storyboards, talking avatars (Infinitalk). Needs a paid Nous subscription or your own `FAL_KEY`. Unknown model names now
  error instead of billing a different model. [RN1.1.0 §Video]
- Models: Claude Opus 5.6 / Sonnet 5.6, GPT-6.3 Astra (native audio/video input, Persistent reasoning), Gemini Helium,
  DeepSeek V4.1 Flash; Opus/Sonnet 5.5 leave the OpenRouter and Portal pickers (names still work typed). Retired xAI main
  models: `hermes migrate xai --apply`. [RN1.1.0 §Providers]
- Computer use plans up to 16 inputs per model call, waits for named controls, re-checks controls before clicking; Mac
  no longer needs a separate `CuaDriver.app`. [RN1.1.0 §Computer use]

## 9. MCP, connectors, plugins, skills

- Hermes can install/check/update/turn off/remove MCP servers from chat behind an approval card. (#166735)
- Connected apps per agent: `hermes -p AGENT connectors disable gmail`; `hermes connectors call APP TOOL` prints one
  read-only JSON result with no model. (#169703, #174753) [RN1.1.0 §MCP]
- Plugin catalog 2,972 → 3,333 entries at v1.1.0 (3,334 at v1.1.1); Verified vendors 20 → 23. Every entry's file must
  match its name. [RN1.1.0 §Plugin Catalog; `ls plugin-catalog/*.yaml` at v1.1.1 = 3,335 files incl. `removed.yaml`]
- Plugins: per-profile settings and storage, `ctx.media`, subagent watching, honour `hermes pause`, keep background
  reviews from editing skills; Desktop plugins get `useChatOverlay()`, `@hermes/plugin-sdk/status`, embedded sites with
  their own storage. Old internal imports such as `hermes_state` work through v1.2 and go in **v1.3.0**. [RN1.1.0]
- Large skills load whole (previously ~1,500 characters); plugin skills are listed; your files in a built-in skill's
  `references/` no longer block updates. Google Workspace is an optional skill on new installs
  (`hermes skills install official/productivity/google-workspace`). [RN1.1.0 §Skills]

## 10. Desktop and Webapp

Ghost-text next prompt (Tab), past-prompt autocomplete, reply-to-message, three sidebar densities, custom accent,
notifications tray with a Mobile QR code, one Settings › Models page, Hermes Market skill preview, "Save paused" for
routines, crash-recovery notice, debug share sent privately to Nous (no public paste), per-chat Browser pages, big speed
work (70-agent sidebar click 365 → ~70 ms). [RN1.1.0 §Desktop App and Webapp]

**The web dashboard is deprecated and slated for removal.** New UI extensions should target the Desktop Plugin SDK
(`@hermes/plugin-sdk`, `$HERMES_HOME/desktop-plugins/<id>/plugin.js`), which works in Desktop and the Webapp.
[src: apps/docs/content/en/user-guide/features/extending-the-dashboard.md (warning block);
apps/docs/content/en/developer-guide/desktop-plugin-sdk.md]

## 11. New docs pages worth reading (v1.0.0 → v1.1.1)

`getting-started/first-week.md`, `getting-started/memory-explained.md` (MEMORY.md 2,200 chars / USER.md 1,375 chars,
write approval, when a save reaches the prompt), `getting-started/official-domains.md`, `user-guide/mobile.md`,
`reference/advanced-settings.md`, `developer-guide/plugins/sdk-guide.md` + `developer-guide/plugins/sdk/*` (16 pages),
`developer-guide/skill-catalog-provider.md`, `developer-guide/desktop-rig.md`. (Inventory: `find apps/docs/content/en
-name '*.md*'` = 464 pages at v1.1.1 vs 440 under `website/docs` at v1.0.0.)

## 12. On `main` after v1.1.1 (not released; 283 commits to 2026-12-25)

Signals only (commit subjects from `git log v1.1.1..origin/main`, fetched 2026-12-25): a **"Hermes Light"** desktop
package published on canaries with self-update; a single "follow-through" prompt block replacing tool-use enforcement
(also for Claude); session_search listing later prompts the first match misses; open chats told what changed in saved
memory; cron offering to repeat a finished task on a schedule; browser listing a page with refs and click/fill by ref. **Delegation fan-out queue and
spend ceiling (new in v1.1.1) removed again** (`01d014afb4`, see section 5).
v1.1.1's notes say the next curated notes ship with **v1.2.0**. Treat all of this as unreleased.

## 13. Course corrections this triggered in the hub

Logged in `CHANGELOG.md` (Unreleased). The main ones: docs URLs and the installer one-liner now use `hermesagent.com`;
the weekly check reads `apps/docs/content/en` and the new canary tag shape; `/goal` default budget 250; the dashboard
is deprecated in favour of the Desktop Plugin SDK; skills.sh/ClawHub sources removed; plugin auto-update and proactive
cron suggestions are on by default; `approvals.tools` added to the security chapter.
