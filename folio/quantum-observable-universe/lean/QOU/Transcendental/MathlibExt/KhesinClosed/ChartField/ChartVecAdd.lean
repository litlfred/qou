import QOU.Transcendental.MathlibExt.KhesinClosed.ChartField.CoeffVecApply

/-!
# The field of a potential, in a chart: `chartVec_add`

One step towards ``exists_chart_flow``; see `ChartField.lean`.

Archimedean step: T2 chartVec_add
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M] [IsManifold I ∞ M]

omit [IsManifold I ∞ M] in
lemma chartVec_add (x₀ : M) (u v w : E3) :
    chartVec (I := I) x₀ u (v + w) = chartVec x₀ u v + chartVec x₀ u w := map_add _ _ _

end

end MathlibExt.KhesinClosed
