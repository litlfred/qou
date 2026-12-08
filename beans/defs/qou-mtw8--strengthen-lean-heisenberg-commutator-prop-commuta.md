---
# qou-mtw8
$schema: bean/1.0.0
title: 'Strengthen Lean: heisenberg-commutator-prop — commutator values and limits, not rfl'
status: todo
type: task
tags:
    - lean
created_at: 2026-12-08T00:26:58Z
updated_at: 2026-12-08T00:26:58Z
parent: qou-u3jb
---

heisenberg_commutator is rfl from the definition of hbarQ, and the two limits are only the evaluations hbarOfInv 1 = 0 and hbarOfInv 0 = 1. State the commutator values J·ħ at q = 1 and at u = q⁻¹ = 0, and over ℝ prove Tendsto (fun q => J * (1 − q⁻¹)) at q → 1 to 0 and at q → ∞ to J, plus monotonicity of 1 − q⁻¹ on q ≥ 1, so the Lean carries the limit claims of the original statement.
