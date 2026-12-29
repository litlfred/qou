import QOU.Transcendental.MathlibExt.KhesinClosed.ChartMetric.ChartMetricApply

/-!
# A Riemannian metric in a chart onto `ℝ³`: `chartMetric_symm`

One step towards `chartMetric_vel`; see `ChartMetric.lean`.

Archimedean step: T2 chartMetric_symm
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected MathlibExt.ArnoldSphere

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]
variable {G : Metric2 I M} {k : OpenPartialHomeomorph M R3}

lemma chartMetric_symm (hG : IsMetric G) (z v w : R3) :
    chartMetric G k z v w = chartMetric G k z w v := hG.symm _ _ _

end

end MathlibExt.KhesinClosed
