# Day 2 — Your first agent: the Chief of Staff

**Goal:** a `chief` agent with a real identity, the right model, approvals you trust, and memory that only keeps what you allow.

## Learn
- [`../team/ROSTER.md`](../team/ROSTER.md): why `chief` is the only agent that talks to you by default.
- [`../reference/15-profiles-deep-dive.md`](../reference/15-profiles-deep-dive.md): what each agent keeps to itself and what is shared.
- [`../reference/03-configuration-and-profiles.md`](../reference/03-configuration-and-profiles.md): which file does what:
  - `SOUL.md` = who the agent is.
  - `config.yaml` = how it runs (model, tools, approvals).
  - `.env` = secrets. Never put a key in `config.yaml` or `SOUL.md`.

## Do
1. Install the Chief from this hub's team pack (a local-directory distribution):
   ```bash
   hermes profile install ~/.hermes/skills/hermes-mastery-hub/team/agents/chief --name chief --alias
   ```
   Or build it by hand: `hermes profile create chief --description "Chief of Staff: routes the owner's goals to the team"`, then copy `team/agents/chief/SOUL.md` into `~/.hermes/profiles/chief/`.
2. Open `~/.hermes/profiles/chief/SOUL.md` and make it yours: your business in two lines, what you sell, who buys, your voice, and the three things you never want done without asking.
3. Pick the model. The Chief plans and routes, so give it your strongest model: `chief model` (the alias runs `hermes -p chief model`). Workers get cheaper models on Day 12.
4. Approvals. In a `chief chat` session:
   - `/approvals smart` (the default): risky commands get a second look.
   - Add deny rules in `~/.hermes/profiles/chief/config.yaml` under `approvals.deny`, for example `git push --force*` and `rm -rf /*`. Deny rules apply even in `/yolo`.
5. Memory. Set `memory.write_approval: true` in the Chief's `config.yaml`. Memory writes then wait for you (`/memory pending`, `/memory approve <id>`), so the Chief remembers only what you approve.
6. Give it a face: on the Agents page, open `chief` → Settings, and set its display name and avatar.

## Check
- `hermes profile list` shows `chief`. `chief chat` answers as your Chief of Staff and can say what it will never do without asking.
- Ask the Chief to remember a preference. It shows up in `/memory pending` and isn't saved until you approve it.
- `grep -i -E "key|token|secret" ~/.hermes/profiles/chief/config.yaml` prints nothing sensitive.

## Artifact
A `chief` agent you'd trust with your inbox, once it has one.
