import QOU.Transcendental.MathlibExt.ComplexGaussianSumNonCancellation.NormTsumSubFinsetSumLe
import QOU.Transcendental.MathlibExt.GaussianTailBound
import Mathlib.Analysis.SpecialFunctions.Gaussian.PoissonSummation

/-!
# `ComplexGaussianSumNonCancellation`, step 2 of 3: `norm_cpow_half_sq`

Split from `QOU.Transcendental.MathlibExt.ComplexGaussianSumNonCancellation` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 norm_cpow_half_sq
-/

namespace MathlibExt
open Complex

/-- `‖a^{1/2}‖² = ‖a‖`. -/
theorem norm_cpow_half_sq (a : ℂ) : ‖a ^ (1 / 2 : ℂ)‖ ^ 2 = ‖a‖ := by
  have h : (1 / 2 : ℂ) = ((1 / 2 : ℝ) : ℂ) := by push_cast; rfl
  rw [h, Complex.norm_cpow_real, ← Real.rpow_natCast, ← Real.rpow_mul (norm_nonneg _)]
  norm_num

end MathlibExt
