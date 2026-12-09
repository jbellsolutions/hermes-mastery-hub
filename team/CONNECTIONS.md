# Connections — who holds which tool

Rule: **a key lives on exactly one agent, the one whose job needs it.** If two agents need the same system, give
one of them read-only access, or route the work through the owner of the key.

| System | Owner agent | Access | Why | How it's connected (MCP / plugin / vault login / API key in .env) |
|---|---|---|---|---|
| Email (inbox) | `inbox` | read + draft | triage and reply drafts | |
| Email (outbound sender) | `sales` | draft; send only on approval | sequences | |
| Calendar | `chief` | read + propose | scheduling, daily brief | |
| CRM / pipeline | `sales` (write), `chief` (read) | | the pipeline lives in one place | |
| Payments / invoicing | `ops` | draft invoices and links; no charges, refunds or payouts | billing | |
| Accounting / bank feed | `ops` | read-only | reconciliation | |
| Social / newsletter tool | `growth` | draft; schedule only approved items | content | |
| Docs / knowledge base | all | read | shared context | |
| Web browsing + research tools | `research` | read-only | sourced research | |
| GitHub / code hosting | `builder` | branches + PRs; no merges | automations | |
| Phone channel (Telegram/Slack/…) | `chief` | bot | owner line | |

Notes:
- In 1.0, `/mcp` (or Desktop → Connections) switches single tools on and off per agent, live. Use it to make
  read-only lanes truly read-only.
- Website logins go in the vault (`hermes vault add`, Bitwarden or 1Password). The model never sees the password,
  and one-time codes go into a private form, never into chat.
- For any paid MCP tool, set `spend_limit` so routines can't run up a bill unattended.
