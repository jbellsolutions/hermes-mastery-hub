# Day 10 — The revenue workflow, end to end

**Goal:** one real lead goes from research to an approved first touch, a follow-up plan and a drafted invoice, with every hand-off on the board.

## Learn
- [`../examples/01-lead-to-payment.md`](../examples/01-lead-to-payment.md) and [`../examples/02-cold-email-campaign.md`](../examples/02-cold-email-campaign.md)
- [`../team/WORKFLOWS.md`](../team/WORKFLOWS.md): the revenue pipeline as cards.
- Outbound has rules no agent can waive: honest sender identity, a working opt-out, the sending laws of the recipient's country, and your yes on every send, sender and volume change.

## Do
Give the Chief one goal from your phone:
> "Take [prospect or company] from research to a first message I can approve. If they'd be a fit, draft the proposal and the invoice too. Drafts only."

Then watch the chain run (the Chief builds it; step in only when asked):
1. `research` → a sourced account brief (who, why now, proof points), each claim with a URL.
2. `sales` → a first message and a two-step follow-up, built only from the brief's facts.
3. `qa` → checks claims against sources, opt-out and identity, tone. Passes it or sends it back.
4. `chief` → brings you **one** approval card: the message, QA's verdict, and its recommendation.
5. You approve or edit. Only then does `sales` (or you) send.
6. `inbox` → watches for the reply and drafts responses.
7. `ops` → drafts the proposal-matched invoice or payment link. It never charges.

## Check
- `hermes kanban list` shows the chain with links (research → sales → qa → …), and every card has evidence.
- You approved exactly one thing, and it was the send.
- QA caught at least one issue, or explained specifically why there was none.

## Artifact
Your revenue pipeline as a repeatable chain. Ask `builder` to turn the Chief's card plan into a skill (`revenue-pipeline`) in `~/team-skills`.
