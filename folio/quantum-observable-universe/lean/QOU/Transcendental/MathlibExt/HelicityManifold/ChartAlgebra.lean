import QOU.Transcendental.MathlibExt.HelicityManifold.ChartAlgebra.FormField

/-!
# The volume form and a potential in a chart

Archimedean step: T3 `dVec_eq_curl`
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

/-- In the interior of the chart, the coefficients of `dα` are the curl of the coefficients. -/
lemma dVec_eq_curl {μ : ThreeForm I M} {ξ : Field I M} {α : OneForm I M} (h : IsPotential μ ξ α)
    {x₀ : M} {u : E3} (hu : (extChartAt I x₀).target ∈ 𝓝 u) :
    dVec α x₀ u = curlE (coeffVec α x₀) u := by
  rw [curlE_coeff h hu]
  ext i
  exact dVec_eq h (mem_of_mem_nhds hu) i

end

end MathlibExt.HelicityManifold
