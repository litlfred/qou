import QOU.Transcendental.MathlibExt.KhesinClosed.ChartMetric.ChartMetricSymm

/-!
# A Riemannian metric in a chart onto `ℝ³`: `metric_congr`

One step towards `chartMetric_vel`; see `ChartMetric.lean`.

Archimedean step: T2 metric_congr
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

lemma metric_congr (G : Metric2 I M) {p q : M} (h : p = q) (v w : KhesinCorrected.E3) :
    G p (v : TangentSpace I p) (w : TangentSpace I p) =
      G q (v : TangentSpace I q) (w : TangentSpace I q) := by subst h; rfl

end

end MathlibExt.KhesinClosed
