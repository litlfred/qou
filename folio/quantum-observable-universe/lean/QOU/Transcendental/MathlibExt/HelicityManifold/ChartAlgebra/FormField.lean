import QOU.Transcendental.MathlibExt.HelicityManifold.ChartAlgebra.DVecEq

/-!
# The volume form and a potential in a chart: `form_field`

One step towards Khesin's theorem on the invariance of helicity; see `HelicityManifold.lean`.

Archimedean step: T2 `form_field`
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.KhesinClosed

namespace MathlibExt.HelicityManifold

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]

variable [IsManifold I ∞ M]

/-- A one-form on a field, in the chart at `x₀`. -/
lemma form_field (β : OneForm I M) (ξ : Field I M) {x₀ : M} {u : E3}
    (hu : u ∈ (extChartAt I x₀).target) :
    β ((extChartAt I x₀).symm u) (ξ _) = ∑ i, coeffVec β x₀ u i * coord ξ x₀ u i := by
  rw [← form_chartVec]
  exact congrArg _ (chartVec_mfderiv hu _).symm

end

end MathlibExt.HelicityManifold
