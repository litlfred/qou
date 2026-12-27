---
$schema: folio-memory/v1
id: producers-write-sibling-witnesses
label: trap
summary: "producers write SIBLING witnesses"
createdAt: 2026-12-26
processes:
  - Process_ComputeQA
  - Process_WitnessRefresh
references:
  - kind: agent
    id: compute-precision-auditor
---
The isotope producer rewrote 21 `canonical-isotope-witness-Z*.json` files
the sampler never targeted. Anything that re-runs producers to compare must
restore the **whole** `computations/` tree afterwards, not the one file it
was looking at, or it leaves a dirty tree that reads as real work.

_Converted 2026-12-27 from `.claude/agent-memory/compute-precision-auditor/MEMORY.md` (owner card "Traps and stable facts only")._
