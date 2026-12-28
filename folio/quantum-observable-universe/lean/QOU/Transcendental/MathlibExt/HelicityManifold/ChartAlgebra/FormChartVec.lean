import QOU.Transcendental.MathlibExt.HelicityManifold.ChartAlgebra.VolumeChartVec

/-!
# The volume form and a potential in a chart: `form_chartVec`

One step towards Khesin's theorem on the invariance of helicity; see `HelicityManifold.lean`.

Archimedean step: T2 `form_chartVec`
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.KhesinClosed

namespace MathlibExt.HelicityManifold

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]

/-- The coefficients of `dα` in the chart at `x₀`, as a vector. -/
def dVec (α : OneForm I M) (x₀ : M) (u : E3) : E3 :=
  !₂[dCoeff α x₀ (ee 1) (ee 2) u, dCoeff α x₀ (ee 2) (ee 0) u, dCoeff α x₀ (ee 0) (ee 1) u]

/-- A one-form on a vector, in the chart at `x₀`. -/
lemma form_chartVec (α : OneForm I M) (x₀ : M) (u v : E3) :
    α ((extChartAt I x₀).symm u) (chartVec x₀ u v) = ∑ i, coeffVec α x₀ u i * v i := by
  rw [chartVec_sum x₀ u v, map_add, map_add, map_smul, map_smul, map_smul, Fin.sum_univ_three]
  simp only [coeffVec_apply, coeff1, smul_eq_mul]
  ring

end

end MathlibExt.HelicityManifold
