---
$schema: folio-memory/v1
id: measuring-float64-loss-at-float64-precision-reads-0-0-by-construction
label: trap
summary: "measuring float64 loss AT float64 precision reads 0.0 by construction"
createdAt: 2026-12-26
processes:
  - Process_ComputeQA
  - Process_WitnessRefresh
references:
  - kind: agent
    id: compute-precision-auditor
---
I instrumented `_trace_dim` to report `abs(raw - mpf(float(raw))) / abs(raw)`
inside `mp.workdps(COMPUTE_DPS)` and got **max 0.0 over 129 traces** — an
apparently clean bill. The `raw` values had already been rounded to 53 bits by
the ambient-dps trap above, so `float(raw)` was lossless and the measurement
could not see what it was measuring. Opening the context *after* the value
exists does not restore the bits.

`mp.nstr(raw, 30)` on such a value prints 30 digits and looks like content —
that is the exact binary value's decimal expansion, not precision.

**Compare two RUNS, not a value against its own cast.** The honest instrument
is the whole producer at ambient dps against the whole producer inside
`workdps`, diffed.

_Converted 2026-12-27 from `.claude/agent-memory/compute-precision-auditor/measurement-hygiene-traps.md` (owner card "Traps and stable facts only")._
