import QOU.Transcendental.MathlibExt.ReebFlow.Beltrami.IsContactFormEqReeb

/-!
# Beltrami, step 4 of 12: `IsContactForm.form_reeb`

The overview is in the first step, `QOU.Transcendental.MathlibExt.ReebFlow.Beltrami.WedgeApply`.

Archimedean step: T3 IsContactForm.form_reeb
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

theorem IsContactForm.form_reeb [FiniteDimensional ℝ E] (hE : Module.finrank ℝ E = 3)
    (hα : α.IsContactForm) (x : M) : α x ![hα.reeb hE x] = 1 :=
  ReebVector.oneForm_reeb (a := (α x).toAlternatingMap) (b := (α.extDeriv x).toAlternatingMap) _

end ManifoldForm

end ManifoldForms

end
