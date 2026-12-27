import QOU.Transcendental.MathlibExt.KhesinClosed.ChartField.ChartVecSmul

/-!
# The field of a potential, in a chart: `chartVec_mfderiv`

One step towards ``exists_chart_flow``; see `ChartField.lean`.

Archimedean step: T2 chartVec_mfderiv
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M] [IsManifold I ∞ M]

/-- A tangent vector is given by its coordinates. -/
lemma chartVec_mfderiv {x₀ : M} {u : E3} (hu : u ∈ (extChartAt I x₀).target)
    (v : TangentSpace I ((extChartAt I x₀).symm u)) :
    chartVec x₀ u (mfderiv I 𝓘(ℝ, E3) (extChartAt I x₀) ((extChartAt I x₀).symm u) v) = v := by
  haveI : IsManifold I 1 M := IsManifold.of_le (n := ∞) (one_le_two.trans two_le_infty)
  exact congrArg (fun T => T v) (mfderivWithin_extChartAt_symm_comp_mfderiv_extChartAt hu)

end

end MathlibExt.KhesinClosed
