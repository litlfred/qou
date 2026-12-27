import QOU.Transcendental.MathlibExt.KhesinClosed.ChartField.ChartVecMfderiv

/-!
# The field of a potential, in a chart: `field_eq`

One step towards ``exists_chart_flow``; see `ChartField.lean`.

Archimedean step: T2 field_eq
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M] [IsManifold I ∞ M]

lemma field_eq (ξ : Field I M) {x₀ : M} {u : E3} (hu : u ∈ (extChartAt I x₀).target) :
    ξ ((extChartAt I x₀).symm u) = coord ξ x₀ u 0 • chartVec x₀ u (ee 0) +
      coord ξ x₀ u 1 • chartVec x₀ u (ee 1) + coord ξ x₀ u 2 • chartVec x₀ u (ee 2) := by
  rw [← chartVec_smul, ← chartVec_smul, ← chartVec_smul, ← chartVec_add, ← chartVec_add]
  have h := eq_sum_ee (coord ξ x₀ u)
  rw [Fin.sum_univ_three] at h
  rw [← h]
  exact (chartVec_mfderiv hu _).symm

end

end MathlibExt.KhesinClosed
