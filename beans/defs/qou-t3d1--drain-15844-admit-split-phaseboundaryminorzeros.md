---
# qou-t3d1
$schema: bean/1.0.0
title: 'Drain the 15844 admit: split PhaseBoundaryMinorZeros (matrix-use 2, per-theorem 3)'
status: todo
type: task
priority: normal
tags:
    - strangler-admit
created_at: 2026-12-19T15:00:00Z
updated_at: 2026-12-19T15:00:00Z
parent: qou-t3cf
---

On 2026-12-19 at 14:50Z the owner tapped "Admit temporarily, then drain" on the card in the thread "Write proof sketches as full proofs". This followed the owner's ruling at 13:38Z: "Not permanent admit on strangulations. Need to fix once others land."

Admitted in PR 15844:
- `docs/audits/matrix-use-baseline.json`: `lean/QOU/Transcendental/Confinement/PhaseBoundaryMinorZeros.lean` type 2.
- `docs/audits/transcendental-per-theorem-baseline.json`: the same module, debt 3.

Drain, once the other PRs have landed:
- Move `laurent_unitZeros_finite`, `principalMinor_unitZeros_finite` and `principalMinor_zeros_gt_one_finite` to a Core module over a domain.
- State the minors through the End or Gram route. Case 4 of the matrix-to-end skill may keep Matrix; if it does, ask the owner.
- Run `--shrink` on both baselines.
