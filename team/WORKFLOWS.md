# Standing workflows (as Kanban card chains)

Each workflow is a chain the Chief creates from one owner request or one routine. Arrows are card links (parent →
child). **QA** sits in front of anything a customer, prospect or the public will see. **Owner** steps are items in the
Chief's single approval queue.

## 1. Revenue: lead → booked call → paid
`research` account brief (sourced) → `sales` first message + follow-ups → **`qa`** facts, compliance, tone →
**Owner** approves the send → `sales` sends and logs it → `inbox` handles replies (drafts) → `sales` call prep +
proposal → **`qa`** → **Owner** → `ops` invoice or payment link (draft) → **Owner** sends → `ops` tracks payment →
`inbox` onboarding checklist.

## 2. Content: one week from one routine
Weekly routine on `chief` → `research` this week's proof points and questions → `growth` 5 posts + 1 newsletter
(voice skill) → **`qa`** claims vs sources → **Owner** approves in one pass → `growth` schedules only approved items.

## 3. Inbox: daily
Morning routine → `inbox` triages into needs-owner / draft-ready / FYI / ignore → **`qa`** spot-checks drafts to new
contacts → **Owner** approves drafts (or a standing rule in `business-brief` covers the case) → `inbox` flags at-risk
clients to `chief`.

## 4. Month-end
`ops` reconciliation (records only) → `ops` scorecard → **`qa`** checks that the numbers tie to the record ids →
`chief` monthly review with three decisions for the owner.

## 5. Build: turn repeated work into automation
Any agent notices a repeat → card to `builder` → `builder` writes a skill, routine or connection in its own
workspace, with a test → **`qa`** re-runs the test and tries to break it → **Owner** approves turning it on.
New routines ship paused.

## 6. Keep Hermes current
Weekly routine on `builder` runs `maintenance/WEEKLY_UPDATE_CHECK.md` → proposed config/skill changes as a card →
**`qa`** → **Owner** approves `hermes update` and any config change.
