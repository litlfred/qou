---
$schema: folio-memory/v1
id: setting-pythonpath-masks-a-whole-defect-class
label: trap
summary: "setting `PYTHONPATH` MASKS a whole defect class"
createdAt: 2026-12-26
processes:
  - Process_ComputeQA
  - Process_WitnessRefresh
references:
  - kind: agent
    id: compute-precision-auditor
---
Requirement one above is necessary for the runner and is exactly what hides
a script whose `import _path_bridge` precedes the `sys.path` bootstrap that
resolves it. Same file, same commit, varying only the environment: without
`PYTHONPATH`, `ModuleNotFoundError: No module named '_path_bridge'`; with
it, 4/4 checks pass. **Six such scripts were live on `main`** — including
`qbeta_d_frame_trace_baseline_probe`, whose `gap_over_ladder_ratio =
92.1058` the Δ fork-pricing probe calibrates against — and none appears in
the "2 real defects" list, because the runner that produced it set
`PYTHONPATH` by its own rule.

So read that 2 as *"2 that survive a PYTHONPATH-equipped runner"*, not as
*"2 that a user can run"*. Guard:
`computations/audits/path_bridge_bootstrap_audit.py`, which narrows by
pattern but **decides by executing each candidate with `PYTHONPATH`
stripped**. Its own count was 28 before correction to 6: the first pass
matched only `sys.path.insert(` and missed `sys.path[:0] = [...]` — 22 false
positives from one unknown spelling. Bean `qou-0e1t`.

_Converted 2026-12-27 from `.claude/agent-memory/compute-precision-auditor/producer-health.md` (owner card "Traps and stable facts only")._
