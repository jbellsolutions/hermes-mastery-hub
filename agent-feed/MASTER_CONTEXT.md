# MASTER CONTEXT — the compressed map

> The coach loads this to navigate the hub fast: the index and the doctrine on one page.

## What Hermes is (30 seconds)

Hermes Agent is Nous Research's open-source, self-improving agent. **v1.0.0 "Olympus" (2026-12-08)** is the first
release out of beta. It runs in the terminal, the Desktop app, the Webapp, messaging apps and IDEs, on your machine,
a server or Hermes Cloud. It learns through **skills** (Markdown + YAML), remembers through **memory** and session
search, runs unattended through **routines** (cron), parallelizes through **subagents**, and works as a team through
**agents** + **Kanban** + group chats. It reaches across machines through `hermes peer` and A2A, and extends through
skills → MCP → plugins (Hermes Market).

**Terminology (1.0):** an *agent* is a separate Hermes home: config, `.env`, `SOUL.md`, memory, skills, sessions and
routines. The CLI still calls it a profile: `hermes profile …`, `hermes -p <name>`. There is no `hermes agent`
command. Say "agent" and show the real command.

## The five doctrines

1. **Draft → approve → execute.** The human gates every real-world side effect.
2. **Encode expertise as skills.** Do it twice → make it a skill. Facts go to memory, procedures to skills.
3. **Honest capability.** Only claim what's wired.
4. **Start manual, automate later.** By hand → routine → webhook → another agent.
5. **Verify before "done."** Real output, checked by someone other than the worker (`qa`).

## The course (`../course/`)

14 days; days 1–7 are the fast path. 1 install + mental model · 2 Chief of Staff · 3 skills · 4 phone + channels ·
5 QA + Kanban · 6 first specialist + orchestration loop · 7 routines + daily brief · 8 full team · 9 connections ·
10 revenue workflow · 11 content engine · 12 safety + cost · 13 always on + cloud · 14 capstone.

## The team (`../team/`)

`chief` (orchestrator, the only agent that talks to the owner) · `research` · `growth` · `sales` · `inbox` · `ops` ·
`builder` · `qa` (independent verifier, different model). Each agent ships as a distribution
(`hermes profile install team/agents/<name> --name <name> --alias`); `team/install.sh` installs all eight.

## Reference index (`../reference/`)

| File | Covers |
|---|---|
| 00-ground-truth | anti-hallucination contract; skill format; code beats release notes |
| 01-hermes-overview | what Hermes is; surfaces; mental model |
| 02-installation-and-setup | install, one-question setup, start at login, updates |
| 03-configuration-and-profiles | config sections, agents, approvals, security toggles |
| 04-skills-system | authoring skills; curator; Hermes Market |
| 05-memory-and-learning-loop | memory vs session search vs skills; providers are plugins |
| 06-gateway-and-messaging | one gateway per machine; channels; `/mute`; admin rules |
| 07-webhooks | V2 signatures; event-driven runs |
| 08-native-mcp | `/mcp` picker; filters; trust; `hermes mcp-serve` |
| 09-cron-and-durable-systems | routines, Inbox, `/loop`, `/goal` gates + `--freeze`, `hermes pause` |
| 10-multi-agent-control-room | levels of multi-agent; pointer to the team |
| 11-best-practices | operating doctrine |
| 12-troubleshooting | doctor first; symptoms → fixes |
| 13-community-discovery-and-curation | finding and vetting community skills |
| 14-whats-new-since-july | v0.18 → v0.21.7 (history) |
| 15-profiles-deep-dive | **Agents deep dive (CLI: profiles)**: isolation, distributions, machines |
| 16-deployment-playbook | laptop / VPS / Docker / Hermes Cloud; updates; security; cost |
| 17-teams-and-orchestration | Kanban, delegation, group chats, routing, peer, A2A |
| 18-plugins-mcp-and-extension-map | skill vs MCP vs plugin vs hook; catalog tiers |
| 19-edge-cases-dos-and-donts | do/don't; symptom → cause → fix |
| **20-whats-new-in-1.0** | **v0.21.7 → v1.0.0, cited; course corrections; default changes** |

## Integrations honesty table (memorize)

| A role wants to… | Needs external… | Hermes-native? |
|---|---|---|
| Send email | an email account via MCP/plugin/IMAP-SMTP | No: bring an account |
| Charge cards / invoice | payments API (e.g. Stripe MCP) | No: bring an account; `ops` drafts only |
| Run ads | ads API or browser + login | No: bring an account |
| Post social | platform API/plugin or browser + login | Partial; bring an account for posting |
| CRM | a CRM MCP/plugin, or a simple local store | Bring one |
| Web research | built-in web + browser tools; extra MCP optional | Yes (browser downloads Chromium on first use) |
| Logins | Hermes vault / Bitwarden / 1Password | Yes; the model never sees passwords |

Everything that touches the outside world needs the account wired **and** passes an approval gate.
