import QOU.Transcendental.MathlibExt.HelicityManifold.ChartAlgebra.InteriorChartVec

/-!
# The volume form and a potential in a chart: `dVec_eq`

One step towards Khesin's theorem on the invariance of helicity; see `HelicityManifold.lean`.

Archimedean step: T2 `dVec_eq`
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

/-- The coefficients of `dα` are the density times the coordinates of the field `ξ`, if `α` is a
potential of `ξ`. -/
lemma dVec_eq {μ : ThreeForm I M} {ξ : Field I M} {α : OneForm I M} (h : IsPotential μ ξ α)
    {x₀ : M} {u : E3} (hu : u ∈ (extChartAt I x₀).target) (i : Fin 3) :
    dVec α x₀ u i = density μ x₀ u * coord ξ x₀ u i := by
  have k := fun v w => (h.2 x₀ u hu v w).symm.trans (interior_chartVec μ ξ hu v w)
  fin_cases i
  · refine (k (ee 1) (ee 2)).trans ?_
    simp [ee]; ring
  · refine (k (ee 2) (ee 0)).trans ?_
    simp [ee]; ring
  · refine (k (ee 0) (ee 1)).trans ?_
    simp [ee]; ring

end

end MathlibExt.HelicityManifold
