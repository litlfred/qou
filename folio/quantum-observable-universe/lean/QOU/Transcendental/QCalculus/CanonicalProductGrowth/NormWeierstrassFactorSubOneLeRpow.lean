import QOU.Transcendental.QCalculus.CanonicalProductGrowth.NormDivRpow

/-!
# `CanonicalProductGrowth`, step 8 of 14: `norm_weierstrassFactor_sub_one_le_rpow`

Split from `QOU.Transcendental.QCalculus.CanonicalProductGrowth` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 norm_weierstrassFactor_sub_one_le_rpow
-/

namespace QOU.Mathlib.CanonicalProductGrowth

open HadamardFactorization
open WeierstrassFactorEstimate (expSumR re_expSum_le)

/-- For `‖w‖ ≤ 1` and `0 ≤ σ ≤ p + 1`, `‖Eₚ(w) - 1‖ ≤ ‖w‖^σ`. -/
theorem norm_weierstrassFactor_sub_one_le_rpow (p : ℕ) {σ : ℝ} (hσ0 : 0 ≤ σ)
    (hσp : σ ≤ (p : ℝ) + 1) {w : ℂ} (hw : ‖w‖ ≤ 1) :
    ‖weierstrassFactor p w - 1‖ ≤ ‖w‖ ^ σ := by
  rw [norm_sub_rev]
  exact (norm_one_sub_weierstrassFactor_le p hw).trans
    (pow_succ_le_rpow_of_le_one p (norm_nonneg w) hw hσ0 hσp)

end QOU.Mathlib.CanonicalProductGrowth
