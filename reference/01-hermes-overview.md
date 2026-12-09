# 01 — What Hermes Agent Actually Is

*Source: official README (`NousResearch/hermes-agent`), docs landing page, installed `hermes-agent` skill v2.3.0.*

Hermes Agent is an open-source AI agent framework by **Nous Research**. It runs in your
terminal, a native desktop app, messaging platforms, and IDEs. It is in the same category
as Claude Code and OpenAI Codex — an autonomous, tool-calling task-execution agent — but
with a design center that is different in four ways that matter for this hub.

## The four things that make Hermes different

1. **Self-improving through skills.** When Hermes solves a complex problem, discovers a
   workflow, or gets corrected, it can persist that knowledge as a *skill* document that
   loads into future sessions. Skills accumulate, so the agent gets better at *your*
   specific tasks and environment over time. This is the single most important feature for
   the business use cases in this hub — your roles literally become skills the agent owns.

2. **Persistent memory across sessions.** It remembers who you are, your preferences,
   environment details, and lessons learned. Pluggable backends: the built-in memory plus provider plugins
   (Honcho, Mem0, Hindsight, Supermemory, ByteRover and others install from the plugin catalog).

3. **Multi-platform gateway.** The *same* agent runs on Telegram, Discord, Slack, WhatsApp,
   iMessage, Signal, Matrix, Teams, Email, SMS and more — with full tool access, not just
   chat. One gateway per machine serves every agent you run there. This is what let the Mom-n-Pop hackathon team run a real business over Telegram.

4. **Provider-agnostic.** Swap models/providers mid-workflow with `hermes model` — no code
   changes. 20+ providers (Nous Portal, OpenRouter, Anthropic, OpenAI, Google, DeepSeek,
   xAI, GLM/Z.AI, MiniMax, Kimi, local, and more). Credential pools rotate across keys.

## Surfaces (the same agent core, many front doors)

- **CLI / TUI** — `hermes` (interactive), `hermes --oneshot "..."` (one-shot)
- **Native desktop app** — `hermes desktop` (alias `hermes gui`). In 1.0 the redesigned Desktop is the default: a
  navigation rail (Chats, Agents, Connections, Capabilities, Library, Routines, Settings); classic layout is one switch
  away at Settings -> Appearance.
- **Webapp** — `hermes webapp` serves the same workspace from your own gateway (off by default). `hermes dashboard`
  still works but is deprecated in favor of the Webapp and Desktop.
- **Gateway** — `hermes gateway run` (messaging platforms)
- **ACP server** — `hermes acp` (VS Code / Zed / JetBrains)
- **OpenAI-compatible proxy** — `hermes proxy` (point Aider/Cline/Codex at your OAuth model)

## Where it runs

Terminal backends: **local, Docker, SSH, Modal, Daytona, Vercel Sandbox**, plus plugin backends (Singularity is a
plugin as of 1.0). Modal and
Daytona give serverless persistence — the environment hibernates when idle and wakes on
demand. Practical translation: you can run an always-on business agent on a $5 VPS, talk to
it from your phone over Telegram, and it keeps working while your laptop is closed.

## The mental model for this hub

> Hermes is not a chatbot you prompt. It is an **operator** you employ.
> You give it roles (skills), tools (toolsets + MCP), a place to live (a backend + gateway),
> a schedule (cron), event triggers (webhooks), and guardrails (approval gates). Then it
> runs your workflows — drafting work, asking for approval on anything with real-world
> side effects, and executing once you say go.

Everything else in `reference/` unpacks one piece of that model. Read them in order:

- `02-installation-and-setup.md` — get a working agent
- `03-configuration-and-profiles.md` — models, toolsets, agents (CLI: profiles), security toggles
- `04-skills-system.md` — the learning loop and how to author skills
- `05-memory-and-learning-loop.md` — memory, session search, curator
- `06-gateway-and-messaging.md` — run it on Telegram/Discord/Slack
- `07-webhooks.md` — event-driven agent runs
- `08-native-mcp.md` — connect external tool ecosystems
- `09-cron-and-durable-systems.md` — scheduling, delegation, kanban
- `10-multi-agent-control-room.md` — scale from one agent to a team
- `11-best-practices.md` — the operating doctrine
- `12-troubleshooting.md` — when things break

Then the 1.0-era files: `14` (July to October changes), `20-whats-new-in-1.0.md` (v0.21.7 to v1.0.0), `15` (agents),
`16` (deployment), `17` (teams), `18` (plugins and MCP), `19` (dos and don'ts).

## UNVERIFIED / out of scope

The "Hermes Agent Master Class" article series by Tony Simons on X is a real, referenced
resource (the public card confirms *"Part 9: Browser and Computer Use"*), but the article
body is behind an X login wall and was **not** readable when this hub was built. This hub
therefore does **not** reproduce or paraphrase its contents. Treat it as a recommended
external read, not a source this hub is derived from. See `../case-studies/03-master-class-series-study-guide.md`.
