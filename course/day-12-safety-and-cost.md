# Day 12 — Safety and cost

**Goal:** you can prove the guardrails hold, and you can say what each agent costs per week and why.

## Learn
- [`../reference/16-deployment-playbook.md`](../reference/16-deployment-playbook.md), [`../reference/19-edge-cases-dos-and-donts.md`](../reference/19-edge-cases-dos-and-donts.md)
- 1.0 defaults that protect a one-person team:
  - **Unattended turns can't ship code.** Routines, webhooks and Kanban wakes refuse `gh pr merge`, releases, `gh api` writes and pushes to `main`/`master`. Pushes to other branches still run.
  - **`/yolo`** on a messaging platform needs a gateway admin **and** a private chat. `approvals.deny` rules still apply in yolo.
  - **Execution on This Computer** (a remote or cloud agent running commands on the machine where Desktop is open) is **off** until you turn it on in Settings → Machines → Your computer; then it asks every time unless you choose Always allow.
  - **`hermes pause`** is the global emergency stop: no new routine runs, Kanban dispatches or gateway turns until `hermes resume`.
  - **Subagents have no step cap** by default, so cap unattended work yourself.
- Cost:
  - Plan with a frontier model and do the work with cheap models (the Kanban docs' own advice).
  - `prompt_caching.cache_ttl: auto` keeps a chat's cache warm only while that saves money. `/usage` shows the countdown.

## Do
1. **Test the guardrails** (on a throwaway repo):
   - Make a routine on `builder` that tries to push to `main`. It must be refused.
   - Send `/yolo` in the Team group chat. It must be refused.
   - Run `hermes pause`, confirm a routine doesn't fire, then run `hermes resume`.
2. **Approval rules per agent.** Add `approvals.deny` patterns that match each lane, for example `ops` denying anything that looks like a payment call, and `sales` denying direct sends if you want every send to go through you.
3. **Cap unattended work** in each worker's `config.yaml`:
   ```yaml
   agent:
     max_turns: 150
   delegation:
     max_iterations: 200
   ```
4. **Model plan.** Fill in the model column of [`../team/ROSTER.md`](../team/ROSTER.md) for your providers:
   - `chief` and `qa`: strong, and from different model families.
   - `growth`: strong for writing.
   - `builder`: strong for code.
   - `research`, `sales`, `inbox`, `ops`: mid or cheap.

   Pin one expensive card back up when needed (`hermes kanban create … --model …`).
5. **Spend limits on paid tools.** For any MCP server that costs money per call, set `spend_limit` in its config. Where nobody can answer (a routine), a call past the limit is refused.
6. **Measure.** `hermes insights` per agent (`hermes -p <name> insights`). Add the weekly spend per agent to the `ops` scorecard.

## Check
- All three guardrail tests behaved as described, and you saw each refusal yourself.
- You can say each agent's weekly spend and the single biggest cost driver.

## Artifact
A tested approval matrix and a per-agent cost plan.
