import QOU.Transcendental.BraidKnotOctonion.WhiteheadOuterGaussianWindow.Whitehead2DGaussEq

/-!
# `WhiteheadOuterGaussianWindow`, step 9 of 17: `whiteheadGaussianProfile_eq`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadOuterGaussianWindow` so that each module carries one archimedean step
(issue #12834). The file's overview is in `WhiteheadOuterGaussianWindow.lean`.

Archimedean step: T1 whiteheadGaussianProfile_eq
-/

namespace QOU.Knot.FigureEightVolume
open Real QOU.MathlibExt _root_.MathlibExt

/-- The Gaussian profile in the `exp(−b (n−c)²)` normal form. -/
theorem whiteheadGaussianProfile_eq (N n : ℕ) :
    whiteheadGaussianProfile N n
      = Real.exp (-(π / (2 * N)) * ((n : ℝ) - (N : ℝ) / 2) ^ 2) := by
  unfold whiteheadGaussianProfile
  congr 1
  ring

end QOU.Knot.FigureEightVolume
