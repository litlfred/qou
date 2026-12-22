import QOU.Transcendental.MathlibExt.ManifoldForms.InChartSmul
import Mathlib.Analysis.Calculus.DifferentialForm.Basic
import Mathlib.Analysis.Calculus.FDeriv.Analytic
import Mathlib.Geometry.Manifold.MFDeriv.Atlas
import Mathlib.Geometry.Manifold.MFDeriv.FDeriv
import QOU.Core.AlternationSymmetricVanish

/-!
# `ManifoldForms`, step 18 of 22: `extDeriv_add_apply`

Split from `QOU.Transcendental.MathlibExt.ManifoldForms` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 extDeriv_add_apply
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


omit [I.Boundaryless] in
/-- `ManifoldForm.extDeriv` is additive at `x` whenever both chart representations at `x` are
differentiable at `extChartAt I x x`. -/
theorem extDeriv_add_apply {ω₁ ω₂ : ManifoldForm I M F k} {x : M}
    (h₁ : DifferentiableAt 𝕜 (ω₁.inChart x) (extChartAt I x x))
    (h₂ : DifferentiableAt 𝕜 (ω₂.inChart x) (extChartAt I x x)) :
    (ω₁ + ω₂).extDeriv x = ω₁.extDeriv x + ω₂.extDeriv x := by
  ext v
  rw [extDeriv_apply, inChart_add, _root_.extDeriv_add h₁ h₂]
  rfl


end ManifoldForm
end Manifold
end ManifoldForms
