---
$schema: folio-memory/v1
id: reject-float64-q-rejects-short-decimals-not-just-floats
label: trap
summary: "`reject_float64_q` rejects SHORT DECIMALS, not just floats"
createdAt: 2026-12-26
processes:
  - Process_ComputeQA
  - Process_WitnessRefresh
references:
  - kind: agent
    id: compute-precision-auditor
---
`tr_m_atom_zn(q=mp.mpf("1.1"))` at 50 dps is refused as "mpf holding only
float64 information": the guard keys on whether the value round-trips through
a double, and `1.1` does. So a rational cross-check point must be a
non-terminating decimal — `mp.mpf(8)/7` passes, `mp.mpf("1.1")` does not. A
run that dies here after the expensive part has already finished loses that
work; put the cross-check FIRST or checkpoint before it.

_Converted 2026-12-27 from `.claude/agent-memory/compute-precision-auditor/exact-series-route.md` (owner card "Traps and stable facts only")._
