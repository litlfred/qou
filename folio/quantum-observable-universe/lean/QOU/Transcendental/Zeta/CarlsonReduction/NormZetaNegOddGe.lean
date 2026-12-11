import QOU.Transcendental.Zeta.CarlsonReduction.BernoulliLower

/-!
# `CarlsonReduction`, step 10 of 11: `norm_zeta_neg_odd_ge`

Split from `QOU.Transcendental.Zeta.CarlsonReduction` so that each module carries one archimedean step
(issue #12834). The file's overview is in `CarlsonReduction.lean`.

Archimedean step: T3 norm_zeta_neg_odd_ge
-/

namespace QOU.Transcendental.Zeta.CarlsonReduction
open Complex Filter Topology

/-- `‖ζ(−(2j+1))‖ ≥ (2j+1)! / (π·(2π)^{2j+1})`. -/
theorem norm_zeta_neg_odd_ge (j : ℕ) :
    ((2 * j + 1).factorial : ℝ) / (Real.pi * (2 * Real.pi) ^ (2 * j + 1)) ≤
      ‖riemannZeta (-((2 * j + 1 : ℕ) : ℂ))‖ := by
  have hk : j + 1 ≠ 0 := by omega
  have hb := bernoulli_lower hk
  rw [riemannZeta_neg_nat_eq_bernoulli]
  have e2 : 2 * j + 1 + 1 = 2 * (j + 1) := by ring
  rw [e2, norm_div, norm_mul, norm_pow, norm_neg, norm_one, one_pow, one_mul]
  have hn : ‖(((2 * j + 1 : ℕ) : ℂ) + 1)‖ = 2 * (j + 1) := by
    rw [show (((2 * j + 1 : ℕ) : ℂ) + 1) = ((2 * (j + 1) : ℕ) : ℝ) by push_cast; ring]
    rw [Complex.norm_real, Real.norm_eq_abs, abs_of_nonneg (by positivity)]
    push_cast; ring
  rw [hn, show ‖((bernoulli (2 * (j + 1)) : ℚ) : ℂ)‖ = |(bernoulli (2 * (j + 1)) : ℝ)| by
    rw [← Complex.ofReal_ratCast, Complex.norm_real, Real.norm_eq_abs]]
  have hf : ((2 * (j + 1)).factorial : ℝ) = (2 * (j + 1)) * (2 * j + 1).factorial := by
    rw [show 2 * (j + 1) = (2 * j + 1) + 1 by ring, Nat.factorial_succ]; push_cast; ring
  rw [hf] at hb
  have hp : (0 : ℝ) < Real.pi * (2 * Real.pi) ^ (2 * j + 1) := by positivity
  have hpow : (2 : ℝ) ^ (2 * (j + 1) - 1) * Real.pi ^ (2 * (j + 1)) =
      Real.pi * (2 * Real.pi) ^ (2 * j + 1) := by
    rw [show 2 * (j + 1) - 1 = 2 * j + 1 by omega, show 2 * (j + 1) = (2 * j + 1) + 1 by ring,
      mul_pow, pow_succ]; ring
  rw [hpow] at hb
  rw [div_le_div_iff₀ hp (by positivity)]
  nlinarith [hb]

end QOU.Transcendental.Zeta.CarlsonReduction
