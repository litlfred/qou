import QOU.Transcendental.BraidKnotOctonion.KashaevConstant.TendstoPiSqDivGaussCoeff

/-!
# `KashaevConstant`, step 6 of 37: `abs_sin_sub_sin_le'`

Split from `QOU.Transcendental.BraidKnotOctonion.KashaevConstant` so that each module carries one archimedean step
(issue #12834). The file's overview is in `KashaevConstant.lean`.

Archimedean step: T3 abs_sin_sub_sin_le'
-/

namespace QOU.Knot.FigureEightVolume
open Real Filter Topology

theorem abs_sin_sub_sin_le' (x y : ℝ) : |Real.sin x - Real.sin y| ≤ |x - y| := by
  rw [Real.sin_sub_sin, abs_mul, abs_mul, abs_two]
  have h1 := Real.abs_sin_le_abs (x := (x - y) / 2)
  have h2 := Real.abs_cos_le_one ((x + y) / 2)
  rw [abs_div, abs_two] at h1
  have h0 := abs_nonneg (Real.sin ((x - y) / 2))
  nlinarith [abs_nonneg (Real.cos ((x + y) / 2))]

end QOU.Knot.FigureEightVolume
