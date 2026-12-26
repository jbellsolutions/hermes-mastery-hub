# Day 13 — Always on: backups, cloud, many machines

**Goal:** the team survives reboots, updates and a dead laptop. A cloud agent is optional.

## Learn
- [`../reference/16-deployment-playbook.md`](../reference/16-deployment-playbook.md), [`../reference/15-profiles-deep-dive.md`](../reference/15-profiles-deep-dive.md)
- 1.0 "stays on":
  - Starts at login.
  - Channels connect live.
  - Updates restart only when idle.
  - Subagents stopped by a crash can be continued; with `delegation.auto_resume: true` the gateway resumes them itself.
- **Backup & Transfer** (Settings) saves your whole Hermes home to one zip (every agent, memory, skills, routines, chats, keys), or moves it onto a **Hermes Cloud** agent with Undo. On a server with no screen, use `hermes cloud transfer`. After a transfer, bots arrive switched off and routines arrive paused.
- Machines: sign in to Nous and your Hermes Cloud machines appear on Settings → Machines. SSH machines and remote URLs can be added there too. Group chats can seat agents from other machines; `hermes peer` connects agents across machines.

## Do
1. **Back up, then prove the restore.**
   ```bash
   hermes backup -o ~/hermes-team-backup.zip
   ```
   The zip contains your keys: store it encrypted and private. Restore it on a spare machine or a VM with `hermes import ~/hermes-team-backup.zip`, and check that `hermes profile list` shows all eight agents.
2. **Turn on auto-resume** for long jobs. In the Chief's and Builder's `config.yaml`:
   ```yaml
   delegation:
     auto_resume: true
   ```
3. **Decide where the team lives.** Pick one:
   - **This computer**: fine if it is always on and always online.
   - **An always-on box you own** (a Mac mini or a VPS): follow the VPS recipe in reference 16.
   - **Hermes Cloud**: Settings → Backup & Transfer → Transfer to Hermes Cloud, or `hermes cloud transfer --new <name>`, which states the daily cost before it runs. Then turn bots back on one at a time, and unpause routines.
4. If the team lives elsewhere but you want it to work on files on your laptop, ask the remote agent to do one harmless thing on your laptop; Hermes (v1.1.0+) shows a one-time **Let <agent> use this computer?** card: choose **Allow** for that agent only, and keep command approvals on.

## Check
- A restored copy runs. You've seen it, not assumed it.
- After a reboot of the team's machine, the Chief answers your phone with no manual start.
- You know which machine each agent runs on (the Agents sidebar groups them by machine).

## Artifact
A restore you've tested and a home for the team that doesn't depend on your laptop lid.
