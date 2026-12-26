import QOU.Transcendental.QCalculus.HadamardMinimumModulus.ExponentLeGrowthD

/-!
# `HadamardMinimumModulus`, step 12 of 15: `add_rpow_le_two_rpow_mul`

Split from `QOU.Transcendental.QCalculus.HadamardMinimumModulus` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 add_rpow_le_two_rpow_mul
-/

namespace QOU.Mathlib.HadamardMinimumModulus

open HadamardFactorization
open QOU.Mathlib.CanonicalProductGrowth
open WeierstrassFactorEstimate (expSum)

/-- `(u + M)^τ ≤ 2^τ (u^τ + M^τ)` for `u, M, τ ≥ 0`. -/
theorem add_rpow_le_two_rpow_mul {u M τ : ℝ} (hu : 0 ≤ u) (hM : 0 ≤ M) (hτ : 0 ≤ τ) :
    (u + M) ^ τ ≤ 2 ^ τ * (u ^ τ + M ^ τ) := by
  have huτ : 0 ≤ u ^ τ := Real.rpow_nonneg hu τ
  have hMτ : 0 ≤ M ^ τ := Real.rpow_nonneg hM τ
  have h2 : (0 : ℝ) ≤ 2 ^ τ := Real.rpow_nonneg (by norm_num) τ
  rcases le_total u M with h | h
  · calc (u + M) ^ τ ≤ (2 * M) ^ τ := Real.rpow_le_rpow (by linarith) (by linarith) hτ
      _ = 2 ^ τ * M ^ τ := Real.mul_rpow (by norm_num) hM
      _ ≤ 2 ^ τ * (u ^ τ + M ^ τ) := mul_le_mul_of_nonneg_left (by linarith) h2
  · calc (u + M) ^ τ ≤ (2 * u) ^ τ := Real.rpow_le_rpow (by linarith) (by linarith) hτ
      _ = 2 ^ τ * u ^ τ := Real.mul_rpow (by norm_num) hu
      _ ≤ 2 ^ τ * (u ^ τ + M ^ τ) := mul_le_mul_of_nonneg_left (by linarith) h2

end QOU.Mathlib.HadamardMinimumModulus
