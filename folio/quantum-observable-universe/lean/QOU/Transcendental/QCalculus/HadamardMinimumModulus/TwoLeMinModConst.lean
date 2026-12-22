import QOU.Transcendental.QCalculus.HadamardMinimumModulus.NormOneSubMulExpLeNormWeierstrassFactor

/-!
# `HadamardMinimumModulus`, step 4 of 15: `two_le_minModConst`

Split from `QOU.Transcendental.QCalculus.HadamardMinimumModulus` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 two_le_minModConst
-/

namespace QOU.Mathlib.HadamardMinimumModulus

open HadamardFactorization
open QOU.Mathlib.CanonicalProductGrowth
open WeierstrassFactorEstimate (expSum)

theorem two_le_minModConst (p : ℕ) {σ r : ℝ} (hσ : 0 ≤ σ) (hr : 1 / 2 ≤ r) :
    2 ≤ minModConst p σ r := by
  unfold minModConst
  have hlog : 0 ≤ Real.log (2 * r) := Real.log_nonneg (by linarith)
  have : 0 ≤ (σ + 1) * 2 ^ σ * Real.log (2 * r) := by positivity
  have : (0 : ℝ) ≤ p * 2 ^ (p + 1) := by positivity
  linarith

end QOU.Mathlib.HadamardMinimumModulus
