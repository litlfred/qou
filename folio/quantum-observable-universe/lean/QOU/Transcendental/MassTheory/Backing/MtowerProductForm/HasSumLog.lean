import QOU.Transcendental.MassTheory.Backing.MtowerProductForm.HasSumNodes

/-!
# `MtowerProductForm`, step 3 of 8: `hasSum_log`

Split from `QOU.Transcendental.MassTheory.Backing.MtowerProductForm` so that each module carries one archimedean step.
The file's overview is in `MtowerProductForm.lean`. Statement and proof unchanged.

Archimedean step: T3 hasSum_log
-/

set_option autoImplicit false

namespace QOU.Transcendental.MassTheory.Backing.MtowerProductForm
variable {q x : ℂ}

/-- The sum over the powers of `x`. -/
theorem hasSum_log (hx : ‖x‖ < ‖q‖) (hq : 1 < ‖q‖) (m : ℕ) :
    HasSum (fun n => term q x n m) (Complex.log (1 + x * q⁻¹ ^ (2 * m + 1))) := by
  have h0 : 0 < ‖q‖ := one_pos.trans hq
  refine Complex.hasSum_taylorSeries_log ?_
  rw [norm_mul, norm_pow, norm_inv, pow_succ', ← mul_assoc]
  have h1 : ‖x‖ * ‖q‖⁻¹ < 1 := by rw [← div_eq_mul_inv, div_lt_one h0]; exact hx
  have h2 : ‖q‖⁻¹ ^ (2 * m) ≤ 1 := pow_le_one₀ (inv_nonneg.2 h0.le) (inv_le_one_of_one_le₀ hq.le)
  exact (mul_le_of_le_one_right (by positivity) h2).trans_lt h1

end QOU.Transcendental.MassTheory.Backing.MtowerProductForm
