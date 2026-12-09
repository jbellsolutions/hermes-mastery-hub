# Day 11 — The content engine

**Goal:** one weekly routine that turns your expertise into a week of approved content, without you writing from a blank page.

## Learn
- [`../business-roles/marketer.md`](../business-roles/marketer.md), [`../business-roles/copywriter.md`](../business-roles/copywriter.md), [`../examples/05-marketing-campaign-builder.md`](../examples/05-marketing-campaign-builder.md)
- `growth` drafts; `research` supplies proof; `qa` checks claims; you approve; nothing is published by an agent unless you have set that up and said yes.

## Do
1. Give `growth` raw material: three call transcripts, voice notes or past posts, saved where it can read them. Ask it to write `~/team-skills/voice/SKILL.md` (your voice: phrases you use, phrases you never use). QA reviews it.
2. Create the weekly routine on the Chief:
   ```bash
   hermes -p chief cron create "0 9 * * 1" \
     "Content week: have growth draft 5 posts and 1 newsletter from this week's wins and questions; research supplies proof; qa reviews; bring me one approval card." \
     --skill voice
   ```
3. Approve, edit or reject in one pass. Tell `growth` *why* you edited something, so it can update the voice skill.
4. Publishing: either post yourself, or connect a scheduler on `growth` (Day 9) and let it schedule only what you approved.

## Check
- One approval card with the whole week. Your edits keep shrinking from week to week (track it in the weekly review).
- Every number or result in the content traces to a source `research` provided.

## Artifact
A content engine that compounds: a voice skill, a weekly routine, and an approval habit.
