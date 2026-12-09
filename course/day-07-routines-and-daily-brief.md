# Day 7 — Routines and the daily brief

**Goal:** the team reports to you without being asked: a morning brief, a weekly review, and (optionally) one course lesson a day.

## Learn
- [`../reference/09-cron-and-durable-systems.md`](../reference/09-cron-and-durable-systems.md)
- **Routines** is the Desktop name for cron jobs. The CLI is still `hermes cron`. Jobs made in a Desktop or Web chat deliver to the **Inbox**; you can also deliver to a phone channel or to an agent's Bot Chat (`bot-chat:chief`), where the agent treats the report as a real turn.
- **Blueprints** are ready-made routines: `/blueprint morning-brief` asks for what it needs and schedules it.
- `/loop` is for repeating something **inside one session** (it replaced `/heartbeat`). Anything that must survive a restart belongs in a routine.
- Turns a routine starts are **unattended**: by default they refuse merges, releases, GitHub API writes and pushes to `main`. That's what you want.

## Do
1. In `chief chat`, run `/blueprint morning-brief` and answer its questions. Ask for: shipped yesterday, in flight, blocked, decisions needed (each with a recommended answer), spend.
2. Add the weekly review as a routine on the Chief:
   ```bash
   hermes -p chief cron create "0 16 * * 5" \
     "Weekly review: numbers vs goals, what to stop, what to automate next. Ask builder for one automation proposal."
   ```
   Then send it to your phone channel, or open Routines in Desktop and set the delivery there.
3. Optional: a daily lesson from this course, as a routine on any agent that has the hub skill loaded:
   ```bash
   hermes cron create "0 8 * * *" "Teach today's Hermes Mastery lesson (next unfinished day)" --skill hermes-mastery-hub
   ```
4. Open **Routines** in Desktop and check each job's schedule and delivery. Run one now with `hermes cron run <id>`.

## Check
- A brief arrives where you said it would, and it names real cards from Days 5–6.
- `hermes cron list` (and `hermes -p chief cron list`) shows your routines. `hermes cron status` is healthy.

## Fast-path checkpoint
If you're on the 7-day path, you now have: Hermes 1.0 always on, `chief` on your phone, `qa`, one specialist,
a shared skills folder, a working Kanban loop and a daily brief. Run [`../agent-feed/ASSESSMENT.md`](../agent-feed/ASSESSMENT.md) part A.
Continue to Day 8 when you want the full team.

## Artifact
A team that reports in on its own.
