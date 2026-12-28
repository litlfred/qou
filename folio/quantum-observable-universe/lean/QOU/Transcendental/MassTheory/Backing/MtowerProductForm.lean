/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import Mathlib.Analysis.SpecialFunctions.Complex.LogBounds
import Mathlib.Analysis.SpecificLimits.Normed

/-!
# The product form of the `q`-dilogarithm

For complex `q` with `|q| > 1` and complex `x` with `|x| < |q|`, with `h = q − q⁻¹` and `[n] = (qⁿ − q⁻ⁿ)/(q − q⁻¹)`,

  `Σ_{n ≥ 1} (−1)ⁿ⁺¹ xⁿ / (n [n]) = h Σ_{m ≥ 0} log (1 + x q^{−(2m+1)})`,

both series converging absolutely. The double series `(−1)ⁿ⁺¹ (x q^{−(2m+1)})ⁿ / n` is dominated by the product of the
geometric series in `|x|/|q|` and in `|q|⁻²`.
-/

set_option autoImplicit false

namespace QOU.Transcendental.MassTheory.Backing.MtowerProductForm

variable {q x : ℂ}

/-- The terms of the double series. -/
noncomputable def term (q x : ℂ) (n m : ℕ) : ℂ := (-1) ^ (n + 1) * (x * q⁻¹ ^ (2 * m + 1)) ^ n / n

/-- `[n]`. -/
noncomputable def qint (q : ℂ) (n : ℕ) : ℂ := (q ^ n - q⁻¹ ^ n) / (q - q⁻¹)

theorem norm_term_le (x : ℂ) (hq : 1 < ‖q‖) (n m : ℕ) :
    ‖term q x n m‖ ≤ (‖x‖ * ‖q‖⁻¹) ^ n * (‖q‖⁻¹ ^ 2) ^ m := by
  have h0 : 0 < ‖q‖ := one_pos.trans hq
  have h1 : ‖q‖⁻¹ ≤ 1 := inv_le_one_of_one_le₀ hq.le
  have h2 : (0 : ℝ) ≤ ‖q‖⁻¹ := inv_nonneg.2 h0.le
  rcases Nat.eq_zero_or_pos n with rfl | hn
  · rw [term, Nat.cast_zero, div_zero, norm_zero]; positivity
  have h3 : ‖term q x n m‖ ≤ ((‖x‖ * ‖q‖⁻¹) * (‖q‖⁻¹ ^ 2) ^ m) ^ n := by
    rw [term, norm_div, norm_mul, norm_pow, norm_neg, norm_one, one_pow, one_mul, norm_pow, norm_mul, norm_pow,
      norm_inv, Complex.norm_natCast, pow_succ, pow_mul, mul_comm ((‖q‖⁻¹ ^ 2) ^ m), ← mul_assoc]
    exact div_le_self (by positivity) (by exact_mod_cast hn)
  refine h3.trans ?_
  rw [mul_pow]
  refine mul_le_mul_of_nonneg_left ?_ (by positivity)
  exact pow_le_of_le_one (by positivity) (pow_le_one₀ (by positivity) (pow_le_one₀ h2 h1)) hn.ne'

/-- The left-hand terms. -/
noncomputable def coeff (q x : ℂ) (n : ℕ) : ℂ := (-1) ^ (n + 1) * x ^ n / (n * qint q n)

/-- The right-hand terms. -/
noncomputable def node (q x : ℂ) (m : ℕ) : ℂ := Complex.log (1 + x * q⁻¹ ^ (2 * m + 1))

end QOU.Transcendental.MassTheory.Backing.MtowerProductForm
