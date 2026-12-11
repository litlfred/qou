import Mathlib.Analysis.SpecialFunctions.Gaussian.GaussianIntegral
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.Analysis.SumIntegralComparisons
import QOU.Transcendental.MathlibExt.GaussianSumBounds.AntitoneOnExpNegMulSq

/-!
# `integral_exp_neg_mul_sq_le_half`

One link of `QOU.Transcendental.MathlibExt.GaussianSumBounds`:
GaussianSumBounds.
Each module of `QOU/Transcendental/` carries one archimedean
statement (`qou-lean-rules` §7e, owner 2026-12-04), so the file is a chain of modules;
statement and proof are unchanged from the single-file version.

Archimedean step: T2 integral_exp_neg_mul_sq_le_half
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
