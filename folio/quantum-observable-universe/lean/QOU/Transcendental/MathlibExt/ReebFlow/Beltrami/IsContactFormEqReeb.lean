import QOU.Transcendental.MathlibExt.ReebFlow.Beltrami.IsRotationalBeltramiIsContactForm

/-!
# Beltrami, step 3 of 12: `IsContactForm.eq_reeb`

The overview is in the first step, `QOU.Transcendental.MathlibExt.ReebFlow.Beltrami.WedgeApply`.

Archimedean step: T3 IsContactForm.eq_reeb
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

/-- The Reeb field is characterised by its two equations. -/
theorem IsContactForm.eq_reeb [FiniteDimensional ℝ E] (hE : Module.finrank ℝ E = 3)
    (hα : α.IsContactForm) {x : M} {r : TangentSpace I x} (h1 : α x ![r] = 1)
    (h2 : ∀ w, α.extDeriv x ![r, w] = 0) : r = hα.reeb hE x :=
  ReebVector.eq_reeb _ h1 h2

end ManifoldForm

end ManifoldForms

end
