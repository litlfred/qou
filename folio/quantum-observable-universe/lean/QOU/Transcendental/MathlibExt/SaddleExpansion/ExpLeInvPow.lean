import Mathlib.Analysis.SpecialFunctions.Exp

/-!
# An exponentially small term is below every inverse power

Bean qou-vlow.

Archimedean step: T3 exists_exp_le_inv_pow
-/

set_option autoImplicit false

namespace GaussianSaddle

/-- An exponentially small term is below every power of `1/t`. -/
theorem exists_exp_le_inv_pow {δ : ℝ} (hδ : 0 < δ) (m : ℕ) :
    ∃ C, 0 ≤ C ∧ ∀ t : ℝ, 1 ≤ t → Real.exp (-t ^ 2 * δ) ≤ C * (t ^ m)⁻¹ := by
  refine ⟨m.factorial / δ ^ m, by positivity, fun t ht => ?_⟩
  have ht0 : 0 < t := one_pos.trans_le ht
  have h1 := Real.pow_div_factorial_le_exp (t ^ 2 * δ) (by positivity) m
  have h2 : t ^ m ≤ (t ^ 2) ^ m := pow_le_pow_left₀ ht0.le (by nlinarith) m
  rw [neg_mul, Real.exp_neg, ← div_eq_mul_inv, div_div, inv_le_comm₀ (Real.exp_pos _)
    (by positivity), inv_div]
  refine le_trans ?_ h1
  rw [mul_pow, mul_comm]
  gcongr

end GaussianSaddle
