/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.MathlibExt.QExponential.TendstoFactorialDiv

/-!
# The `q`-exponential, step 27 of 28: `summable_factorial_mul_coeff`

Each module carries one archimedean step (issue #12834). The overview is in
`QOU/Transcendental/MathlibExt/QExponential.lean`; the formal identities are in
`MathlibExt/QExponentialFormal.lean`, over a commutative ring.

Archimedean step: T1 summable_factorial_mul_coeff
-/

set_option autoImplicit false

open Filter Topology Finset

open scoped ENNReal NNReal

namespace MathlibExt.QExponential

variable {𝕜 : Type*} [NontriviallyNormedField 𝕜]

/-- For `1 < ‖q‖` the coefficients of the `q`-exponential beat every `(m n)!`. -/
theorem summable_factorial_mul_coeff {q : 𝕜} (hq : 1 < ‖q‖) (m : ℕ) :
    Summable fun n => ((m * n).factorial : ℝ) * ‖coeff q n‖ := by
  have hne := factorial_ne_zero (pow_ne_one_of_one_lt hq)
  have hc : ∀ n, ‖coeff q n‖ ≠ 0 := fun n => norm_ne_zero_iff.mpr (inv_ne_zero (hne n))
  have hf : ∀ n : ℕ, ((m * n).factorial : ℝ) ≠ 0 := fun n => by exact_mod_cast (m * n).factorial_ne_zero
  have h1q : (1 : 𝕜) - q ≠ 0 := fun h => by
    rw [← sub_eq_zero.mp h, norm_one] at hq
    exact lt_irrefl _ hq
  have hD : 0 < ‖1 - q‖ := norm_pos_iff.mpr h1q
  have hq0 : 0 < ‖q‖ := one_pos.trans hq
  set δ : ℝ := (1 - ‖q‖⁻¹) / ‖1 - q‖ with hδ
  have hδ0 : 0 < δ := div_pos (sub_pos.mpr (inv_lt_one_of_one_lt₀ hq)) hD
  have hbr : ∀ n, δ * ‖q‖ ^ (n + 1) ≤ ‖bracket q (n + 1)‖ := fun n => by
    have h1 : ‖q‖ ^ (n + 1) - 1 ≤ ‖1 - q‖ * ‖bracket q (n + 1)‖ := by
      rw [← norm_mul, one_sub_mul_bracket, ← norm_pow, ← norm_one (α := 𝕜), norm_sub_rev]
      exact norm_sub_norm_le _ _
    have h2 : (1 - ‖q‖⁻¹) * ‖q‖ ^ (n + 1) ≤ ‖q‖ ^ (n + 1) - 1 := by
      have h3 : ‖q‖⁻¹ * ‖q‖ ^ (n + 1) = ‖q‖ ^ n := by
        rw [pow_succ', inv_mul_cancel_left₀ hq0.ne']
      have h4 : 1 ≤ ‖q‖ ^ n := one_le_pow₀ hq.le
      rw [sub_mul, one_mul, h3]
      linarith
    rw [hδ, div_mul_eq_mul_div, div_le_iff₀ hD, mul_comm ‖bracket q (n + 1)‖]
    exact h2.trans h1
  refine summable_of_ratio_test_tendsto_lt_one zero_lt_one
    (Eventually.of_forall fun n => mul_ne_zero (hf n) (hc n)) ?_
  have hlim : Tendsto (fun n : ℕ => (m : ℝ) ^ m * δ⁻¹ * (((n + 1 : ℕ) : ℝ) ^ m / ‖q‖ ^ (n + 1))) atTop (𝓝 0) := by
    have := ((tendsto_pow_const_div_const_pow_of_one_lt m hq).comp (tendsto_add_atTop_nat 1)).const_mul
      ((m : ℝ) ^ m * δ⁻¹)
    rwa [mul_zero] at this
  refine squeeze_zero (fun n => by positivity) (fun n => ?_) hlim
  have hfac : ((m * (n + 1)).factorial : ℝ) ≤ (m * n).factorial * ((m : ℝ) * ((n + 1 : ℕ) : ℝ)) ^ m := by
    have h1 : (m * (n + 1)).factorial ≤ (m * n).factorial * (m * (n + 1)) ^ m := by
      rw [mul_add, mul_one, ← Nat.factorial_mul_ascFactorial]
      exact Nat.mul_le_mul_left _ (Nat.ascFactorial_le_pow_add _ _)
    exact_mod_cast h1
  have hbr0 : 0 < δ * ‖q‖ ^ (n + 1) := by positivity
  have h2 : ‖coeff q (n + 1)‖ = ‖coeff q n‖ * ‖bracket q (n + 1)‖⁻¹ := by
    rw [← coeff_ratio hne n, mul_div_cancel₀ _ (hc n)]
  have hf' : (0 : ℝ) < (m * n).factorial := by exact_mod_cast (m * n).factorial_pos
  have hc' : 0 < ‖coeff q n‖ := (norm_nonneg _).lt_of_ne' (hc n)
  rw [Real.norm_of_nonneg (by positivity), Real.norm_of_nonneg (by positivity), h2,
    div_le_iff₀ (by positivity)]
  calc ((m * (n + 1)).factorial : ℝ) * (‖coeff q n‖ * ‖bracket q (n + 1)‖⁻¹)
      ≤ ((m * n).factorial * ((m : ℝ) * ((n + 1 : ℕ) : ℝ)) ^ m) * (‖coeff q n‖ * (δ * ‖q‖ ^ (n + 1))⁻¹) := by
        refine mul_le_mul hfac ?_ (by positivity) (by positivity)
        exact mul_le_mul_of_nonneg_left (inv_anti₀ hbr0 (hbr n)) hc'.le
    _ = _ := by
        rw [mul_pow, mul_inv, div_eq_mul_inv]
        ring

end MathlibExt.QExponential
