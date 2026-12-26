# Changelog

## [Unreleased] — 2026-12-25 (what's new since 1.0: Hermes v1.0.1 → v1.1.1)

Small refresh, not a new course. Stable target `v1.1.1` @ `4f19896848` (2026-12-24); see `SOURCE_LOCK.md`.

**New reference**
- `reference/21-whats-new-since-1.0.md`: cited change list v1.0.0 → v1.1.1 (11 tags), changed defaults, advisories,
  unreleased signals on `main` (incl. the v1.1.1 delegation spend ceiling already removed again, `01d014afb4`).
- `reference/22-plugin-catalog-shortlist.md`: rated catalog shortlist for persistent agents (pins, tiers, red flags).
- `reference/23-x-and-community-signal.md`: maintainer posts on X, hackathon winners, open GitHub issue themes.
- `reference/24-architecture-internals.md`: how gateway, sessions, hooks, plugins, approvals, Kanban, rooms and Desktop fit.

**Fixes to existing files (now wrong for 1.1)**
- Docs and installers moved to `hermesagent.com` (README, SOURCES, course/README, day-01, refs 00, 02, 05, 06, 13, 16);
  Skills Hub page is now the Hermes Market; Termux uses the APT package, not `install.sh` (ref 02).
- `goals.max_turns` default is 250 since v1.0.4, not 20 (refs 09, 17, 19, 20).
- Plugins auto-update daily by default since v1.0.4 (`plugins.auto_apply: true`) (refs 18, 20).
- skills.sh and ClawHub refused as skill sources since v1.1.0 (refs 04, 13).
- Ref 18: Python Plugin SDK (beta), Desktop Plugin SDK, dashboard SDK deprecated, internal imports removed in v1.3.0.
- `approvals.tools` per-tool policy added (refs 16, 19).
- Execution on This Computer is a per-agent ask-once card since v1.1.0, not Off/Ask/Always (refs 16, 17, course day 13).
- `maintenance/WEEKLY_UPDATE_CHECK.md`: last checked v1.1.1; docs path `apps/docs/content/en`; canary/rc tags use the
  prefix form `canary.<stamp>-vX.Y.Z` since 2026-12-10; extra load-bearing facts to re-check.
- `SOURCE_LOCK.md`, `SOURCES.md`, `README.md`: new pins and links.

## v3.0.0 — 2026-12-09 (targets Hermes Agent v1.0.0 "Olympus")

Refresh from Hermes v0.21.7 (2026-10-12) to v1.0.0 (2026-12-08), the first release out of beta: v0.22.0–v0.22.7,
v0.23.0–v0.23.6 and v1.0.0. The course and the team were rebuilt; every other folder was swept for 1.0 accuracy.

**New course: 14 days, with a 7-day fast path** (`course/README.md`, `day-01` … `day-14`)
- Replaces the 12 modules, the weekend roadmap and the 30-lesson daily track (all still in git history at v2.0.0).
- Every day is Learn → Do → Check → Artifact and builds one piece of the team.

**New: the one-person business team** (`team/`)
- Eight agents (`chief`, `research`, `growth`, `sales`, `inbox`, `ops`, `builder`, `qa`) with roster, approval matrix,
  model tiers, workflows as Kanban card chains, and a connections map.
- One installable distribution per agent (`hermes_requires: ">=1.0.0"`), shipped routines that arrive paused,
  shared starter skills (`business-brief`, `team-operating-rules`) and `team/install.sh` (`--only`, `--prefix`,
  `--dry-run`).
- Maps the earlier 13 role cards and earlier team builds (orchestrator / Head of Ops / Scout / Builder / Reviewer)
  onto the eight agents.

**New reference:** `reference/20-whats-new-in-1.0.md`: a cited v0.21.7 → v1.0.0 change list, 29 course corrections,
the default-value diff, and the places where release notes and code disagree.

**Corrections across the hub (highlights)**
- Profiles are now called **agents** in the docs and apps. The CLI is unchanged (`hermes profile`, `hermes -p`).
  Reference 15 is now "Agents Deep Dive (CLI: profiles)".
- Setup asks one question (free `nous/welcome` start); new installs start at login; updates restart when idle;
  `hermes update --force`.
- `/reload-skills` and `/reload-mcp` → `/reload skills` and `/reload mcp`; `/heartbeat` → `/loop … --later --forever`;
  `/mcp` is an interactive picker; `hermes mcp serve` → `hermes mcp-serve`.
- Subagents have no step cap (`delegation.max_iterations` unset); crashed subagents can be continued, and
  `delegation.auto_resume` is opt-in.
- Routines deliver to the Inbox; group chats run on the gateway across machines; `hermes pause` / `resume`.
- Unattended turns refuse merges, releases, GitHub API writes and pushes to `main`. `/yolo` on messaging needs an
  admin and a private chat. Execution on This Computer is off by default.
- Generic webhooks need `X-Webhook-Signature-V2` + `X-Webhook-Timestamp` (V1 gets 404 in code).
- `prompt_caching.cache_ttl: auto`; `sessions.auto_prune` is now **off** by default; memory providers and six
  messaging platforms are plugins; Chromium downloads on first browser use; only `browser_exec` remains.

**Verified:** `team/install.sh` was run inside the official `nousresearch/hermes-agent:latest` image (Hermes Agent
v1.0.0): all eight agents installed with descriptions, Kanban enabled on `chief`, shared skills visible to every
agent, routines paused, re-runs idempotent, `--prefix` creates a separate team. Live model behavior was not tested
(no model keys in the sandbox).

## v2.0.0 — 2026-10-12 (targets Hermes Agent v0.21.7)

Refresh from Hermes v0.18.0 (July 1) to v0.21.7 (October 11): 19 upstream releases.

**New reference chapters**
- `reference/14-whats-new-since-july.md` — release timeline, wrong-now defaults, breaking config, Claude-specific notes
- `reference/15-profiles-deep-dive.md` — isolation table, commands, multiplexed gateway, distributions, cross-machine
- `reference/16-deployment-playbook.md` — targets matrix, VPS recipe, channels/update/rollback, security, ops, cost guardrails
- `reference/17-teams-and-orchestration.md` — delegation, kanban, Bot Mode, group chats, `hermes peer`, A2A, pod blueprint
- `reference/18-plugins-mcp-and-extension-map.md` — skill vs MCP vs plugin vs hook, plugin catalog, Tool Search
- `reference/19-edge-cases-dos-and-donts.md` — do/don't lists and a symptom → cause → fix table

**New course material**
- Modules 10 (profiles & deployment), 11 (teams & orchestration), 12 (security & ops)
- `course/daily-track.md` — 30 one-a-day lessons

**New templates and cards**
- `templates/profile-distribution/` — a ready-to-copy distribution (manifest, SOUL, config, .gitignore, cron)
- `personal-use-cases/always-on-personal-agent.md`
- `maintenance/WEEKLY_UPDATE_CHECK.md`

**Corrections to v1.0**
- `approvals.mode` default is `smart` (was documented as `manual`); unattended surfaces default to deny
- Delegation defaults: 10 concurrent children, 250 iterations, async by default
- `agent.max_turns` now defaults to unlimited
- Profile names allow hyphens and underscores (v1.0 said alphanumeric only)
- PyPI/Homebrew installs retired; Tirith scanner removed; curator 14/30 days
- One multiplexed gateway per machine replaces per-profile gateway services

## v1.0.0 — 2026-07-18 (targeted Hermes Agent v0.18.0)

Initial release: 14 reference docs, 9-module weekend course, 3 case studies, 13 business roles, 7 personal use
cases, 6 templates, 8 examples, agent-feed coach.
