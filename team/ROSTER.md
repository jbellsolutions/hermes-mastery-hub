# The One-Person Business Team — roster

Eight agents, one owner. Each agent is a Hermes profile; in the 1.0 Desktop and Webapp each one shows up as an
**Agent** on the Agents page, with its own Overview, History and Settings.

The owner talks to one agent, the **Chief of Staff**. The Chief turns requests into Kanban cards, the specialists work
the cards, **QA** checks anything that leaves the building, and the Chief reports back through one daily brief and one
approval queue.

| # | Agent (profile name) | One job | Model tier | Talks to the owner? |
|---|---|---|---|---|
| 1 | `chief` — Chief of Staff | Turn the owner's goals into cards, route them, chase them, report once a day | Strong | **Yes — the only one by default** |
| 2 | `research` — Researcher | Source-cited research on markets, prospects, competitors and tools | Mid | No |
| 3 | `growth` — Growth & Content | Positioning, content calendar, posts, newsletters, landing-page and ad copy | Strong for copy | No |
| 4 | `sales` — Sales & Outbound | Lead lists, personalized sequences, follow-ups, call prep, proposals | Mid | No |
| 5 | `inbox` — Inbox & Client Success | Triage email, draft thread-safe replies, onboard and check in with clients | Mid | No |
| 6 | `ops` — Ops & Finance | Invoices, payments, reconciliation, the weekly scorecard, renewals | Mid | No |
| 7 | `builder` — Builder | Turn repeated work into skills, routines, MCP connections, scripts | Strong for code | No |
| 8 | `qa` — QA & Verifier | Independently check every "done" claim and every outbound draft | **Different model from the worker** | Only to escalate |

**Why eight?** Each agent maps to a function a solo founder otherwise does personally. Fewer than this and one agent
holds two unrelated credential sets; more and the Chief spends its turns routing instead of finishing. Start with
`chief` + `qa` + the one specialist that removes your biggest pain, and add the rest as the course reaches them.

## What each agent owns

### 1. `chief` — Chief of Staff (orchestrator)
- **Owns:** the Kanban board, the daily brief, the weekly review, the owner's approval queue.
- **Does:** splits a goal into cards, assigns each to the agent whose description fits, links dependencies, stamps
  shared decisions into every card body, wakes on card completion or block, and escalates only real decisions.
- **Never:** does specialist work itself when a specialist exists, or approves its own team's outbound.
- **KPIs:** cards closed per week, blocked-card age, number of owner interruptions (lower is better).

### 2. `research` — Researcher
- **Owns:** prospect and account research, competitor teardowns, tool evaluations, fact checks for other agents.
- **Rule:** a source URL for every material claim; "not found" beats a guess.
- **KPIs:** verified records per card, rework rate.

### 3. `growth` — Growth & Content
- **Owns:** offer and positioning notes, content calendar, drafts for posts, newsletters, pages and ads.
- **Gate:** nothing is published or scheduled without owner approval.
- **KPIs:** drafts approved without edits, content shipped per week.

### 4. `sales` — Sales & Outbound
- **Owns:** list building (with `research`), personalized sequences, follow-ups, call prep, proposals.
- **Gate:** every send, every new sender and every volume change needs the owner's yes; QA reviews copy first.
- **KPIs:** positive replies, calls booked, proposal-to-close.

### 5. `inbox` — Inbox & Client Success
- **Owns:** inbox triage, reply drafts, onboarding checklists, client check-ins, review requests, churn flags.
- **Gate:** drafts only; the owner (or an explicit standing rule) approves each send.
- **KPIs:** time-to-first-draft, inbox zero days, at-risk clients flagged early.

### 6. `ops` — Ops & Finance
- **Owns:** invoices and payment links (drafted), reconciliation, the weekly numbers scorecard, renewals calendar.
- **Gate:** never moves money; never changes billing; not tax or legal advice.
- **KPIs:** days sales outstanding, scorecard on time, anomalies caught.

### 7. `builder` — Builder
- **Owns:** skills, routines (scheduled jobs), MCP connections, plugins, small scripts and integrations.
- **Gate:** builds and tests in its own workspace; deploys, merges and production changes need the owner. Hermes 1.0
  already refuses merges, releases and pushes to `main` in turns nobody is watching.
- **KPIs:** owner hours saved per week, tests passing, escaped defects.

### 8. `qa` — QA & Verifier
- **Owns:** the review lane. Re-runs the check behind every "done", reads outbound drafts for accuracy, compliance and
  tone, and looks for faked evidence (stub tests, mock data counted as real).
- **Rule:** runs on a different model from the agent it checks, read-only where possible, and cannot edit the work it
  reviews.
- **KPIs:** real issues caught, false passes found later (should be zero).

## Approval matrix (the same for every agent)

| Action | Who can do it |
|---|---|
| Read, research, draft, test in own workspace | Any agent |
| Create or move Kanban cards | `chief`; specialists only on their own cards |
| Send email/DM, post, publish, schedule content | **Owner approves each one** (or a written standing rule) |
| Spend money, buy data, change billing | **Owner only** |
| Merge, deploy, release, push to `main` | **Owner only** (1.0 also blocks this in unattended turns) |
| Delete data, accounts or repos | **Owner only** |
| Let a remote agent touch the owner's computer | Off by default; owner turns it on per machine |

## How this maps to the team you built before

| Before (hub v2 / earlier builds) | Now (1.0 team) |
|---|---|
| `orchestrator` role card · Coordinator · Head of Ops · `head-of-ops` | `chief` |
| `founder-chief-of-staff` role card | folded into `chief` (weekly review, priorities) |
| `research-analyst` role card · Scout · `rtrvr` | `research` |
| `marketer` + `copywriter` role cards | `growth` |
| `cold-email` + `sales` role cards | `sales` |
| `email-reply` + `customer-success` role cards | `inbox` |
| `finance-ops` + `operator` role cards (back-office half) | `ops` |
| `automation-engineer` role card · Builder · `orgo-ai-guy` | `builder` |
| Reviewer · the "add a qa profile early" advice | `qa` (now a first-class agent) |
| `media-buyer` role card | optional 9th agent; add only when ads are a real channel |
| `supersan` runtime monitor · `default` fallback | routines on `ops` + Hermes 1.0's built-in health and restart behaviour |

The 13 role cards in `../business-roles/` stay as the deep reference for each function; the team folds them into eight
agents so a solo operator manages eight, not thirteen.
