import QOU.Transcendental.QCalculus.HadamardMinimumModulus.TwoLeMinModConst

/-!
# `HadamardMinimumModulus`, step 5 of 15: `pow_le_two_mul_rpow`

Split from `QOU.Transcendental.QCalculus.HadamardMinimumModulus` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 pow_le_two_mul_rpow
-/

namespace QOU.Mathlib.HadamardMinimumModulus

open HadamardFactorization
open QOU.Mathlib.CanonicalProductGrowth
open WeierstrassFactorEstimate (expSum)

/-- For `0 < t`, `p ≤ σ ≤ p + 1` and `t ≥ 1/2`: `t^p ≤ 2 t^σ`. -/
theorem pow_le_two_mul_rpow {t σ : ℝ} {p : ℕ} (ht : 1 / 2 ≤ t) (hpσ : (p : ℝ) ≤ σ)
    (hσp : σ ≤ (p : ℝ) + 1) : t ^ p ≤ 2 * t ^ σ := by
  have ht0 : 0 ≤ t := by linarith
  have hσ0 : 0 ≤ σ := le_trans (Nat.cast_nonneg p) hpσ
  rcases le_or_gt 1 t with h1 | h1
  · have : t ^ p ≤ t ^ σ := by
      rw [← Real.rpow_natCast]
      exact Real.rpow_le_rpow_of_exponent_le h1 hpσ
    have : 0 ≤ t ^ σ := Real.rpow_nonneg ht0 σ
    linarith
  · have hs := pow_succ_le_rpow_of_le_one p ht0 h1.le hσ0 hσp
    rw [pow_succ] at hs
    have : 0 ≤ t ^ p := by positivity
    nlinarith

end QOU.Mathlib.HadamardMinimumModulus
