import QOU.Transcendental.MassTheory.DilogPartBWP1Refutation.WpRefDenomAtTop

/-!
# `DilogPartBWP1Refutation`, step 8 of 24: `tendsto_wpRefT_zero`

Split from `QOU.Transcendental.MassTheory.DilogPartBWP1Refutation` so that each module carries one archimedean step
(issue #12834). The file's overview is in `DilogPartBWP1Refutation.lean`.

Archimedean step: T2 tendsto_wpRefT_zero
-/

namespace QOU.Archimedean

open Filter Topology

variable {x : ℝ}
/-- `t_m → 0`. -/
theorem tendsto_wpRefT_zero (hx0 : 0 < x) : Tendsto (wpRefT x) atTop (𝓝 0) := by
  unfold wpRefT
  exact Tendsto.div_atTop tendsto_const_nhds wpRef_denom_atTop

end QOU.Archimedean
