import QOU.Transcendental.MathlibExt.ReebFlow.TimeSlots.HasDerivAtClock

/-!
# TimeSlots, step 3 of 10: `b_exp`

The overview is in the first step, `QOU.Transcendental.MathlibExt.ReebFlow.TimeSlots.HasDerivAtF`.

Archimedean step: T3 b_exp
-/

set_option autoImplicit false

open Set MeasureTheory Complex

open scoped ContDiff

noncomputable section

namespace MathlibExt.TimeSlots

theorem b_exp {n j : ℕ} (hj : j < n) {θ : ℝ} (h0 : 0 ≤ θ) (h1 : θ ≤ Real.pi) :
    b n j (cexp (θ * I)) = f n j (-Real.cos θ) * Real.sin θ := by
  have hs := Real.sin_nonneg_of_nonneg_of_le_pi h0 h1
  rw [b, exp_ofReal_mul_I_re, exp_ofReal_mul_I_im]
  by_cases h : f n j (-Real.cos θ) = 0
  · rw [h]; ring
  · have h2 : left n j < -Real.cos θ ∧ -Real.cos θ < right n j := by
      by_contra hn
      simp only [not_and_or, not_lt] at hn
      exact h (f_eq_zero hn)
    have h3 := left_gt n j
    have h4 := right_lt hj
    rw [Real.smoothTransition.one_of_one_le, one_mul]
    nlinarith [Real.sin_sq_add_cos_sq θ]

end MathlibExt.TimeSlots

end
