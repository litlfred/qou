---
$schema: folio-memory/v1
id: mpmath-rounds-to-the-context-s-precision-not-the-operands
label: trap
summary: "mpmath rounds to the CONTEXT's precision, not the operands'"
createdAt: 2026-12-26
processes:
  - Process_ComputeQA
  - Process_WitnessRefresh
references:
  - kind: agent
    id: compute-precision-auditor
---
The sibling of the cached-mpf trap and it bites the FIX rather than the bug. Making an
input exact does nothing if the accumulator is seeded under a low ambient `mp.dps`:
`H = mp.mpf("1.0")` at the bare-import default of **15** throws the exact factors away one
multiplication at a time. Worse, it can REGRESS — 15 dps is fewer digits than the float64
route being replaced (~15.95). Every primitive that accumulates (`q_hook_product`,
`q_factorial`, `q_dimension`, `wedderburn_weight`) needs an explicit `mp.workdps(floor+10)`
around the body and a `+x` round to the floor on return.

And **memoise the anchor**: `q_at` is an uncached `findroot`, so routing a hook loop
through it is O(n²) Newton solves. Key the cache on the dps and build inside the precision
context. Measured side-effect of getting this right: `aoperator_a5_crosscheck`
**102.3 s → 8.0 s**.

_Converted 2026-12-27 from `.claude/agent-memory/compute-precision-auditor/memory-traps.md` (owner card "Traps and stable facts only")._
