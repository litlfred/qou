import QOU.Transcendental.MathlibExt.ReebFlow.TimeSlots.ClockMem

/-!
# TimeSlots, step 8 of 10: `σ_eq_zero`

The overview is in the first step, `QOU.Transcendental.MathlibExt.ReebFlow.TimeSlots.HasDerivAtF`.

Archimedean step: T3 σ_eq_zero
-/

set_option autoImplicit false

open Set MeasureTheory Complex

open scoped ContDiff

noncomputable section

namespace MathlibExt.TimeSlots

/-- Nothing happens for `θ ≤ π / 3`. -/
theorem σ_eq_zero {n j : ℕ} (hj : j < n) {θ : ℝ} (h0 : 0 ≤ θ) (h1 : θ ≤ Real.pi / 3) :
    σ n j θ = 0 := by
  rw [σ_eq hj h0 (by linarith [Real.pi_pos])]
  refine F_eq_zero ?_
  have : Real.cos (Real.pi / 3) ≤ Real.cos θ :=
    Real.cos_le_cos_of_nonneg_of_le_pi h0 (by linarith [Real.pi_pos]) h1
  rw [Real.cos_pi_div_three] at this
  linarith [left_gt n j]

end MathlibExt.TimeSlots

end
