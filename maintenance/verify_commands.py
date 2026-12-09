#!/usr/bin/env python3
"""Check every `hermes …` command, slash command and dotted config key in this hub against a Hermes source tree.

Usage:  python3 -I maintenance/verify_commands.py <hermes-src> [--emit-cli]

  <hermes-src>  a checkout of NousResearch/hermes-agent at the tag the hub targets
  --emit-cli    print the unique `hermes <sub> [<sub2>]` pairs, one per line, so they can be run with --help
                against a real install (see WEEKLY_UPDATE_CHECK.md)

Exit code 1 if any slash command or config key is unknown, or if a retired slash command is taught as current.
Lines that say "retired", "was", "now", "replaced", "old" or "→" are treated as historical and skipped for retired names.
"""
import ast, re, sys, pathlib

hub = pathlib.Path(__file__).resolve().parent.parent
src = pathlib.Path(sys.argv[1])
emit = "--emit-cli" in sys.argv

cmds_py = (src / "hermes_cli/commands.py").read_text()
known = set(re.findall(r'CommandDef\(\s*"([a-z0-9-]+)"', cmds_py))
for m in re.finditer(r'aliases=\(([^)]*)\)', cmds_py):
    known |= set(re.findall(r'"([a-z0-9-]+)"', m.group(1)))
retired = {}
rm = re.search(r'RETIRED_COMMANDS[^=]*=\s*(\{.*?\n\})', cmds_py, re.S)
if rm:
    for k, v in re.findall(r'"([a-z0-9-]+)"\s*:\s*"([^"]*)"', rm.group(1)):
        retired[k] = v
# skill and plugin slash commands are dynamic; accept names of bundled skills and these well-known ones
dynamic_ok = {"blueprint", "bp", "skill-name", "hermes-mastery-hub", "connectors", "delegation"}  # TUI-only / plugin-provided

defaults = (src / "hermes_cli/config_defaults.py").read_text()
docs_text = "\n".join(p.read_text(errors="ignore") for p in (src / "website/docs").rglob("*.md*"))

problems, cli_pairs = [], set()
hist = re.compile(r"retired|\bwas\b|\bnow\b|replaced|\bold\b|→|->|instead of|no longer|renamed|absorbs|became", re.I)
for md in sorted(hub.rglob("*.md")):
    if any(part in {".git", "node_modules"} for part in md.parts):
        continue
    rel = md.relative_to(hub)
    historical_file = rel.name.startswith("14-whats-new") or rel.name.startswith("20-whats-new") or rel.name == "CHANGELOG.md" or rel.name == "SOURCE_LOCK.md"
    for n, line in enumerate(md.read_text(errors="ignore").splitlines(), 1):
        codes = re.findall(r"`([^`]+)`", line)
        in_block = line.startswith("   ") or line.startswith("hermes ") or line.lstrip().startswith(("hermes ", "/"))
        candidates = codes + ([line.strip()] if in_block else [])
        for c in candidates:
            for m in re.finditer(r"(?:^|\s)/([a-z][a-z0-9-]+)(?=\s|$)", c):
                name = m.group(1)
                if name in retired and not (historical_file or hist.search(line)):
                    problems.append(f"{rel}:{n}: /{name} is retired → {retired[name]}")
                elif name not in known and name not in retired and name not in dynamic_ok and len(name) > 2:
                    if not re.search(rf"[\w.~]/{name}", c):  # skip paths like ~/team-skills or a/b
                        problems.append(f"{rel}:{n}: unknown slash command /{name}")
            for m in re.finditer(r"\bhermes(?:\s+-p\s+\S+)?\s+([a-z][a-z-]+)(?:\s+([a-z][a-z-]+))?", c):
                cli_pairs.add((m.group(1), m.group(2) or ""))
            for m in re.finditer(r"\b([a-z_]+(?:\.[a-z_0-9]+)+)\s*(?::|=|\b)", c):
                key = m.group(1)
                if key.count(".") < 1 or re.search(r"\.(md|py|yaml|yml|json|sh|db|zip|gz|txt|com|ai|io|org|dev|env|toml)$", key):
                    continue
                top = key.split(".")[0]
                if top not in {"agent","approvals","memory","delegation","skills","prompt_caching","sessions","gateway","kanban","tools","terminal","cron","compression","display","webapp","browser","auxiliary","goals","worktrees","security","dashboard","curator","model","telegram","discord","slack","mcp_servers","plugins","bot_mode"}:
                    continue
                leaf = key.split(".")[-1]
                if historical_file:
                    continue
                if f'"{leaf}"' not in defaults and leaf not in docs_text:
                    problems.append(f"{rel}:{n}: unknown config key {key}")

if emit:
    for a, b in sorted(cli_pairs):
        print(f"{a} {b}".strip())
    sys.exit(0)
for p in problems:
    print(p)
print(f"\n{len(problems)} problem(s); {len(cli_pairs)} unique hermes command pairs found (run with --emit-cli to test them)")
sys.exit(1 if problems else 0)
