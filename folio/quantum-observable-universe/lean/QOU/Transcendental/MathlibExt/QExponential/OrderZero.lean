/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.MathlibExt.QExponential.SummableFactorialMulCoeff

/-!
# The `q`-exponential, step 29 of 29: `order_zero`

Each module carries one archimedean step (issue #12834). The overview is in
`QOU/Transcendental/MathlibExt/QExponential.lean`; the formal identities are in
`MathlibExt/QExponentialFormal.lean`, over a commutative ring.

Archimedean step: T1 order_zero
-/

set_option autoImplicit false

open Filter Topology Finset

open scoped ENNReal NNReal

namespace MathlibExt.QExponential

variable {𝕜 : Type*} [NontriviallyNormedField 𝕜]

/-- **Order zero.** For `1 < ‖q‖` and every `ε > 0` the `q`-exponential is `O(exp ‖x‖^ε)`, and so is the
sum of the absolute values of its terms. -/
theorem order_zero {q : 𝕜} (hq : 1 < ‖q‖) {ε : ℝ} (hε : 0 < ε) :
    ∃ C, ∀ x : 𝕜, Summable (fun n => ‖coeff q n * x ^ n‖) ∧
      ∑' n, ‖coeff q n * x ^ n‖ ≤ C * Real.exp (‖x‖ ^ ε) := by
  obtain ⟨m, hm⟩ := exists_nat_gt ε⁻¹
  have hm0 : (0 : ℝ) < m := (inv_pos.mpr hε).trans hm
  have hmN : m ≠ 0 := by rintro rfl; simp at hm0
  have hs := summable_factorial_mul_coeff hq m
  refine ⟨∑' n, ((m * n).factorial : ℝ) * ‖coeff q n‖, fun x => ?_⟩
  have key : ∀ n, ‖coeff q n * x ^ n‖
      ≤ ((m * n).factorial : ℝ) * ‖coeff q n‖ * Real.exp (‖x‖ ^ ε) := by
    intro n
    have h1 : ‖x‖ ^ n ≤ (m * n).factorial * Real.exp (‖x‖ ^ ε) := by
      have hf1 : (1 : ℝ) ≤ (m * n).factorial := by exact_mod_cast (m * n).factorial_pos
      rcases le_total ‖x‖ 1 with hx | hx
      · calc ‖x‖ ^ n ≤ 1 := pow_le_one₀ (norm_nonneg _) hx
          _ ≤ 1 * 1 := by norm_num
          _ ≤ _ := mul_le_mul hf1 (Real.one_le_exp (by positivity)) zero_le_one (by positivity)
      · set y := ‖x‖ ^ ((m : ℝ)⁻¹) with hy
        have hy0 : 0 ≤ y := by positivity
        have h2 : ‖x‖ ^ n = y ^ (m * n) := by
          rw [pow_mul, hy, Real.rpow_inv_natCast_pow (norm_nonneg _) hmN]
        have h3 : y ≤ ‖x‖ ^ ε := Real.rpow_le_rpow_of_exponent_le hx (inv_le_of_inv_le₀ hε hm.le)
        have h4 := Real.pow_div_factorial_le_exp y hy0 (m * n)
        rw [div_le_iff₀ (by positivity), mul_comm (Real.exp y)] at h4
        rw [h2]
        exact h4.trans (mul_le_mul_of_nonneg_left (Real.exp_le_exp.mpr h3) (by positivity))
    rw [norm_mul, norm_pow, mul_comm ((m * n).factorial : ℝ), mul_assoc]
    exact mul_le_mul_of_nonneg_left h1 (norm_nonneg _)
  have hs' := hs.mul_right (Real.exp (‖x‖ ^ ε))
  have h5 := Summable.of_nonneg_of_le (fun n => norm_nonneg _) key hs'
  exact ⟨h5, (h5.tsum_le_tsum key hs').trans_eq (hs.tsum_mul_right _)⟩

end MathlibExt.QExponential
