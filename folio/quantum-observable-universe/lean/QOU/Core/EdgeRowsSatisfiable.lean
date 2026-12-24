import Mathlib.Tactic
import Mathlib.Data.Complex.Basic
import Mathlib.Algebra.BigOperators.Fin

/-!
# Non-vacuity of the edge-row hypotheses

Moved out of `QOU.Transcendental.StandardModel.OneLoopEdgeLattice` by the per-theorem
strangler (name and namespace unchanged): an explicit witness over `ℤ` and `ℂ`.
-/

set_option autoImplicit false

open scoped BigOperators

namespace QOU.OneLoopEdgeLattice

/-- Non-vacuity: the hypotheses of `edge_rows_sum_zero` are simultaneously
satisfiable, so the theorem is not vacuously true.  (They are not satisfiable at
`m = 0` — with no edges the column sums are `0`, not `2` — which is exactly the
degenerate reading a vacuity audit should rule out.) -/
theorem edge_rows_hypotheses_satisfiable :
    ∃ (G G' G'' : Fin 2 → Fin 1 → ℤ) (z : Fin 1 → ℂ),
      (∀ j, z j ≠ 0) ∧ (∀ j, z j ≠ 1) ∧
      (∀ j, ∑ I, G I j = 2) ∧ (∀ j, ∑ I, G' I j = 2) ∧ (∀ j, ∑ I, G'' I j = 2) :=
  ⟨fun _ _ => 1, fun _ _ => 1, fun _ _ => 1, fun _ => 2,
    by norm_num, by norm_num, by decide, by decide, by decide⟩

end QOU.OneLoopEdgeLattice
