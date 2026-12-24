import QOU.Transcendental.QCalculus.HadamardMinimumModulus.SeparatedOfNormEq

/-!
# `HadamardMinimumModulus`, step 10 of 15: `growthD_nonneg`

Split from `QOU.Transcendental.QCalculus.HadamardMinimumModulus` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 growthD_nonneg
-/

namespace QOU.Mathlib.HadamardMinimumModulus

open HadamardFactorization
open QOU.Mathlib.CanonicalProductGrowth
open WeierstrassFactorEstimate (expSum)

theorem growthD_nonneg (p : ℕ) {σ τ C S : ℝ} (hσ : 0 ≤ σ) (hστ : σ < τ) (hC : 0 ≤ C)
    (hS : 0 ≤ S) : 0 ≤ growthD p σ τ C S := by
  unfold growthD
  have hε : 0 < τ - σ := by linarith
  have : 0 ≤ (σ + 1) * 2 ^ σ * S * (2 ^ (τ - σ) / (τ - σ)) := by
    have : 0 ≤ σ + 1 := by linarith
    positivity
  have : 0 ≤ (2 + p * 2 ^ (p + 1)) * S := by positivity
  linarith

end QOU.Mathlib.HadamardMinimumModulus
