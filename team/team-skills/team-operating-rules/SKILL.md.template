---
name: team-operating-rules
description: "Use on every Kanban card and every hand-off: how the one-person business team routes work, asks for review, proves done and escalates to the owner."
version: 1.0.0
---

# Team operating rules

1. **One owner per card.** If a card isn't yours, hand it back to `chief` with a one-line reason.
2. **Shared decisions live in the card body.** Workers can't see sibling cards. If you need context, ask `chief` to add it.
3. **Finish with exactly one board call:**
   - `kanban_complete`, with evidence: paths, URLs, record ids, commands and their output.
   - `kanban_request_review` naming `qa`, for anything a customer, prospect or the public will see, and for any code.
   - `kanban_block`, with the single thing you need.
4. **QA verdicts:** QA ends with `kanban_complete` (pass) or `kanban_request_changes` (with specific reasons). The worker fixes the issue and asks for review again.
5. **The owner sees one approval queue,** assembled by `chief`: each item has the draft, QA's verdict and a recommendation.
6. **Never** send, publish, spend, merge, deploy or delete without the owner's yes for that exact action, or a standing rule written in `business-brief`.
7. **Did it twice?** Card `builder` to make it a skill in the shared team-skills folder.
8. **Not wired? Say so.** A missing connection is a block, not an improvisation.
