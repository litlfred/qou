import QOU.Transcendental.MassTheory.CategoricalMassAtOneReal.CellMassEq

/-!
# `CategoricalMassAtOneReal`, step 2 of 3: `hbar_log_bounds`

Split from `QOU.Transcendental.MassTheory.CategoricalMassAtOneReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `CategoricalMassAtOneReal.lean`.

Archimedean step: T3 hbar_log_bounds
-/

namespace QOU.MassTheory.CategoricalMassAtOne

/-- For `q ≥ 1`, `0 ≤ (1 - 1/q) log q ≤ (q - 1)²`. -/
theorem hbar_log_bounds (q : ℝ) (hq : 1 ≤ q) :
    0 ≤ (1 - 1 / q) * Real.log q ∧ (1 - 1 / q) * Real.log q ≤ (q - 1) ^ 2 := by
  have := hbar_cut_bounds hq (isUnit_iff_ne_zero.mpr (by linarith)) (Real.log_nonneg hq)
    (Real.log_le_sub_one_of_pos (by linarith))
  simpa only [Ring.inverse_eq_inv', one_div] using this

end QOU.MassTheory.CategoricalMassAtOne
