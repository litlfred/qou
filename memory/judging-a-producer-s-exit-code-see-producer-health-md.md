---
$schema: folio-memory/v1
id: judging-a-producer-s-exit-code-see-producer-health-md
label: trap
summary: "judging a producer's exit code (see `producer-health.md`)"
createdAt: 2026-12-26
processes:
  - Process_ComputeQA
  - Process_WitnessRefresh
references:
  - kind: agent
    id: compute-precision-auditor
---
A non-zero exit is **not** a defect and a traceback is **not** either. Four
producers exit non-zero *by design* and explain themselves on **stdout**,
which a stderr-only harness never sees; one raises a guard exception its own
cone defines. "14 crash" was corrected to **2** on 2026-08-24 once the runner
was fixed. Setting `PYTHONPATH` — which the runner needs — **masks** a whole
defect class (`import _path_bridge` before the `sys.path` bootstrap; six such
scripts were live on `main`, bean `qou-0e1t`).

Read **`producer-health.md`** in this directory before running producers in
bulk: it carries the seven-requirement runner contract, the by-design
refusals by name, and the `path_bridge` case in full.

_Converted 2026-12-27 from `.claude/agent-memory/compute-precision-auditor/MEMORY.md` (owner card "Traps and stable facts only")._
