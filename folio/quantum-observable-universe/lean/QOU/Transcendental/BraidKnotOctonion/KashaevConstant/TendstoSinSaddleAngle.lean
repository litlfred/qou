import QOU.Transcendental.BraidKnotOctonion.KashaevConstant.TendstoSqrtPiDivGaussCoeff

/-!
# `KashaevConstant`, step 10 of 37: `tendsto_sin_saddleAngle`

Split from `QOU.Transcendental.BraidKnotOctonion.KashaevConstant` so that each module carries one archimedean step
(issue #12834). The file's overview is in `KashaevConstant.lean`.

Archimedean step: T2 tendsto_sin_saddleAngle
-/

namespace QOU.Knot.FigureEightVolume
open Real Filter Topology

/-! ## The peak term -/

theorem tendsto_sin_saddleAngle :
    Tendsto (fun N : ℕ => Real.sin (saddleAngle N)) atTop (𝓝 (1 / 2)) := by
  have := (Real.continuous_sin.tendsto _).comp tendsto_saddleAngle
  rwa [sin_five_pi_div_six] at this

end QOU.Knot.FigureEightVolume
