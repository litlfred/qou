import QOU.Transcendental.BraidKnotOctonion.KashaevConstant.TendstoSinSaddleAngle

/-!
# `KashaevConstant`, step 11 of 37: `tendsto_cos_saddleAngle`

Split from `QOU.Transcendental.BraidKnotOctonion.KashaevConstant` so that each module carries one archimedean step
(issue #12834). The file's overview is in `KashaevConstant.lean`.

Archimedean step: T2 tendsto_cos_saddleAngle
-/

namespace QOU.Knot.FigureEightVolume
open Real Filter Topology

theorem tendsto_cos_saddleAngle :
    Tendsto (fun N : ℕ => Real.cos (saddleAngle N)) atTop (𝓝 (-(Real.sqrt 3 / 2))) := by
  have := (Real.continuous_cos.tendsto _).comp tendsto_saddleAngle
  rwa [cos_five_pi_div_six] at this

end QOU.Knot.FigureEightVolume
