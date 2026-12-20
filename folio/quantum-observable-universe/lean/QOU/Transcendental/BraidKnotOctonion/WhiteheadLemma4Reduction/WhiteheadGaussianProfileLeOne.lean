import QOU.Transcendental.BraidKnotOctonion.WhiteheadLemma4Reduction.SumWindowWhiteheadGauss

/-!
# `WhiteheadLemma4Reduction`, step 8 of 10: `whiteheadGaussianProfile_le_one`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadLemma4Reduction` so that each module carries one archimedean step.
The file's overview is in `WhiteheadLemma4Reduction.lean`. Statement and proof unchanged.

Archimedean step: T3 whiteheadGaussianProfile_le_one
-/

namespace QOU.Knot.FigureEightVolume
open Real _root_.MathlibExt

theorem whiteheadGaussianProfile_le_one (N n : ℕ) : whiteheadGaussianProfile N n ≤ 1 := by
  unfold whiteheadGaussianProfile
  rw [Real.exp_le_one_iff]
  have : 0 ≤ π * ((n : ℝ) - (N : ℝ) / 2) ^ 2 / (2 * N) := by positivity
  linarith

end QOU.Knot.FigureEightVolume
