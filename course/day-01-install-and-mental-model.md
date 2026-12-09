# Day 1 — Install Hermes 1.0 and learn the mental model

**Goal:** Hermes Agent v1.0.0 running on your computer, starting at login, with this hub loaded as your coach.

## Learn
- [`../reference/20-whats-new-in-1.0.md`](../reference/20-whats-new-in-1.0.md): what 1.0 changed (read "Agents, not profiles" and "Stays on").
- [`../reference/02-installation-and-setup.md`](../reference/02-installation-and-setup.md)
- The mental model, in five lines:
  1. **An agent is a separate Hermes home**: its own `config.yaml`, `.env`, `SOUL.md`, memory, skills, sessions and routines. The default agent lives in `~/.hermes`; others in `~/.hermes/profiles/<name>/`. (The docs: "Agents were called profiles before, which is why the CLI manages them with `hermes profile`.")
  2. **One gateway per machine** serves every agent's bots, routines and Kanban workers.
  3. **Desktop and the Webapp** are views over those agents: the rail has Chats, Agents, Connections, Capabilities, Library, Routines and Settings.
  4. **The code is shared; the person is not.** `hermes update` updates every agent at once.
  5. **An agent is not a sandbox.** On your own machine it has your user's file access, so approvals matter (Day 2).

## Do
**New to Hermes**
1. Install with the Desktop app from the official site, or in a terminal:
   ```bash
   curl -fsSL https://hermes-agent.nousresearch.com/install.sh | bash
   ```
2. Run `hermes setup`. It asks one question: **How do you want to power Hermes?** Pick **Free** to start with no account and no key (the free `nous/welcome` model, once per OS user, interactive terminal only), or sign in to Nous Portal, or use your own key or subscription. You can change models later with `hermes model`.
3. Leave **Run Hermes in the background at login** on. That's what lets your team keep working after a reboot. (Opt out later in Settings → System → Startup.)

**Already on Hermes**
1. Preview, back up, update:
   ```bash
   hermes update --check
   hermes update --backup
   ```
   Updates now wait for running work and restart when idle. `hermes update --force` stops everything at once; don't use it while an agent is mid-task.
2. If you run Hermes on more than one machine, update each one, and keep them on the same version.

**Everyone**
1. Check health: `hermes doctor`, then `hermes status`.
2. Load this hub as a skill:
   ```bash
   git clone https://github.com/jbellsolutions/hermes-mastery-hub.git ~/.hermes/skills/hermes-mastery-hub
   hermes --skills hermes-mastery-hub
   ```
3. Say: **"Be my Hermes coach. Start day 1."** Ask it to run `/version` and explain each line back to you.
4. Open the Desktop app (or `hermes webapp` for a browser tab) and find the **Agents** page. Right now it shows one agent.

## Check
- `hermes --version` (or `/version`) reports **1.0.0** or later on every machine you use.
- `hermes doctor` has no errors.
- The coach answers from the hub, and the Agents page shows your default agent.

## Artifact
Hermes 1.0, always on, with a coach. Write one line in `agent-feed/DAILY_LEARNING_LOG.md`: version, machine, model.
