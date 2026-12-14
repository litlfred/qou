import QOU.Transcendental.MassTheory.DilogPartBWP1Refutation.LogWpRefBetaEq

/-!
# `DilogPartBWP1Refutation`, step 16 of 24: `tendsto_log_div_self_atTop`

Split from `QOU.Transcendental.MassTheory.DilogPartBWP1Refutation` so that each module carries one archimedean step
(issue #12834). The file's overview is in `DilogPartBWP1Refutation.lean`.

Archimedean step: T2 tendsto_log_div_self_atTop
-/

namespace QOU.Archimedean

open Filter Topology

variable {x : ℝ}
/-- `log y / y → 0` at atTop. -/
theorem tendsto_log_div_self_atTop :
    Tendsto (fun y : ℝ => Real.log y / y) atTop (𝓝 0) :=
  Real.isLittleO_log_id_atTop.tendsto_div_nhds_zero

end QOU.Archimedean
