import QOU.Transcendental.MathlibExt.KhesinClosed.ChartMetric.MetricCongr

/-!
# A Riemannian metric in a chart onto `ℝ³`: `chartMetric_pos`

One step towards `chartMetric_vel`; see `ChartMetric.lean`.

Archimedean step: T2 chartMetric_pos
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

lemma chartMetric_pos (hG : IsMetric G) (hk : SmoothChart I k) (z v : R3) (hv : v ≠ 0) :
    0 < chartMetric G k z v v := by
  refine hG.pos _ _ fun h => hv ?_
  have h1 := hk.comp_symm z v
  exact h1.symm.trans ((congrArg (mfderiv I 𝓘(ℝ, R3) k (k.symm z)) h).trans (map_zero _))

end

end MathlibExt.KhesinClosed
