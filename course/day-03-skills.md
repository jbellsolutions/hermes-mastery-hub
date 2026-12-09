# Day 3 — Skills: teach the team once

**Goal:** one shared skills folder every agent reads, with your first two real skills in it.

## Learn
- [`../reference/04-skills-system.md`](../reference/04-skills-system.md)
- A skill is a folder with a `SKILL.md`: Markdown with YAML frontmatter (`name`, `description`). The description decides when the skill fires, so write it as "Use when …".
- **Skills vs memory:** memory holds facts about you; skills hold procedures. "Did it twice? Make it a skill."
- The **curator** tidies skills the agents create: active → stale (14 days unused) → archived (30 days). It never deletes. Pin your keepers.

## Do
1. Make one team-skills folder, `~/team-skills` (the team installer creates it with two starter skills). Point the Chief at it with an absolute path:
   ```bash
   hermes -p chief config set skills.external_dirs '["/Users/you/team-skills"]'
   ```
   Use the absolute path: in a container, `~` resolves to the agent's own home, not yours. `team/install.sh` sets this line on every agent it installs, so a skill written once serves the whole team.
2. Write skill #1 from a procedure you already follow (a proposal format, an onboarding checklist). In `chief chat`:
   `/learn the proposal process in ~/Documents/proposal-notes.md`. Move the result into `~/team-skills/<name>/SKILL.md`, then run `/reload skills`.
3. Fill in skill #2, your **business brief**: `~/team-skills/business-brief/SKILL.md`: offer, prices you are willing to publish, ideal customer, voice, banned claims. (If you haven't run the installer, copy `team/team-skills/business-brief/SKILL.md.template` there as `SKILL.md`.) Every agent reads this one, so they all sell the same thing.
4. Run `hermes curator status`, then pin your two skills with `/curator pin <name>`.

## Check
- Ask the Chief in plain language for something skill #1 covers ("draft a proposal for …"). It loads the skill without being told to.
- `hermes skills list` on `chief` shows both skills.

## Artifact
`~/team-skills/` with your business brief and one real procedure. Every agent from Day 5 on reads it.
