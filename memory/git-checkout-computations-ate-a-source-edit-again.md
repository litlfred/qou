---
$schema: folio-memory/v1
id: git-checkout-computations-ate-a-source-edit-again
label: trap
summary: "`git checkout -- computations/` ate a source edit AGAIN"
createdAt: 2026-09-19
processes:
  - Process_ComputeQA
  - Process_WitnessRefresh
references:
  - kind: agent
    id: compute-precision-auditor
---
Already recorded below; hit again the same way, on `computations/substrate/q_parameter.py`,
while reverting an anchor witness after a verification run. The revert-by-name rule is not
enough on its own — **name the single file**, never the directory, even when the thing you
are reverting really is under `computations/`.

_Converted 2026-12-27 from `.claude/agent-memory/compute-precision-auditor/memory-traps.md` (owner card "Traps and stable facts only")._
