import QOU.Transcendental.MathlibExt.TwoLevelSummation.Phi.SummableBorelCoeff

/-!
# The `q`-Borel transform of the square of the `q`-Euler series: `tsum_borelCoeff_step`

A step of `Phi`.

Archimedean step: T2 tsum_borelCoeff_step
-/

set_option autoImplicit false

namespace MathlibExt.TwoLevel

open Finset Filter Topology LaplaceKernel

/-- `D(ξ) = (1 + ξ)/(1 - ξ) + q⁻¹ ξ² D(ξ/q)`. -/
theorem tsum_borelCoeff_step {q ξ : ℂ} (hq : 1 < ‖q‖) (hξ : ‖ξ‖ < 1) :
    ∑' m, borelCoeff q m * ξ ^ m =
      (1 + ξ) / (1 - ξ) + q⁻¹ * ξ ^ 2 * ∑' m, borelCoeff q m * (ξ / q) ^ m := by
  have hq0 : q ≠ 0 := norm_pos_iff.1 (by linarith)
  have hs := (summable_borelCoeff hq hξ).of_norm
  have hξ' : ‖ξ / q‖ < 1 := by
    rw [norm_div]; exact (div_le_self (norm_nonneg _) hq.le).trans_lt hξ
  have hs' := (summable_borelCoeff hq hξ').of_norm
  have h1 : (1 : ℂ) - ξ ≠ 0 := sub_ne_zero.2 fun h => by rw [← h, norm_one] at hξ; exact hξ.false
  have hg := tsum_geometric_of_norm_lt_one hξ
  have hgs := summable_geometric_of_norm_lt_one hξ
  rw [← hs.sum_add_tsum_nat_add 2]
  have e : ∀ m, borelCoeff q (m + 2) * ξ ^ (m + 2) =
      2 * ξ ^ 2 * ξ ^ m + q⁻¹ * ξ ^ 2 * (borelCoeff q m * (ξ / q) ^ m) := fun m => by
    rw [borelCoeff_add_two hq0, div_pow, pow_succ q m]; field_simp
    try ring
  simp only [e]
  rw [(hgs.mul_left _).tsum_add (hs'.mul_left _), tsum_mul_left, tsum_mul_left, hg]
  simp only [sum_range_succ, range_zero, sum_empty, borelCoeff, coeff_sq_zero, coeff_sq_one]
  field_simp
  ring

end MathlibExt.TwoLevel
