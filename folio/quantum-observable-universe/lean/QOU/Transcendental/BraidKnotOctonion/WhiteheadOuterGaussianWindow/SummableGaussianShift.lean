import QOU.Transcendental.BraidKnotOctonion.WhiteheadLemma4Reduction
import QOU.Transcendental.BraidKnotOctonion.WhiteheadLemma4Reduction.VdVWhiteheadLemma4OfGaussianModel
import QOU.Transcendental.MathlibExt.GaussianThetaBound
import QOU.Transcendental.MathlibExt.GaussianThetaBound.AbsTsumGaussianSubSqrtLe

/-!
# `WhiteheadOuterGaussianWindow`, step 1 of 17: `summable_gaussian_shift`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadOuterGaussianWindow` so that each module carries one archimedean step
(issue #12834). The file's overview is in `WhiteheadOuterGaussianWindow.lean`.

Archimedean step: T2 summable_gaussian_shift
-/

namespace QOU.MathlibExt
open _root_.MathlibExt

open Real

theorem summable_gaussian_shift (a c : ℝ) (ha : 0 < a) :
    Summable (fun n : ℤ => Real.exp (-a * ((n : ℝ) - c) ^ 2)) :=
  (hasSum_gaussian_theta_real a c ha).summable

end QOU.MathlibExt
