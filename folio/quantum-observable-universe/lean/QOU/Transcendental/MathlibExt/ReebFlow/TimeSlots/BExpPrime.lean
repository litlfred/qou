import QOU.Transcendental.MathlibExt.ReebFlow.TimeSlots.BExp

/-!
# TimeSlots, step 4 of 10: `b_exp'`

The overview is in the first step, `QOU.Transcendental.MathlibExt.ReebFlow.TimeSlots.HasDerivAtF`.

Archimedean step: T3 b_exp'
-/

set_option autoImplicit false

open Set MeasureTheory Complex

open scoped ContDiff

noncomputable section

namespace MathlibExt.TimeSlots

theorem b_exp' (n j : ℕ) {θ : ℝ} (h0 : Real.pi ≤ θ) (h1 : θ ≤ 2 * Real.pi) :
    b n j (cexp (θ * I)) = 0 := by
  have hs : Real.sin θ ≤ 0 := by
    rw [← Real.sin_sub_two_pi]
    exact Real.sin_nonpos_of_nonpos_of_neg_pi_le (by linarith) (by linarith)
  rw [b, exp_ofReal_mul_I_im, Real.smoothTransition.zero_of_nonpos (by linarith)]
  ring

end MathlibExt.TimeSlots

end
