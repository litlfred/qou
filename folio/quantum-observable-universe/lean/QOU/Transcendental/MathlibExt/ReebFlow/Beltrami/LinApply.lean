import QOU.Transcendental.MathlibExt.ReebFlow.Beltrami.IsRotationalBeltramiReebEq

/-!
# Beltrami, step 7 of 12: `lin_apply`

The overview is in the first step, `QOU.Transcendental.MathlibExt.ReebFlow.Beltrami.WedgeApply`.

Archimedean step: T3 lin_apply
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

/-- A 1-form at a point as a continuous linear map. -/
def lin (a : E [⋀^Fin 1]→L[ℝ] ℝ) : E →L[ℝ] ℝ :=
  a.toContinuousMultilinearMap.toContinuousLinearMap 0 0

theorem lin_apply (a : E [⋀^Fin 1]→L[ℝ] ℝ) (v : E) : lin a v = a ![v] := by
  change a (Function.update 0 0 v) = _
  congr 1; funext i; fin_cases i; simp

end ManifoldForm

end ManifoldForms

end
