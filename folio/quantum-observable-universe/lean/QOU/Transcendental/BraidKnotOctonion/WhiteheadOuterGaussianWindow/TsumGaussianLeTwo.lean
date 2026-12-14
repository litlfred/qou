import QOU.Transcendental.BraidKnotOctonion.WhiteheadOuterGaussianWindow.AbsTsumGaussianSubSqrtLeThree

/-!
# `WhiteheadOuterGaussianWindow`, step 3 of 17: `tsum_gaussian_le_two`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadOuterGaussianWindow` so that each module carries one archimedean step
(issue #12834). The file's overview is in `WhiteheadOuterGaussianWindow.lean`.

Archimedean step: T2 tsum_gaussian_le_two
-/

namespace QOU.MathlibExt
open _root_.MathlibExt
open Real

theorem tsum_gaussian_le_two {a c : ℝ} (ha : 0 < a)
    (hq : Real.exp (-(π ^ 2 / a)) ≤ 1 / 3) :
    (∑' n : ℤ, Real.exp (-a * ((n : ℝ) - c) ^ 2)) ≤ 2 * Real.sqrt (π / a) := by
  have h := abs_tsum_gaussian_sub_sqrt_le_three (c := c) ha hq
  have hs := Real.sqrt_nonneg (π / a)
  have hq0 : 0 ≤ Real.exp (-(π ^ 2 / a)) := (Real.exp_pos _).le
  have := (abs_le.mp h).2
  nlinarith

end QOU.MathlibExt
