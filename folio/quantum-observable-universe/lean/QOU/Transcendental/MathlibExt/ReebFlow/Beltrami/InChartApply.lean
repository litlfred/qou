import QOU.Transcendental.MathlibExt.ReebFlow.Beltrami.ContDiffOnApply

/-!
# Beltrami, step 9 of 12: `inChart_apply`

The overview is in the first step, `QOU.Transcendental.MathlibExt.ReebFlow.Beltrami.WedgeApply`.

Archimedean step: T3 inChart_apply
-/

set_option autoImplicit false

open Set Bundle Topology ContDiff

open scoped Manifold

noncomputable section

namespace ManifoldForms

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ E H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]

namespace ManifoldForm

variable {g : ∀ x : M, TangentSpace I x →L[ℝ] TangentSpace I x →L[ℝ] ℝ} {μ : ManifoldForm I M ℝ 3}
  {X : ∀ x : M, TangentSpace I x} {f : M → ℝ} {α : ManifoldForm I M ℝ 1}

variable [I.Boundaryless] [IsManifold I ∞ M]

/-- A form in a chart, through the trivialisation of the tangent bundle. -/
theorem inChart_apply {k : ℕ} (η : ManifoldForm I M ℝ k) (x₀ : M) {z : E}
    (hz : z ∈ (extChartAt I x₀).target) (v : Fin k → E) :
    η.inChart x₀ z v = η ((extChartAt I x₀).symm z)
      (fun i => (trivializationAt E (TangentSpace I) x₀).symmL ℝ ((extChartAt I x₀).symm z) (v i)) := by
  have : IsManifold I 1 M := IsManifold.of_le (n := ∞) (by simp)
  have hy : (extChartAt I x₀).symm z ∈ (chartAt H x₀).source := by
    rw [← extChartAt_source (I := I)]; exact (extChartAt I x₀).map_target hz
  rw [TangentBundle.symmL_trivializationAt hy, (extChartAt I x₀).right_inv hz, mfderivWithin_range_eq]
  rfl

end ManifoldForm

end ManifoldForms

end
