import QOU.Transcendental.MathlibExt.KhesinClosed.ChartField.ChartVecAdd

/-!
# The field of a potential, in a chart: `chartVec_smul`

One step towards ``exists_chart_flow``; see `ChartField.lean`.

Archimedean step: T2 chartVec_smul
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
lemma chartVec_smul (x₀ : M) (u v : E3) (c : ℝ) :
    chartVec (I := I) x₀ u (c • v) = c • chartVec x₀ u v := map_smul _ _ _

end

end MathlibExt.KhesinClosed
