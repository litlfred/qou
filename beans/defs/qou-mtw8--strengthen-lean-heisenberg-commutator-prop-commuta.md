---
# qou-mtw8
$schema: bean/1.0.0
title: 'Strengthen Lean: heisenberg-commutator-prop — commutator values and limits, not rfl'
status: completed
type: task
tags:
    - lean
created_at: 2026-12-08T00:26:58Z
updated_at: 2026-12-22T10:16:07Z
parent: qou-u3jb
---

heisenberg_commutator is rfl from the definition of hbarQ, and the two limits are only the evaluations hbarOfInv 1 = 0 and hbarOfInv 0 = 1. State the commutator values J·ħ at q = 1 and at u = q⁻¹ = 0, and over ℝ prove Tendsto (fun q => J * (1 − q⁻¹)) at q → 1 to 0 and at q → ∞ to J, plus monotonicity of 1 − q⁻¹ on q ≥ 1, so the Lean carries the limit claims of the original statement.

## 2026-12-22T10:16Z thread "Drain the exposition backlog lane"

Settled on main at 11ee557d6c by the restated block. prop:heisenberg-commutator now states an operator identity instead of limits, and the Lean carries it: `qHeisenberg_relation` (P̂X̂ - q⁻¹X̂P̂ = Jħ_q·Id, the lean.ref), `qHeisenberg_classical` (q = 1 gives 0) and `qHeisenberg_maximal` (u = 0 gives J·Id). The Tendsto lemmas asked for here belonged to the old limit wording, which the statement no longer has.
