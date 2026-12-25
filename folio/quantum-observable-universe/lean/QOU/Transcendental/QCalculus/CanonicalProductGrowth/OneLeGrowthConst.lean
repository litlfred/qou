import QOU.Transcendental.QCalculus.CanonicalProductGrowth.NormWeierstrassFactorLe

/-!
# `CanonicalProductGrowth`, step 3 of 14: `one_le_growthConst`

Split from `QOU.Transcendental.QCalculus.CanonicalProductGrowth` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 one_le_growthConst
-/

namespace QOU.Mathlib.CanonicalProductGrowth

open HadamardFactorization
open WeierstrassFactorEstimate (expSumR re_expSum_le)

theorem one_le_growthConst (p : ℕ) {σ : ℝ} (hσ : 0 < σ) : 1 ≤ growthConst p σ := by
  unfold growthConst
  have h1 : 0 ≤ (2 : ℝ) ^ σ / σ := by positivity
  have h2 : (0 : ℝ) ≤ p := Nat.cast_nonneg p
  linarith

end QOU.Mathlib.CanonicalProductGrowth
