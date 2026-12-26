# 02 — Installation & Setup

*Targets Hermes v1.0.0 (2026-12-08). Source: `website/docs/getting-started/quickstart.md`, `updating.md` and `hermes_cli/config_defaults.py` at tag v1.0.0. Verify anything here with `hermes --help` and `hermes <cmd> --help`.*

## Install (pick one)

**Shell installer (Linux / macOS / WSL2)** (Android/Termux uses the signed Termux APT package instead; "The desktop/server scripts are not the Termux installation path", `apps/docs/content/en/getting-started/installation.md` at v1.1.1) — sets up uv, Python 3.11, Node.js, ripgrep, ffmpeg, and the launcher:
```bash
curl -fsSL https://hermesagent.com/install.sh | bash
```

**Windows (native, PowerShell)** — installs everything incl. a portable Git Bash:
```powershell
iex (irm https://hermesagent.com/install.ps1)
```

**Desktop app (macOS Apple Silicon / Windows 11):** signed DMG or MSIX from the website — bundles the CLI and the GUI.
After a CLI-only install you can add it later with `hermes desktop`.

**Docker:** `docker run -it --rm -v ~/.hermes:/opt/data nousresearch/hermes-agent setup` — see `16-deployment-playbook.md`.
Also supported: Nix and the Termux APT package.

> **Changed (v0.20.0):** the PyPI and Homebrew channels were retired. Node 26 is required.

> **Packaged desktop requirements (1.0):** macOS 13+ on Apple Silicon, Windows 11 22H2+ (MSIX), Ubuntu 22.04 / Debian 12
> or newer for AppImage. Desktop bundles **no longer ship Chromium**: the first browser task downloads it
> (about 200 MB; `hermes pm install chromium` does it ahead of time).

After install:
```bash
source ~/.bashrc     # or ~/.zshrc
hermes               # start chatting
```

## The fastest path to a working agent

A fresh `hermes setup` now asks **one question: "How do you want to power Hermes?"**

| Choice | What it does |
|---|---|
| **Free (start now)** | No account, no key. Runs on the free `nous/welcome` model, once per OS user, only when you answer setup yourself in a terminal (never in a container, CI or a scripted run). Shown only when available. |
| Sign in to Nous Portal | One OAuth covers a model plus the Tool Gateway tools |
| Use my own API key or subscription | Bring your own provider |
| Full Setup | The long wizard |
| Blank Slate | Nothing preconfigured |

The first three choices skip the terminal-backend, messaging and service screens; add those later with
`hermes setup terminal`, `hermes setup gateway`, `hermes tools`. The old one-shot Portal path still works:
```bash
hermes setup --portal
```
It logs in to Nous, sets the provider and turns on the Tool Gateway (web search, image generation, TTS, browser).
If you have Claude Code, Codex CLI, Cursor or OpenClaw installed, a fresh `hermes setup` also offers to import from
them (the `agent-importers` plugin; `hermes import-agent <source>`).

**Starts at login.** New installs and Desktop onboarding ask "Run Hermes in the background at login?" (a switch, on by
default). Opt out in setup or Settings -> System -> Startup. CI, Docker, Nix and non-interactive installs are
unchanged, and existing installs are not changed. Manual path: `hermes gateway install`. Adding a bot token or turning
a channel on connects it within seconds, no restart.

For a full wizard or a provider picker instead:
```bash
hermes setup          # interactive wizard
hermes model          # interactive model/provider picker
hermes doctor         # check dependencies and config; add --fix to auto-repair
hermes status         # agent, auth and platform status (--full, --deep for more)
```

## First-run checklist (used in course Module 01)

1. `hermes doctor` — green across the board.
2. `hermes model` — a model is selected and its provider is authenticated.
3. `hermes` — you can hold a conversation and it can call a tool (ask it to run `echo hi`
   in the terminal, or do a web search).
4. `hermes config path` and `hermes config env-path` — know where your settings and secrets live.

## Key paths (memorize these)

```
~/.hermes/config.yaml       Main configuration (settings)
~/.hermes/.env              API keys and secrets
~/.hermes/skills/           Installed skills
~/.hermes/state.db          Canonical session store (SQLite + FTS5)
~/.hermes/logs/             Gateway and error logs
~/.hermes/auth.json         OAuth tokens and credential pools
```
Agents (CLI: profiles) live under `~/.hermes/profiles/<name>/` with the same layout.

> **Rule:** settings go in `config.yaml`, secrets go in `.env`. Never put API key *values*
> in config.yaml, and never commit `.env` to git.

## Updating (stable channel since v0.22.0)

Official source installs follow **stable release tags** by default, not every commit on `main`.
```bash
hermes update --check            # preview
hermes update --plan             # read-only inventory of every profile/gateway
hermes update                    # waits for in-flight work, migrates config, restarts when idle
hermes update --set-channel main # opt back into every commit (not recommended for client agents)
hermes update --force            # stop everything now (interrupts running turns, cron and delegations)
```
Releases are tagged `vX.Y.Z` since October 2026 (previously `v2026.M.D`). A restart is "polite": the gateway keeps
serving and restarts at the first idle moment instead of killing live work after a timer, and `hermes update` ends
fully applied or fully rolled back. Full details: `16-deployment-playbook.md`.

## Where it can run (terminal backends)

`local` (default), `docker`, `ssh`, `modal`, `daytona`, `vercel_sandbox`, plus plugin backends (`singularity`, `sprites`). For an always-on
business agent, the common pattern is a cheap VPS (`ssh`/`local` on the box) or a serverless
backend (`modal`/`daytona`) that hibernates when idle. See `10-multi-agent-control-room.md`
and the real `hermes-remote-db` pattern for a VPS + local Mac split.
