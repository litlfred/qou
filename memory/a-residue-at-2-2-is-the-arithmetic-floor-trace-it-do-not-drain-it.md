---
$schema: folio-memory/v1
id: a-residue-at-2-2-is-the-arithmetic-floor-trace-it-do-not-drain-it
label: trap
summary: "a residue at 2⁻⁵⁴ / 2⁻⁵⁵ is the arithmetic floor; trace it, do not drain it"
createdAt: 2026-12-26
processes:
  - Process_ComputeQA
  - Process_WitnessRefresh
references:
  - kind: agent
    id: compute-precision-auditor
---
`5.551115123125783e-17` is `2⁻⁵⁴`; `2.7755575615628914e-17` is `2⁻⁵⁵`. When a
"structural identity check" reports one of these, the number is measuring the
**rounding**, not the identity. Follow it to the producer before touching it.

Worked case: `onepb`'s `structural_max_non_anchor_delta_ppb` ← `codata-
reconciliation`'s `α₂ − z²` row ← `alpha/alpha_k_jones_markov_h3.py`, which is
**numpy float64 end to end** — `float(np.trace(M))` for the χ_λ table and
`np.linalg.solve` for the y_λ weights. There is no exact source to carry, so
there is nothing to serialize. It was left a float, with the reasoning written
at the *read site* so the next agent does not pad it.

_Converted 2026-12-27 from `.claude/agent-memory/compute-precision-auditor/draining-raw-float64.md` (owner card "Traps and stable facts only")._
