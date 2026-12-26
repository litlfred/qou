import QOU.Transcendental.MathlibExt.ReebFlow.TimeSlots.ClockOrder

/-!
# TimeSlots, step 10 of 10: `σ_of_b_ne_zero`

The overview is in the first step, `QOU.Transcendental.MathlibExt.ReebFlow.TimeSlots.HasDerivAtF`.

Archimedean step: T3 σ_of_b_ne_zero
-/

set_option autoImplicit false

open Set MeasureTheory Complex

open scoped ContDiff

noncomputable section

namespace MathlibExt.TimeSlots

theorem σ_of_b_ne_zero {n j : ℕ} (hj : j < n) {θ : ℝ} (h0 : 0 ≤ θ) (h1 : θ ≤ 2 * Real.pi)
    (h : b n j (cexp (θ * I)) ≠ 0) {i : ℕ} (hi : i < n) :
    (i < j → σ n i θ = 1) ∧ (j < i → σ n i θ = 0) := by
  rcases le_total θ Real.pi with hθ | hθ
  · rw [b_exp hj h0 hθ] at h
    have h2 : left n j < -Real.cos θ ∧ -Real.cos θ < right n j := by
      by_contra hn
      simp only [not_and_or, not_lt] at hn
      exact h (by rw [f_eq_zero hn, zero_mul])
    rw [σ_eq hi h0 hθ]
    exact ⟨fun hij => F_eq_one (by linarith [right_lt_left (n := n) hij]),
      fun hij => F_eq_zero (by linarith [right_lt_left (n := n) hij])⟩
  · exact absurd (b_exp' n j hθ h1) h

end MathlibExt.TimeSlots

end
