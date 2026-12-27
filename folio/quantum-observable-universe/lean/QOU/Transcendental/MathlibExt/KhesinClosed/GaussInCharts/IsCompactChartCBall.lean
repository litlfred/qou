import QOU.Transcendental.MathlibExt.KhesinClosed.GaussInCharts.ChartCBallEq

/-!
# Gauss's density of a curve and a segment of another chart: `isCompact_chartCBall`

One step towards `exists_gauss_rung`; see `GaussInCharts.lean`.

Archimedean step: T2 isCompact_chartCBall
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set ENNReal
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]

lemma isCompact_chartCBall {k : OpenPartialHomeomorph M R3} (hk : SmoothChart I k) (R : ℝ) :
    IsCompact (chartCBall k R) := by
  rw [chartCBall_eq hk]
  exact (isCompact_nrm_le R).image hk.smooth_symm.continuous

end MathlibExt.KhesinClosed
