import QOU.Transcendental.MathlibExt.KhesinClosed.ChartMetric.ContDiffCoeff

/-!
# A Riemannian metric in a chart onto `ℝ³`: `contDiff_chartMetric`

One step towards `chartMetric_vel`; see `ChartMetric.lean`.

Archimedean step: T2 contDiff_chartMetric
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
variable [IsManifold I ∞ M]

/-- **The metric in the chart is of class `C²`.** -/
theorem contDiff_chartMetric (hG : IsMetric G) (hk : SmoothChart I k) {x₀ : M}
    (hx : InChart I k x₀) : ContDiff ℝ 2 (chartMetric G k) := by
  refine contDiff_clm_apply_iff.2 fun v => contDiff_clm_apply_iff.2 fun w => ?_
  exact contDiff_coeff hG hk hx v w

end

end MathlibExt.KhesinClosed
