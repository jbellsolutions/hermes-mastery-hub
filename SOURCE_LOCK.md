# Source Lock — v1.0.0 research snapshot

This file records the exact source snapshot used to build the first release of the Hermes Mastery Hub.

## Build environment

- **Research/build timestamp (UTC):** `2026-07-18T03:51:10Z`
- **Observed Hermes CLI:** `Hermes Agent v0.18.0 (2026.7.1)`
- **Installed local Hermes checkout:** `7c1a029553d87c43ecff8a3821336bc95872213b`
- **CLI-reported upstream revision:** `d59b79fadd1e9edd7afc5c679cc3b143838e7c01`
- **Official source-lock revision used below:** `d59b79fadd1e9edd7afc5c679cc3b143838e7c01`
- **Python:** `3.11.15`
- **Platform:** macOS 15.6

The installed local checkout and the official locked revision differed. The CLI also reported
that its checkout was behind newer upstream work. Consequently, every version-sensitive
command should be checked with `hermes <command> --help` on the machine where it will run.

## Commit-pinned repositories

| Source | Locked revision | Permanent source link |
|---|---|---|
| Nous Research — Hermes Agent | `d59b79fadd1e9edd7afc5c679cc3b143838e7c01` | https://github.com/NousResearch/hermes-agent/tree/d59b79fadd1e9edd7afc5c679cc3b143838e7c01 |
| Mom-n-Pop Skills | `67f2f66831eae1191e8bfa4feda25a03ec28e994` | https://github.com/hewi333/Mom-n-Pop-Skills/tree/67f2f66831eae1191e8bfa4feda25a03ec28e994 |
| Hermes Agent Control Room | `48a1a5a2c3a64416f51b0199a1acc9aba05e6261` | https://github.com/shannhk/hermes-agent-control-room/tree/48a1a5a2c3a64416f51b0199a1acc9aba05e6261 |

## Live sources intentionally not pinned

These are intentionally linked live because they are dynamic service/documentation surfaces rather than immutable repository snapshots:

- Hermes documentation: https://hermes-agent.nousresearch.com/docs
- Skills Hub: https://hermes-agent.nousresearch.com/docs/skills
- Nous Research Discord invite: https://discord.gg/NousResearch
- GitHub issues: https://github.com/NousResearch/hermes-agent/issues

For reproducible fact-checking, prefer the locked repository revisions above. For current setup instructions and commands, prefer live docs plus the local CLI help.

## Installed local skill snapshots used

The build also consulted installed skills, especially `hermes-agent` v2.3.0 and its linked `native-mcp.md` and `webhooks.md` references. These installed files were not imported into this repository and are not independently commit-pinned here. Claims derived from them are labeled as machine-specific guidance and should be checked against the locked Hermes source or current CLI.

Other installed skills consulted only for scope/behavior guidance included `computer-use`, `retriever`, `hermes-agent-skill-authoring`, `hermes-remote-db`, and `himalaya`.

## Inaccessible source

Tony Simons’ X article body (`https://x.com/i/article/2077912657739612160`) was login-gated. Only the publicly visible post card/title was used. The hub does not claim to summarize the inaccessible article.

## Updating this lock

When refreshing the hub:

1. Record a new UTC timestamp and `hermes --version` output.
2. Resolve each repository’s exact commit SHA.
3. Re-run CLI-help, link, frontmatter, and secret validation.
4. Add a new release note rather than silently rewriting the historical snapshot.

---

# Source Lock — v2.0.0 refresh snapshot

- **Research/build timestamp (UTC):** `2026-10-12T22:45:00Z`
- **Latest stable Hermes release:** `v0.21.7` (tag object `00f69310e29c24dfd7c6bb258b0a2337d3455d79`, commit `71d34bad1045610252eda02ee79549436896e784`)
- **Previous stable:** `v0.21.6` (`f27cdbce5ab63eafe8633b293a75151409da5769`); last CalVer tag `v2026.9.24` (`e3dd27ee2d8b011737a4eea8e3eb3d711ab78690`)
- **Docs/source read at:** `main` @ `ee36aed5adc737db49c94316ffeb97d3fb8dc099` (2026-10-12)
- **Docs diff baseline:** tag `v2026.7.1`
- **Method:** shallow clone of `NousResearch/hermes-agent`; `git diff v2026.7.1 HEAD -- website/docs`; defaults confirmed in
  `hermes_cli/config_defaults.py`, `hermes_constants.py`, `hermes_cli/subcommands/*.py`; release pages for every tag
  from `v2026.7.7` to `v0.21.7` read on github.com.
- **Not verified:** a local `hermes --version` run (no Hermes install on the build machine for this refresh), live
  gateway behavior, Hermes Cloud pricing. Where `main` and the latest release could differ, `main` was read; check
  `hermes <command> --help` on your install.
- **Tag scheme note:** releases after `v2026.9.24` use `vX.Y.Z`; daily canaries use `vX.Y.Z+canary.<timestamp>`.

---

# Source Lock — v3.0.0 refresh snapshot

- **Research/build timestamp (UTC):** `2026-12-09`
- **Target release:** `v1.0.0` "Olympus" (2026-12-08); source read at tag `v1.0.0` @ `2e0157dd930767521e3f9ed1a7f61a7b59a0576d`
- **Diff baseline:** tag `v0.21.7`; release notes read for every tag `v0.22.0` … `v0.23.6` and `v1.0.0`
- **Method:** shallow clone at `v1.0.0`; `website/docs` and `hermes_cli/config_defaults.py` compared to `v0.21.7`;
  commands checked in `hermes_cli/commands.py`, `hermes_cli/main.py`, `hermes_cli/subcommands/*.py`.
- **Executed:** `nousresearch/hermes-agent:latest` (reports `Hermes Agent v1.0.0 (2026.9.24) · upstream 2e0157dd`):
  ran `team/install.sh` and checked `hermes profile list`, `profile describe`, `cron list`, `tools list` and
  `skills list` per agent.
- **Not verified:** Desktop/Webapp UI labels (taken from the release notes and docs), live model behavior, live
  messaging delivery, Hermes Cloud pricing (not documented).

---

# Source Lock — 2026-12 deep-dive snapshot (unreleased; branch `research/2026-12-hermes-deep-dive`)

- **Research timestamp:** 2026-12-25 (America/New_York)
- **Stable target:** tag `v1.1.1` @ `4f19896848cf7d09d934ec99c12f1c2e6c7de6ec` (2026-12-24). Source and docs read from a
  `git archive v1.1.1` export, docs under `apps/docs/content/en/**` (464 pages).
- **Also pinned:** `v1.1.0` "The Marquee Release" @ `064c0c9df2d1df27a813b5978bcd11fd757dcb2d` (2026-12-23);
  `v1.0.8` @ `a6a705983d77be85fa50121eb5f7768f4f6c321d`; diff baseline `v1.0.0` @ `2e0157dd930767521e3f9ed1a7f61a7b59a0576d`.
- **Unreleased `main` looked at:** `origin/main` @ `c36f9ca47c75c64834ac01e21df42609f42c6b3f` (2026-12-25, 283 commits
  after v1.1.1). Used only for "signals" in refs 21 §12 and 23 §2, never for stable claims.
- **Plugin catalog:** `plugin-catalog/*.yaml` at `v1.1.1` (3,334 entries + `removed.yaml`). Every plugin row in ref 22
  carries its own pinned 40-hex `sha` from its YAML; repo stars/licence/archived from `gh api repos/<owner>/<repo>` on
  2026-12-25 (live, not pinned).
- **Release notes:** `gh release view <tag> -R NousResearch/hermes-agent` for v1.0.1 … v1.1.1 (read 2026-12-25).
- **Advisories:** `gh api repos/NousResearch/hermes-agent/security-advisories` (2026-12-25): GHSA-jhq9-2fj9-wjvq (1.0.1),
  GHSA-rfch-f32v-386j (0.23.4), GHSA-8hwc-9vw4-p6q9 (0.21.1), GHSA-p22p-9ph6-gmrh (0.23.2) = patched versions.
- **Live, not pinned:** docs at https://hermesagent.com/docs (moved from `hermes-agent.nousresearch.com`, which now 301s
  there; checked with `curl -I` 2026-12-25); Skills Hub page redirects to https://hermesagent.com/marketplace?kind=skills;
  X posts from @NousResearch, @Teknium, @theemozilla, @yeahfortommy (read-only, 2026-12-25; URLs in ref 23); GitHub
  issues (Discussions are disabled on the repo).
- **Local install observed (read-only):** `~/.hermes/hermes-agent` checkout detached at `v1.1.0` (`064c0c9df2`); only
  `git fetch --tags` was run against it.
- **Not verified:** Desktop/Mobile UI behaviour (from docs and release notes), live model behaviour, plugin code itself
  (catalog metadata and repo signals only), the Nous Discord, Teknium posts before 2026-11-25 beyond one keyword search.
