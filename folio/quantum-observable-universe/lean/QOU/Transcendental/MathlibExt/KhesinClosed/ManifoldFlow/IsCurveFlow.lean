import QOU.Transcendental.MathlibExt.KhesinClosed.ManifoldFlow.CurveEq

/-!
# The flow of a field near a point of a 3-manifold: `isCurve_flow`

One step towards `exists_flow_box`; see `ManifoldFlow.lean`.

Archimedean step: T2 isCurve_flow
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff NNReal
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M] [IsManifold I ∞ M]
variable {μ : ThreeForm I M} {ξ : Field I M}

omit [IsManifold I ∞ M] in
lemma isCurve_flow {g : ℝ → M → M} (hg : IsFlow ξ g) (x : M) : IsCurve ξ fun s => g s x :=
    hg.deriv x

end

end MathlibExt.KhesinClosed
