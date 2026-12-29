import QOU.Transcendental.MathlibExt.KhesinClosed.FluxIntegral
import QOU.Transcendental.MathlibExt.KhesinClosed.Gauge
import Mathlib.Analysis.Calculus.ContDiff.FiniteDimension

/-!
# A Riemannian metric in a chart onto `ℝ³`: `chartMetric_apply`

One step towards `chartMetric_vel`; see `ChartMetric.lean`.

Archimedean step: T2 chartMetric_apply
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected MathlibExt.ArnoldSphere

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false in
/-- The metric `G` in the chart `k`. -/
def chartMetric (G : Metric2 I M) (k : OpenPartialHomeomorph M R3) (z : R3) :
    R3 →L[ℝ] R3 →L[ℝ] ℝ :=
  ContinuousLinearMap.bilinearComp (E' := KhesinCorrected.E3) (F' := KhesinCorrected.E3)
    (G (k.symm z)) (mfderiv 𝓘(ℝ, R3) I k.symm z) (mfderiv 𝓘(ℝ, R3) I k.symm z)

variable {G : Metric2 I M} {k : OpenPartialHomeomorph M R3}

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false in
lemma chartMetric_apply (z v w : R3) : chartMetric G k z v w =
    G (k.symm z) (mfderiv 𝓘(ℝ, R3) I k.symm z v) (mfderiv 𝓘(ℝ, R3) I k.symm z w) := rfl

end

end MathlibExt.KhesinClosed
