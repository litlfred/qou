import QOU.Transcendental.MathlibExt.HelicityManifold.ChartAlgebra.FormChartVec

/-!
# The volume form and a potential in a chart: `interior_chartVec`

One step towards Khesin's theorem on the invariance of helicity; see `HelicityManifold.lean`.

Archimedean step: T2 `interior_chartVec`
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

/-- `i_ξ μ`, in the chart at `x₀`. -/
lemma interior_chartVec (μ : ThreeForm I M) (ξ : Field I M) {x₀ : M} {u : E3}
    (hu : u ∈ (extChartAt I x₀).target) (v w : E3) :
    μ ((extChartAt I x₀).symm u) ![ξ _, chartVec x₀ u v, chartVec x₀ u w] =
      (coord ξ x₀ u 0 * (v 1 * w 2 - v 2 * w 1) + coord ξ x₀ u 1 * (v 2 * w 0 - v 0 * w 2) +
        coord ξ x₀ u 2 * (v 0 * w 1 - v 1 * w 0)) * density μ x₀ u := by
  rw [← volume_chartVec]
  congr 2
  exact (chartVec_mfderiv hu _).symm

end

end MathlibExt.HelicityManifold
