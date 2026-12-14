import QOU.Transcendental.BraidKnotOctonion.WhiteheadOuterGaussianWindow.SummableGaussianShift

/-!
# `WhiteheadOuterGaussianWindow`, step 2 of 17: `abs_tsum_gaussian_sub_sqrt_le_three`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadOuterGaussianWindow` so that each module carries one archimedean step
(issue #12834). The file's overview is in `WhiteheadOuterGaussianWindow.lean`.

Archimedean step: T2 abs_tsum_gaussian_sub_sqrt_le_three
-/

namespace QOU.MathlibExt
open _root_.MathlibExt
open Real

/-- With `q = e^{−π²/a} ≤ 1/3`, the full lattice sum is within `3q√(π/a)` of `√(π/a)`. -/
theorem abs_tsum_gaussian_sub_sqrt_le_three {a c : ℝ} (ha : 0 < a)
    (hq : Real.exp (-(π ^ 2 / a)) ≤ 1 / 3) :
    |(∑' n : ℤ, Real.exp (-a * ((n : ℝ) - c) ^ 2)) - Real.sqrt (π / a)|
      ≤ Real.sqrt (π / a) * (3 * Real.exp (-(π ^ 2 / a))) := by
  refine le_trans (abs_tsum_gaussian_sub_sqrt_le a c ha) ?_
  refine mul_le_mul_of_nonneg_left ?_ (Real.sqrt_nonneg _)
  set q := Real.exp (-(π ^ 2 / a))
  have hq0 : 0 ≤ q := (Real.exp_pos _).le
  rw [div_le_iff₀ (by linarith)]
  nlinarith

end QOU.MathlibExt
