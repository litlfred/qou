---
$schema: folio-memory/v1
id: git-checkout-computations-what-the-gate-prints-eats-your-source-edits
label: trap
summary: "`git checkout -- computations/` (what the gate PRINTS) eats your source edits"
createdAt: 2026-12-26
processes:
  - Process_ComputeQA
  - Process_WitnessRefresh
references:
  - kind: agent
    id: compute-precision-auditor
---
`precision-gates.sh` says, of the regenerated contended audit witnesses (**six**
on 2026-09-04, not four — the count moves, so name the files the run prints
rather than assuming a fixed set):
*"DO NOT COMMIT THESE. Revert them: `git checkout -- computations/`"*. That
command is **path-scoped**, and essentially every probe and producer in this
repo lives under `computations/`. Run it verbatim and it discards every
uncommitted edit in the tree.

Measured 2026-09-04: an unstaged supersession banner on
`computations/qbeta/dt_d1b_arrow_count_forced_by_gabriel_probe.py` was silently
destroyed by following the instruction as printed. Untracked files survive (not
in the index), so the loss falls **only** on tracked files you edited — and
`git status` afterwards looks clean, so nothing flags it.

Revert only what the gate named: `git checkout -- computations/witness-*-audit.witness.json`.
Or commit source edits BEFORE running the gates; a clean index going in is the
cheapest protection.

_Converted 2026-12-27 from `.claude/agent-memory/compute-precision-auditor/memory-traps.md` (owner card "Traps and stable facts only")._
