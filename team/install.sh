#!/usr/bin/env bash
# Install the One-Person Business Team (8 agents) from this folder into the current Hermes home.
#
#   ./install.sh                 install chief research growth sales inbox ops builder qa
#   ./install.sh --only chief,qa install just these
#   ./install.sh --prefix acme-  install a second, separate team: acme-chief, acme-qa, ... with its own
#                                ~/team-skills-acme and teammate names rewritten (`hermes profile update`
#                                restores the shipped text, so re-run with --prefix after an update)
#   ./install.sh --dry-run       print what would run, change nothing
#
# Needs Hermes Agent >= 1.0.0. Existing agents with the same name are skipped, never overwritten.
# Shipped routines arrive PAUSED. Turn them on in Desktop → Routines or with `hermes cron resume <id>`.
set -euo pipefail

HERE="$(cd "$(dirname "$0")" && pwd)"
AGENTS=(chief research growth sales inbox ops builder qa)
PREFIX=""
DRY=0
SKILLS_DIR="${TEAM_SKILLS_DIR:-}"   # shared by every agent; override with TEAM_SKILLS_DIR=/path
HHOME="${HERMES_HOME:-$HOME/.hermes}"
ALL_AGENTS="chief research growth sales inbox ops builder qa"

while [ $# -gt 0 ]; do
  case "$1" in
    --prefix) PREFIX="$2"; shift 2 ;;
    --only) IFS=',' read -r -a AGENTS <<< "$2"; shift 2 ;;
    --dry-run) DRY=1; shift ;;
    -h|--help) sed -n '2,14p' "$0"; exit 0 ;;
    *) echo "unknown option: $1" >&2; exit 2 ;;
  esac
done

[ -n "$SKILLS_DIR" ] || SKILLS_DIR="$HOME/team-skills${PREFIX:+-${PREFIX%-}}"

run() { echo "+ $*"; if [ "$DRY" -eq 0 ]; then "$@"; fi; }

# With --prefix, point teammate names (`qa`, bot-chat:chief, ...) at this team's agents, not the unprefixed team.
retarget() {
  [ -n "$PREFIX" ] || return 0
  local f
  for f in "$@"; do
    [ -f "$f" ] || continue
    for t in $ALL_AGENTS; do
      run sed -i.bak -e "s/\`$t\`/\`${PREFIX}$t\`/g" -e "s/bot-chat:$t\"/bot-chat:${PREFIX}$t\"/g" "$f"
      run rm -f "$f.bak"
    done
  done
}

command -v hermes >/dev/null || { echo "hermes not found on PATH. Install Hermes Agent 1.0 first (course day 1)." >&2; exit 1; }
VER="$(hermes --version 2>/dev/null | grep -Eo '[0-9]+\.[0-9]+\.[0-9]+' | head -1 || true)"
case "$VER" in
  ""|0.*) echo "Hermes ${VER:-unknown} found; this team needs >= 1.0.0. Run: hermes update" >&2; exit 1 ;;
esac
echo "Hermes $VER — installing: ${AGENTS[*]} (prefix '${PREFIX}')"

existing="$(hermes profile list 2>/dev/null || true)"
for a in "${AGENTS[@]}"; do
  name="${PREFIX}${a}"
  src="$HERE/agents/$a"
  [ -f "$src/distribution.yaml" ] || { echo "no such agent: $a" >&2; exit 2; }
  if printf '%s\n' "$existing" | grep -Eq "(^|[[:space:]])${name}([[:space:]]|$)"; then
    echo "= $name already exists, skipped"
    continue
  fi
  run hermes profile install "$src" --name "$name" --alias -y
  desc="$(grep -E '^description:' "$src/distribution.yaml" | sed -E 's/^description: *"?//; s/"$//')"
  run hermes profile describe "$name" --text "$desc"
  # Absolute path: inside containers "~" resolves to the agent's own home, not yours.
  run hermes -p "$name" config set skills.external_dirs "[\"$SKILLS_DIR\"]"
  retarget "$HHOME/profiles/$name/SOUL.md" "$HHOME/profiles/$name/cron/jobs.json"
done

# The Chief runs the board.
if printf '%s\n' "${AGENTS[@]}" | grep -qx chief; then
  run hermes -p "${PREFIX}chief" tools enable kanban
fi

# Shared team skills: copied once, never overwritten.
# Shipped as SKILL.md.template so a clone of the hub inside ~/.hermes/skills doesn't load the blank templates.
if [ ! -d "$SKILLS_DIR" ]; then
  for t in "$HERE"/team-skills/*/SKILL.md.template; do
    d="$SKILLS_DIR/$(basename "$(dirname "$t")")"
    run mkdir -p "$d"
    run cp "$t" "$d/SKILL.md"
    retarget "$d/SKILL.md"
  done
else
  echo "= $SKILLS_DIR exists, left as is"
fi

cat <<NEXT

Done. Next:
  1. Set each agent's model:      ${PREFIX}chief model   (see team/ROSTER.md for tiers; qa on a different family)
  2. Fill in your business brief:  $SKILLS_DIR/business-brief/SKILL.md
  3. Give the Chief a phone line:  course/day-04-phone-and-channels.md
  4. Turn on routines when ready:  Desktop → Routines, or: hermes -p ${PREFIX}chief cron list
NEXT
