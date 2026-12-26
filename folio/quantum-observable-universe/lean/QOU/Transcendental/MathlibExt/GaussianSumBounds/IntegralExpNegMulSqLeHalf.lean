import QOU.Transcendental.MathlibExt.GaussianSumBounds
import Mathlib.Analysis.SpecialFunctions.Gaussian.GaussianIntegral
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.Analysis.SumIntegralComparisons

/-!
# `GaussianSumBounds`, step 2 of 5: `integral_exp_neg_mul_sq_le_half`

Split from `QOU.Transcendental.MathlibExt.GaussianSumBounds` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `GaussianSumBounds.lean`, which holds step 1.

Archimedean step: T1 integral_exp_neg_mul_sq_le_half
-/

namespace MathlibExt
open Real MeasureTheory Set

/-- `∫_0^T e^{−a x²} ≤ ½√(π/a)` for `T ≥ 0`, `a > 0`. -/
theorem integral_exp_neg_mul_sq_le_half {a T : ℝ} (ha : 0 < a) (hT : 0 ≤ T) :
    ∫ x in (0:ℝ)..T, Real.exp (-a * x ^ 2) ≤ √(π / a) / 2 := by
  rw [intervalIntegral.integral_of_le hT, ← integral_gaussian_Ioi a]
  refine setIntegral_mono_set (integrable_exp_neg_mul_sq ha).integrableOn ?_
    (Ioc_subset_Ioi_self).eventuallyLE
  exact Filter.Eventually.of_forall fun x => (Real.exp_pos _).le

end MathlibExt
