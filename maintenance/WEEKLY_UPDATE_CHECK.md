# Weekly Update Check — keep the hub true

Run weekly (a scheduled task does this). Goal: find what changed in Hermes since the last check, decide what in the
hub is now wrong, and patch it — never silently.

**Last checked tag: `v1.1.1` (2026-12-24; `main` looked at up to `c36f9ca47c75`, 2026-12-25).** Use it as
`<last-checked-tag>` below, and update this line each run. Changes since 1.0 are in `reference/21-whats-new-since-1.0.md`;
the 1.0 release itself is `reference/20-whats-new-in-1.0.md`; July to October history is `reference/14-whats-new-since-july.md`.
Maintainer and community signal is `reference/23-x-and-community-signal.md`; the plugin shortlist is `reference/22`.

## 1. What's the latest release?

Tags changed scheme in October 2026: old `v2026.M.D`, new `vX.Y.Z`. Check **both**.

```bash
git ls-remote --tags https://github.com/NousResearch/hermes-agent.git \
  | grep -v '\^{}' | sed 's#.*refs/tags/##' | grep -E '^v[0-9]+\.[0-9]+\.[0-9]+$' | sort -V | tail -15
# stable tags are plain vX.Y.Z. Since 2026-12-10 canaries are tagged canary.<UTC stamp>-vX.Y.Z and release candidates
# rc.N-vX.Y.Z (prefix form); before that canaries used the suffix form vX.Y.Z+canary.<stamp>. The grep -E keeps stable only.
# note: sort -V puts v0.x.y and v1.x.y BEFORE v2026.x — the newest release is the highest v1.x.y (then v0.x.y), not the last line
# note: v0.22.1 was built from the wrong commit; v0.22.2 is the release it was meant to be
```
Then read each new release page: `https://github.com/NousResearch/hermes-agent/releases/tag/<tag>`
(and `/releases/latest`, or `gh release list --repo NousResearch/hermes-agent`). Note headline features, breaking changes, migrations, security fixes, new models.

## 2. What changed in the docs?

```bash
git clone --depth 1 https://github.com/NousResearch/hermes-agent.git hermes-src
git -C hermes-src fetch --depth 1 origin tag <last-checked-tag>
# Docs moved from Docusaurus website/docs to Fumadocs apps/docs/content/en in v1.0.1 (website/ now holds only static/).
# Diff apps/docs against a last-checked tag of v1.0.1 or later; against v1.0.0 the paths differ.
D=apps/docs/content/en
git -C hermes-src diff --stat <last-checked-tag> HEAD -- $D | tail -40
git -C hermes-src diff <last-checked-tag> HEAD -- \
  $D/user-guide/profiles.md $D/user-guide/multi-profile-gateways.md \
  $D/user-guide/features/kanban.md $D/user-guide/bot-mode.md \
  $D/user-guide/features/plugins.md $D/user-guide/features/plugin-catalog.md \
  $D/user-guide/security.md $D/user-guide/features/delegation.md $D/user-guide/features/goals.md \
  $D/user-guide/features/cron.md $D/user-guide/messaging/webhooks.mdx $D/user-guide/mobile.md \
  $D/user-guide/backup-and-transfer.md $D/getting-started/updating.md \
  $D/getting-started/quickstart.mdx hermes_cli/commands.py hermes_cli/config_defaults.py
# Unreleased direction: git -C hermes-src log --oneline <last-checked-tag>..origin/main | wc -l, then skim subjects
# (feat/refactor/remove) — e.g. the v1.1.1 delegation spend ceiling was removed on main a day after release.
```

## 3. Re-check the load-bearing facts

| Fact in the hub | Where to confirm |
|---|---|
| `approvals.mode` default + unattended modes | `hermes_cli/config_defaults.py` (`approvals`) |
| Delegation defaults (`max_iterations` unlimited, `auto_resume` off) | `config_defaults.py` (`delegation`) |
| Slash commands and retired names (`/reload mcp`, `/loop`, `/mute`) | `hermes_cli/commands.py` (`RETIRED_COMMANDS`) |
| Webhook signature scheme (V2 + timestamp; V1 rejected) | `apps/docs/content/en/user-guide/messaging/webhooks.mdx`, `gateway/platforms/webhook.py` |
| Unattended-turn restrictions (merge/release/push main) | `apps/docs/content/en/user-guide/security.md`, `config_defaults.py` (`approvals`) |
| Prompt-cache default (`cache_ttl: auto`) | `config_defaults.py` (`prompt_caching`) |
| `sessions.auto_prune` default | `config_defaults.py` (`sessions`) |
| `agent.max_turns` default | `config_defaults.py` (`agent`) |
| Profile name regex | `hermes_constants.py` `PROFILE_ID_RE` |
| Profile subcommands | `hermes_cli/subcommands/profile.py` |
| Multiplexing default | `config_defaults.py` `multiplex_profiles` |
| Update channels | `hermes_cli/subcommands/update.py` |
| Curator timings | `config_defaults.py` (`curator`) |
| Plugin catalog size and tiers | `ls plugin-catalog/*.yaml \| wc -l`; `grep -l 'tier: verified' plugin-catalog/*.yaml \| wc -l` |
| Model lineup | `apps/docs/public/api/model-catalog.json` (served from `model_catalog.url` = `hermes-assets.nousresearch.com/api/model-catalog.json` since 1.1; the live picker may differ) |
| Claude models in catalog | `hermes_cli/models_catalog_static.py` |
| `/goal` budget (`goals.max_turns`, 250) and `cron.proactive` | `config_defaults.py` (`goals`, `cron`) |
| Plugin auto-update (`plugins.auto_apply`) | `config_defaults.py` (`plugins`) |
| `approvals.tools` behaviour | `apps/docs/content/en/user-guide/security.md` "Per-Tool Approval Policy" |
| Docs domain and installers | `apps/docs/content/en/getting-started/official-domains.md` |
| Security advisories | `gh api repos/NousResearch/hermes-agent/security-advisories` (check `patched_versions`) |
| Maintainer signal | X: @NousResearch, @Teknium (not @Teknium1), @theemozilla, @yeahfortommy, read-only; see ref 23 |

## 4. Patch, don't rewrite

- Add the new release to the current "what's new" file (`reference/21-whats-new-since-1.0.md` for the 1.x line; `20` covers 1.0.0 itself and `14` is frozen history), or start a new file per quarter.
- Fix any wrong-now fact where it lives; add a line to `CHANGELOG.md`.
- Where the release notes and the shipped code or docs disagree, trust the code and record the conflict.
- Append a new snapshot to `SOURCE_LOCK.md` (timestamp, version, commit SHA). Never overwrite old snapshots.
- If nothing changed, log "no change" with the date — that's a useful result too.

## 5. Report

A short update with: new releases (version, date, 3 headlines), anything that breaks existing agents, new features
worth adopting (ranked), hub files changed, and one recommended action for this week.
