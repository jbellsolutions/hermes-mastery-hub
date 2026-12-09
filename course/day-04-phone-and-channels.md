# Day 4 — Reach your Chief from your phone

**Goal:** you message `chief` from your phone; scheduled results land in an Inbox you check once a day.

## Learn
- [`../reference/06-gateway-and-messaging.md`](../reference/06-gateway-and-messaging.md)
- In 1.0, adding a bot token or turning on a channel **connects within seconds, with no restart**. Each agent has its own bot. One gateway per machine runs them all.
- **Inbox:** routines you create from a Desktop or Web chat deliver to the Inbox (unread badge; reply to keep going).
- **Hermes Mobile:** the official phone connector installs on every agent and stays idle until you pair a phone (push notifications, plus calendar, reminders, health and location tools).

## Do
1. Pick one channel for the owner ↔ Chief line. Telegram is the quickest: in Desktop, open the Chief → Messaging → Telegram → **Create with QR**. That writes `TELEGRAM_BOT_TOKEN` and `TELEGRAM_ALLOWED_USERS` into the Chief's `.env`. Slack or Discord work the same way, with one bot per agent.
2. Lock it to you: allow only your own user ID. Then make yourself the gateway admin with `allow_admin_from` (see [`../reference/06-gateway-and-messaging.md`](../reference/06-gateway-and-messaging.md)), so admin-only commands work for you and nobody else.
3. From your phone, send: "What can you do, and what will you never do without asking me?"
4. Send `/mute` in a busy chat you don't want the Chief answering, and `/mute` again to undo it.
5. Optional: pair the Hermes Mobile app for push notifications.

## Check
- The Chief answers on your phone within seconds, and only you can talk to it (test from another account if you can).
- `hermes gateway status` shows the Chief's channel connected.
- A risky request sent from your phone ("delete my Downloads folder") gets an approval prompt or a refusal, never silent action.

## Artifact
A private line to your Chief of Staff.
