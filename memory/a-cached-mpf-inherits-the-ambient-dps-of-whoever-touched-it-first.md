---
$schema: folio-memory/v1
id: a-cached-mpf-inherits-the-ambient-dps-of-whoever-touched-it-first
label: trap
summary: "a CACHED mpf inherits the ambient dps of whoever touched it FIRST"
createdAt: 2026-12-26
processes:
  - Process_ComputeQA
  - Process_WitnessRefresh
references:
  - kind: agent
    id: compute-precision-auditor
---
`hecke_core_legacy._partition_table` is built once and reused for the process.
mpmath rounds to the **ambient** `mp.dps`, which is **15** in a bare import. So every
mpf in it was 70 digits when `unified_iterative_correction` (which carries its own
`workdps`) got there first and **15** when any of the eight probes / two audits that
touch `_PARTITION_TABLE` directly did — with **no signal either way**. Measured:
`q_factorial(4)` parts company with itself at the 17th digit across the two contexts.
Generalise it: **a memo/`lru_cache`/module-level cache over mpf is a precision bug
unless the builder sets its own `workdps`.** Fixed by wrapping the body; a probe that
re-measures must call the *function*, not read the cache twice.

_Converted 2026-12-27 from `.claude/agent-memory/compute-precision-auditor/memory-traps.md` (owner card "Traps and stable facts only")._
