import QOU.Transcendental.MathlibExt.ReebFlow.TimeSlots.ClockEqOne

/-!
# TimeSlots, step 7 of 10: `σ_mem`

The overview is in the first step, `QOU.Transcendental.MathlibExt.ReebFlow.TimeSlots.HasDerivAtF`.

Archimedean step: T3 σ_mem
-/

set_option autoImplicit false

open Set MeasureTheory Complex

open scoped ContDiff

noncomputable section

namespace MathlibExt.TimeSlots

theorem σ_mem {n j : ℕ} (hj : j < n) {θ : ℝ} (h0 : 0 ≤ θ) (h1 : θ ≤ 2 * Real.pi) :
    σ n j θ ∈ Icc (0 : ℝ) 1 := by
  rcases le_total θ Real.pi with h | h
  · rw [σ_eq hj h0 h]; exact F_mem _ _ _
  · rw [σ_eq_one hj h h1]; simp

end MathlibExt.TimeSlots

end
