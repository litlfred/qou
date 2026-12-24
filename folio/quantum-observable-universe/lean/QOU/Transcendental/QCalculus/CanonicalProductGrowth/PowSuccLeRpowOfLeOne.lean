import QOU.Transcendental.QCalculus.CanonicalProductGrowth.OneLeGrowthConst

/-!
# `CanonicalProductGrowth`, step 4 of 14: `pow_succ_le_rpow_of_le_one`

Split from `QOU.Transcendental.QCalculus.CanonicalProductGrowth` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 pow_succ_le_rpow_of_le_one
-/

namespace QOU.Mathlib.CanonicalProductGrowth

open HadamardFactorization
open WeierstrassFactorEstimate (expSumR re_expSum_le)

/-- For `0 ≤ x ≤ 1` and `σ ≤ p + 1` (with `0 ≤ σ`), `x^{p+1} ≤ x^σ`. -/
theorem pow_succ_le_rpow_of_le_one {x σ : ℝ} (p : ℕ) (hx0 : 0 ≤ x) (hx1 : x ≤ 1)
    (hσ0 : 0 ≤ σ) (hσp : σ ≤ (p : ℝ) + 1) : x ^ (p + 1) ≤ x ^ σ := by
  have hcast : x ^ (p + 1) = x ^ ((p : ℝ) + 1) := by
    rw [← Real.rpow_natCast]; push_cast; ring_nf
  rw [hcast]
  exact Real.rpow_le_rpow_of_exponent_ge' hx0 hx1 hσ0 hσp

end QOU.Mathlib.CanonicalProductGrowth
