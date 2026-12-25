import QOU.Transcendental.MathlibExt.ReebFlow.Beltrami.LinApply

/-!
# Beltrami, step 8 of 12: `contDiffOn_apply`

The overview is in the first step, `QOU.Transcendental.MathlibExt.ReebFlow.Beltrami.WedgeApply`.

Archimedean step: T3 contDiffOn_apply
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

theorem contDiffOn_apply {k : ℕ} {s : Set E} {A : E → E [⋀^Fin k]→L[ℝ] ℝ} (hA : ContDiffOn ℝ ∞ A s)
    (v : Fin k → E) : ContDiffOn ℝ ∞ (fun z => A z v) s :=
  ((ContinuousMultilinearMap.apply ℝ (fun _ : Fin k => E) ℝ v).contDiff.comp
    (ContinuousAlternatingMap.toContinuousMultilinearMapLI (𝕜 := ℝ) (E := E) (F := ℝ)
      (ι := Fin k)).contDiff).comp_contDiffOn hA

end ManifoldForm

end ManifoldForms

end
