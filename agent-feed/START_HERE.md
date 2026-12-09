# START HERE — Orientation

You are looking at the **Hermes Mastery Hub v3**: a 14-day course for Hermes Agent **1.0**, a ready-to-install
**one-person business team** (eight agents), a cited reference library, a 13-role business library, case studies,
templates and worked examples. It is built to be **fed to your own Hermes agent**, so the agent can coach you while
you build.

## The one-command way to use this

```bash
mkdir -p ~/.hermes/skills
git clone https://github.com/jbellsolutions/hermes-mastery-hub.git ~/.hermes/skills/hermes-mastery-hub
hermes --skills hermes-mastery-hub
```
Then say: **"Be my Hermes coach. Start day 1."** (On the 7-day fast path: **"Start the fast path."**)

## What the coach does

It reads `HERMES_COACH_PROMPT.md` (its contract), `MASTER_CONTEXT.md` (the map) and `../course/README.md` (the path).
Then, if the model follows it:
1. Verifies your setup (`hermes --version` ≥ 1.0.0, `hermes doctor`, a model that answers).
2. Teaches **one day at a time**: Learn → Do → Check → Artifact. It won't advance until the Check passes.
3. Builds the team with you, one agent at a time, from `../team/`.
4. Stops before every real-world action (send, spend, publish, deploy, delete) and asks for your yes.
5. Keeps `DAILY_LEARNING_LOG.md`, so progress compounds.

This is guidance supplied as model context, not deterministic control logic. See `../KNOWN_LIMITATIONS.md`.

## Honest expectation setting

- **In 7 days** you can have the operating core of a top-tier Hermes user: an always-on Chief of Staff on your phone,
  a QA agent, one specialist working Kanban cards, shared skills and a daily brief.
- **In 14 days**, the full eight-agent team runs a revenue workflow and a content engine, hardened and backed up.

Mastery is what happens after that, as your agents' skills and memory build up around *your* business. The hub is the
fast path; the compounding is yours.

## Map of the hub

- `../course/`: the 14 days (`README.md` first)
- `../team/`: the one-person business team: roster, workflows, connections, per-agent distributions, installer
- `../reference/`: grounded docs; `20-whats-new-in-1.0.md` covers everything 1.0 changed
- `../business-roles/`: 13 deep role cards (the team folds them into 8 agents)
- `../personal-use-cases/`, `../case-studies/`, `../examples/`, `../templates/`
- `../maintenance/WEEKLY_UPDATE_CHECK.md`: keep the hub true as Hermes ships
- `ASSESSMENT.md`: evidence-based levels; `DAILY_LEARNING_LOG.md`: your log
- `../SOURCE_LOCK.md`, `../KNOWN_LIMITATIONS.md`: what was verified, and how
