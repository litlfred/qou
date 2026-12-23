import QOU.Transcendental.MathlibExt.ReebFlow.TimeSlots.ClockEqZero

/-!
# TimeSlots, step 9 of 10: `σ_order`

The overview is in the first step, `QOU.Transcendental.MathlibExt.ReebFlow.TimeSlots.HasDerivAtF`.

Archimedean step: T3 σ_order
-/

set_option autoImplicit false

open Set MeasureTheory Complex

open scoped ContDiff

noncomputable section

namespace MathlibExt.TimeSlots

/-- **The slots are used one after the other.** A slot starts after the earlier ones are finished. -/
theorem σ_order {n i j : ℕ} (hij : i < j) (hj : j < n) {θ : ℝ} (h0 : 0 ≤ θ) (h1 : θ ≤ 2 * Real.pi)
    (h : σ n i θ ≠ 1) : σ n j θ = 0 := by
  have hi := hij.trans hj
  rcases le_total θ Real.pi with hθ | hθ
  · rw [σ_eq hi h0 hθ] at h
    rw [σ_eq hj h0 hθ]
    have h2 : -Real.cos θ < right n i := by
      by_contra hn; exact h (F_eq_one (not_lt.1 hn))
    exact F_eq_zero (by linarith [right_lt_left (n := n) hij])
  · exact absurd (σ_eq_one hi hθ h1) h

end MathlibExt.TimeSlots

end
