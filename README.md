# Hermes Mastery Hub

A 14-day course and a ready-to-install **one-person business team** for **Hermes Agent 1.0** by Nous Research,
plus a cited reference library, a 13-role business library, case studies and templates. It is built to be *fed to
your own Hermes agent*, so the agent coaches you while you build.

> **v3.0.0 (2026-12-09) targets Hermes Agent v1.0.0 "Olympus"**, the first release out of beta. In 1.0, profiles
> are called **agents**, Hermes stays on (starts at login, restarts politely), and teams get gateway-run group chats,
> an Inbox for routines and crash-proof subagents. Coming from hub v2? Read
> [`reference/20-whats-new-in-1.0.md`](reference/20-whats-new-in-1.0.md) and [`CHANGELOG.md`](CHANGELOG.md).
>
> **Running Hermes 1.1?** (current stable: v1.1.1, 2026-12-24) Read
> [`reference/21-whats-new-since-1.0.md`](reference/21-whats-new-since-1.0.md) first: `/goal` now runs up to 250 turns,
> plugins auto-update, Hermes proposes routines, per-tool approvals, Hermes Mobile, and docs moved to `hermesagent.com`.
> Plugin picks: [`22`](reference/22-plugin-catalog-shortlist.md); maintainer signal: [`23`](reference/23-x-and-community-signal.md);
> internals: [`24`](reference/24-architecture-internals.md).

## Quick start

```bash
# 1. clone the hub into your skills directory
mkdir -p ~/.hermes/skills
git clone https://github.com/jbellsolutions/hermes-mastery-hub.git ~/.hermes/skills/hermes-mastery-hub

# 2. start a session with the hub loaded
hermes --skills hermes-mastery-hub
```
Then say: **"Be my Hermes coach. Start day 1."**

Want the team now? With Hermes ≥ 1.0.0:
```bash
~/.hermes/skills/hermes-mastery-hub/team/install.sh --dry-run   # see what it runs
~/.hermes/skills/hermes-mastery-hub/team/install.sh             # chief research growth sales inbox ops builder qa
```

## The course: 7 or 14 days

| Path | You finish with |
|---|---|
| **Fast path, days 1–7** | Hermes 1.0 always on; a Chief of Staff on your phone; a QA agent; your first specialist working Kanban cards; shared skills; a daily brief |
| **Full course, days 1–14** | All eight agents; tools connected per agent; a real revenue workflow and a content engine; guardrails tested; backups restored; the team packaged to install fresh |

Start at [`course/README.md`](course/README.md).

## The one-person business team

| Agent | Job |
|---|---|
| `chief` | Chief of Staff and orchestrator; the only agent that talks to you by default |
| `research` | Source-cited research |
| `growth` | Positioning and content |
| `sales` | Lists, outbound, proposals |
| `inbox` | Email and client success |
| `ops` | Invoices (drafted), reconciliation, scorecard |
| `builder` | Skills, routines, integrations |
| `qa` | Independent verifier on a different model |

See [`team/README.md`](team/README.md) and [`team/ROSTER.md`](team/ROSTER.md).

## What's inside

| Folder | What it is |
|---|---|
| `course/` | 14 daily lessons (Learn → Do → Check → Artifact); days 1–7 are the fast path |
| `team/` | The eight-agent team: roster, workflows, connections map, one distribution per agent, shared starter skills, installer |
| `reference/` | 25 grounded docs, including **20 what's new in 1.0**, **21 what's new since 1.0** (to v1.1.1), **22 plugin shortlist**, **23 X and community signal**, **24 architecture internals** |
| `business-roles/` | 13 deep role cards, mapped onto the eight agents |
| `personal-use-cases/` | 8 personal patterns |
| `case-studies/` | Mom-n-Pop small business, multi-agent Control Room, Master Class study guide |
| `examples/` | 8 approval-gated workflow walkthroughs |
| `templates/` | SKILL.md, role card, task brief, approval gate, workflow map, business intake, agent distribution |
| `maintenance/` | The weekly procedure for keeping the hub current with Hermes releases |
| `agent-feed/` | Everything the agent reads to run as your coach |

## Honest expectation setting

The goal is "top 1% Hermes operator." The truthful version: **in 7 days you build the operating core of a top-tier
user; in 14 you run a one-person business on an agent team.** Reading informs you; *running real workflows* is what
makes the agents (and you) elite. The hub is the fast path; the compounding is yours to earn.

## The five doctrines (from the source repos + docs)

1. **Draft → approve → execute.** The human gates every real-world side effect.
2. **Encode expertise as skills.** Do it twice → make it a skill.
3. **Honest capability.** Only claim what's actually wired.
4. **Start manual, automate later.**
5. **Verify before "done."**

## Source discipline

Hermes product and source-repository claims are cited in [`SOURCES.md`](SOURCES.md).
Course structure, templates, role cards, personal use cases, and recommendations are original
synthesis based on those sources. Provenance is separated into official Nous docs/source, a
locally installed Hermes skill, community MIT repos, and inaccessible sources not relied upon. See
[`reference/00-ground-truth.md`](reference/00-ground-truth.md) for the anti-hallucination
contract, [`SOURCE_LOCK.md`](SOURCE_LOCK.md) for the reproducible snapshot, and
[`NOTICE.md`](NOTICE.md) for attribution.

## Examples: what is externally verified vs. designed here

- **Verified external implementations:** Mom-n-Pop Skills and Hermes Agent Control Room.
- **Hub-designed walkthroughs:** the eight files under `examples/`, built from verified
  patterns but not presented as independently shipped community projects.

Community discovery links and a curation rubric are in
[`reference/13-community-discovery-and-curation.md`](reference/13-community-discovery-and-curation.md).
Known limitations and validation boundaries are in [`KNOWN_LIMITATIONS.md`](KNOWN_LIMITATIONS.md).

## Verify anything

If a command or feature here differs from what `hermes <command> --help` or the
[official docs](https://hermesagent.com/docs) say, **the live source wins** —
patch the hub. This is a cited snapshot, not a replacement for the source of truth.

## License

MIT — see [`LICENSE`](LICENSE). Incorporates patterns from two MIT-licensed community repos
(see `NOTICE.md`).
