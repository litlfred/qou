import QOU.Transcendental.MathlibExt.TwoLevelSummation.Phi.BorelCoeffAddTwo

/-!
# The `q`-Borel transform of the square of the `q`-Euler series: `norm_borelCoeff_le`

A step of `Phi`.

Archimedean step: T2 norm_borelCoeff_le
-/

set_option autoImplicit false

namespace MathlibExt.TwoLevel

open Finset Filter Topology LaplaceKernel

theorem norm_borelCoeff_le {q : ℂ} (hq : 1 < ‖q‖) (m : ℕ) : ‖borelCoeff q m‖ ≤ m + 1 := by
  have hq0 : q ≠ 0 := norm_pos_iff.1 (by linarith)
  induction m using Nat.twoStepInduction with
  | zero => simp [borelCoeff, coeff_sq_zero]
  | one => simp [borelCoeff, coeff_sq_one]; norm_num
  | more m ih _ =>
    rw [borelCoeff_add_two hq0]
    refine (norm_add_le _ _).trans ?_
    rw [norm_mul, norm_inv, norm_pow]
    have h1 : (‖q‖ ^ (m + 1))⁻¹ ≤ 1 := inv_le_one_of_one_le₀ (one_le_pow₀ hq.le)
    have := mul_le_of_le_one_left (norm_nonneg (borelCoeff q m)) h1
    push_cast; norm_num; linarith

end MathlibExt.TwoLevel
