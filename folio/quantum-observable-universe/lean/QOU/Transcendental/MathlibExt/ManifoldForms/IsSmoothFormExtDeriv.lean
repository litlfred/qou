import QOU.Transcendental.MathlibExt.ManifoldForms.ExtDerivExtDerivApply
import Mathlib.Analysis.Calculus.DifferentialForm.Basic
import Mathlib.Analysis.Calculus.FDeriv.Analytic
import Mathlib.Geometry.Manifold.MFDeriv.Atlas
import Mathlib.Geometry.Manifold.MFDeriv.FDeriv
import QOU.Core.AlternationSymmetricVanish

/-!
# `ManifoldForms`, step 15 of 22: `IsSmoothForm.extDeriv`

Split from `QOU.Transcendental.MathlibExt.ManifoldForms` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 IsSmoothForm.extDeriv
-/


open Filter ContinuousAlternatingMap Set
open scoped Topology Manifold

namespace ManifoldForms

variable {𝕜 E E' F : Type*} [NontriviallyNormedField 𝕜]
  [NormedAddCommGroup E] [NormedSpace 𝕜 E]
  [NormedAddCommGroup E'] [NormedSpace 𝕜 E']
  [NormedAddCommGroup F] [NormedSpace 𝕜 F]
variable {n : ℕ} {φ : E → E'} {ω : E' → E' [⋀^Fin n]→L[𝕜] F} {x : E}

section Manifold

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners 𝕜 E H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]

namespace ManifoldForm

variable {k : ℕ}
variable [I.Boundaryless]


/-- The exterior derivative of a `C^s` form is a `C^m` form whenever `m + 1 ≤ s` (and `1 ≤ s`,
needed to identify `d` with its chart representation). -/
theorem IsSmoothForm.extDeriv {r s m : WithTop ℕ∞} [IsManifold I r M]
    (hr : minSmoothness 𝕜 2 ≤ r) {ω : ManifoldForm I M F k} (hω : ω.IsSmoothForm s)
    (hs : 1 ≤ s) (hm : m + 1 ≤ s) : ω.extDeriv.IsSmoothForm m := by
  intro x₀
  have h : ContDiffOn 𝕜 m (_root_.extDeriv (ω.inChart x₀)) (extChartAt I x₀).target := by
    have hf := (hω x₀).fderiv_of_isOpen (isOpen_extChartAt_target x₀) hm
    exact ((alternatizeUncurryFinCLM 𝕜 E F (n := k)).contDiff.comp_contDiffOn hf).congr
      fun y _ ↦ by simp [_root_.extDeriv, alternatizeUncurryFinCLM_apply]
  exact h.congr (inChart_extDeriv_eqOn hr hω hs x₀)

/-! ### Linearity -/

omit [I.Boundaryless] in
noncomputable instance : AddCommGroup (ManifoldForm I M F k) :=
  inferInstanceAs (AddCommGroup (∀ x : M, TangentSpace I x [⋀^Fin k]→L[𝕜] F))

omit [I.Boundaryless] in
noncomputable instance : Module 𝕜 (ManifoldForm I M F k) :=
  inferInstanceAs (Module 𝕜 (∀ x : M, TangentSpace I x [⋀^Fin k]→L[𝕜] F))


end ManifoldForm
end Manifold
end ManifoldForms
