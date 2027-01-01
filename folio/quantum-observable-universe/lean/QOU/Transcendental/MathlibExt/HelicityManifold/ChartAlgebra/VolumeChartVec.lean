import QOU.Transcendental.MathlibExt.HelicityManifold.ChartAlgebra.ChartVecSum

/-!
# The volume form and a potential in a chart: `volume_chartVec`

One step towards Khesin's theorem on the invariance of helicity; see `HelicityManifold.lean`.

Archimedean step: T2 `volume_chartVec`
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.KhesinClosed

namespace MathlibExt.HelicityManifold

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]

/-- The volume form in a chart is its density times the determinant. -/
lemma volume_chartVec (μ : ThreeForm I M) (x₀ : M) (u x y z : E3) :
    μ ((extChartAt I x₀).symm u) ![chartVec x₀ u x, chartVec x₀ u y, chartVec x₀ u z] =
      (x 0 * (y 1 * z 2 - y 2 * z 1) + x 1 * (y 2 * z 0 - y 0 * z 2) +
        x 2 * (y 0 * z 1 - y 1 * z 0)) * density μ x₀ u := by
  have h := (μ ((extChartAt I x₀).symm u)).toAlternatingMap.map_three_comb (chartVec x₀ u (ee 0))
    (chartVec x₀ u (ee 1)) (chartVec x₀ u (ee 2)) x y z
  rw [chartVec_sum x₀ u x, chartVec_sum x₀ u y, chartVec_sum x₀ u z]
  exact h

end

end MathlibExt.HelicityManifold
