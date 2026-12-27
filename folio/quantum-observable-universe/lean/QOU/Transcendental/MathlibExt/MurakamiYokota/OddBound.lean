import Mathlib.Analysis.SpecialFunctions.Exponential
import Mathlib.Analysis.Complex.Exponential
import MathlibExt.OddProducts
import QOU.Transcendental.MathlibExt.MurakamiYokota.Sum

/-!
# A lower bound for products of odd integers

The bound `(2 r/e)^r ≤ 2 r · 1 · 3 ⋯ (2 r - 1)`.

-- Ref: [murakami-h2011] https://arxiv.org/abs/1102.3530 (Thm 1.2)

Archimedean step: T1 pow_exp_le_oddProd
-/

set_option autoImplicit false

open MathlibExt.OddProducts

namespace MathlibExt.MurakamiYokota

/-- `(2 r/e)^r ≤ 2 r · 1 · 3 ⋯ (2 r - 1)`. -/
theorem pow_exp_le_oddProd {r : ℕ} (hr : 0 < r) :
    (2 * (r : ℝ) * Real.exp (-1)) ^ r ≤ 2 * r * (oddProd r : ℝ) := by
  obtain ⟨n, rfl⟩ : ∃ n, r = n + 1 := ⟨r - 1, by omega⟩
  have h1 : (2 : ℝ) ^ (n + 1) * ((n + 1).factorial : ℝ) ≤
      2 * ((n + 1 : ℕ) : ℝ) * (oddProd (n + 1) : ℝ) := by
    exact_mod_cast two_pow_mul_factorial_le n
  refine le_trans ?_ h1
  have h2 := Real.pow_div_factorial_le_exp ((n + 1 : ℕ) : ℝ) (by positivity) (n + 1)
  rw [div_le_iff₀ (by positivity)] at h2
  rw [mul_assoc, mul_pow, mul_pow, ← Real.exp_nat_mul, mul_neg_one, Real.exp_neg, ← div_eq_mul_inv]
  gcongr
  rw [div_le_iff₀ (Real.exp_pos _), mul_comm]
  exact h2

end MathlibExt.MurakamiYokota
