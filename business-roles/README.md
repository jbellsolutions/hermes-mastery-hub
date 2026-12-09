# Business Roles — index & how to use

This directory holds **13 role cards**. Each card is a self-contained definition of a business
function your Hermes agent can perform: mission, best uses, an honest integrations table,
mandatory approval gates, example prompts, KPIs, failure modes, and instructions to convert
the role into a real Hermes skill.

> **The core idea:** a "role" is just a skill your agent loads. Start every role as a **skill
> on one agent**. Only promote a role to its own **agent (CLI: profile) or container** (Control Room
> Level 2–3) when it genuinely needs isolated credentials, schedule, or memory. Most solo
> operators never need to leave one multi-skill agent.

## The 13 roles

| Role | Mission (one line) | External wiring burden |
|---|---|---|
| [operator](operator.md) | Run day-to-day: intake, triage, lead→payment, standups | Low (gateway + crm-lite native) |
| [email-reply](email-reply.md) | Triage inbox, draft thread-safe replies for approval | Med (email account) |
| [sales](sales.md) | Qualify leads, prep calls, draft proposals/follow-ups | Med (CRM + email) |
| [marketer](marketer.md) | Plan campaigns, draft content, run approved email/social | Med (ESP/social account) |
| [cold-email](cold-email.md) | Build lists, personalize sequences, approved send queue | High (email + verify + research) |
| [copywriter](copywriter.md) | Long-form brand/marketing copy (pages, ads, sequences) | Low (writing native) |
| [customer-success](customer-success.md) | Onboarding, check-ins, reviews, churn flags | Med (CRM + messaging) |
| [research-analyst](research-analyst.md) | Source-cited market/competitor/prospect research | Low–Med (browser native; rtrvr optional) |
| [media-buyer](media-buyer.md) | Ad strategy + analysis; live ads need external API | High (Ads API + real money) |
| [finance-ops](finance-ops.md) | Reconcile, summarize, track invoices, flag anomalies | Med (Stripe/QBO; not tax advice) |
| [automation-engineer](automation-engineer.md) | Turn workflows into skills; wire cron/webhooks/MCP | Low (mostly native) |
| [founder-chief-of-staff](founder-chief-of-staff.md) | Weekly review, prioritization, coordinated plans | Low (synthesis across roles) |
| [orchestrator](orchestrator.md) | Route tasks across a **team** of agents (Level 3+) | High (multi-agent setup) |

## Promoting a role to an "employee" (Hermes 1.0)

In Hermes 1.0 promoting a role card to its own agent is a few commands, not a container project:
`hermes profile create <role> --description "<one line>"` (Hermes 1.0 docs call profiles **agents**; the CLI keeps the old
word) → give it the role's SOUL and skills → its own bot token if it talks on a messaging platform → it appears in the
**Agents** view as a named teammate (permanent Bot Chat, Overview, History, Settings) and can take **kanban** cards from
an orchestrator, which routes by the agent's description. Give it **routines** (cron jobs) for its schedule; their results
land in the Inbox. A single multiplexed gateway per machine serves every agent, so there is nothing extra to run. Package
it with `../templates/profile-distribution/` to install it again for the next client. Unattended turns (cron, webhooks,
Kanban wakes) cannot merge, release or push to `main` unless you allow it, which keeps a promoted role's approval gates
intact. See `../reference/15-profiles-deep-dive.md` and `../reference/17-teams-and-orchestration.md`.

Add a **qa** agent early: an independent checker, on a different model from the workers, that reviews other agents'
"done" work catches the failures self-review misses.

## Mapping the 13 role cards to the 8-agent reference team

The course's reference one-person team lives in `../team/` (roster: `../team/ROSTER.md`). It is eight agents, each with one
job. The 13 role cards are the *playbooks*; the eight agents are the *employees* that carry them.

| Reference agent | Role cards it carries | Notes |
|---|---|---|
| `chief` — Chief of Staff | [operator](operator.md), [founder-chief-of-staff](founder-chief-of-staff.md), [orchestrator](orchestrator.md) | The only agent that talks to the owner by default; owns the Kanban board, the daily brief and the approval queue |
| `research` — Researcher | [research-analyst](research-analyst.md) | Source URL for every material claim |
| `growth` — Growth & Content | [marketer](marketer.md), [copywriter](copywriter.md), [media-buyer](media-buyer.md) | Drafts only; ad spend and publishing need the owner |
| `sales` — Sales & Outbound | [sales](sales.md), [cold-email](cold-email.md) | Every send, new sender and volume change needs the owner; QA reviews copy first |
| `inbox` — Inbox & Client Success | [email-reply](email-reply.md), [customer-success](customer-success.md) | Drafts only |
| `ops` — Ops & Finance | [finance-ops](finance-ops.md) | Never moves money; not tax or legal advice |
| `builder` — Builder | [automation-engineer](automation-engineer.md) | Skills, routines, MCP connections; deploys and merges need the owner |
| `qa` — QA & Verifier | none (a cross-cutting reviewer; see the Approval Gates sections of every card) | Different model from the worker; cannot edit what it reviews |

Start with `chief` + `qa` + the one specialist that removes your biggest pain, exactly as `../team/ROSTER.md` suggests.
This hub's recommended build order below still applies to the role *cards*; the agents are the later step of promoting
them.

## Which role to build first (recommended order)

1. **operator** — the foundation. Everything else plugs into it. Build this first, always.
2. **email-reply** *or* **sales** — pick the one that removes your biggest daily pain.
3. **marketer** and/or **cold-email** — turn on demand generation (cold-email has the most
   compliance burden — do it carefully).
4. **finance-ops** — once money is flowing, get visibility.
5. **customer-success** / **copywriter** / **research-analyst** — add as needed.
6. **automation-engineer** — once 2–3 workflows are proven manually, automate them.
7. **founder-chief-of-staff** — when you want a weekly strategic layer over the roles.
8. **orchestrator** — **last, and only** if you've genuinely grown into a multi-agent Control
   Room (`../reference/10-multi-agent-control-room.md`). A solo operator does not need it.

## The honest integrations caveat (applies to every role)

A role can only *do* something that touches the outside world if the account/API/MCP it needs
is **actually configured**, and every real-world side effect passes through an **approval
gate**. Hermes ships the reasoning, writing, CRM (crm-lite), scheduling (cron), and browser
natively — but sending email, charging cards, running ads, and posting to social all require
*you* to bring and wire the account. If it isn't wired, the honest answer is "you'll need to
wire X first," not a silent failure. See the wiring table on each card.

## Convert a role to a skill (quick reference)

1. Open `../templates/SKILL.md` (canonical Markdown + YAML format).
2. Set `name:`, write a "Use when …" `description` (this is the trigger), add `tags`.
3. Paste the role's Mission / Approval Gates / Example Prompts into the body.
4. Save to `~/.hermes/skills/business/<role>/SKILL.md`.
5. Run `/reload skills`, then test the trigger phrasing.
6. Patch the skill with any pitfall you hit running its first workflow.

Full teaching version: `../course/module-06-business-roles.md`.
