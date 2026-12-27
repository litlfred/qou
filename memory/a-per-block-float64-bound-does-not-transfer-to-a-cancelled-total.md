---
$schema: folio-memory/v1
id: a-per-block-float64-bound-does-not-transfer-to-a-cancelled-total
label: trap
summary: "a per-block float64 bound does NOT transfer to a cancelled total"
createdAt: 2026-12-26
processes:
  - Process_ComputeQA
  - Process_WitnessRefresh
references:
  - kind: agent
    id: compute-precision-auditor
---
PR #7237 reported the `μ_λ` gap as "2.54432e-16, the floor of float64, so it bounds
the damage". True **per block** and false for the accumulated per-atom total: at
`k_exact = 4` the ⁸Be gated total moved **8.44e-16** (3.8× eps) and its ungated total
**6.66e-15** (30×), because that total is 1.3e-3 MeV assembled from O(1)
contributions. **Absolute** shifts were ~1e-17 MeV everywhere, including there — so
report both, and say which one the "floor" claim is about. Neither direction rescues
the old value: agreement at the floor never was evidence of correct rounding.

_Converted 2026-12-27 from `.claude/agent-memory/compute-precision-auditor/memory-traps.md` (owner card "Traps and stable facts only")._
