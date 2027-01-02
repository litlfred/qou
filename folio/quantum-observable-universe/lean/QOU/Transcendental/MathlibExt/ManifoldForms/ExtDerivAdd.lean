import QOU.Transcendental.MathlibExt.ManifoldForms.ExtDerivSmul
import Mathlib.Analysis.Calculus.DifferentialForm.Basic
import Mathlib.Analysis.Calculus.FDeriv.Analytic
import Mathlib.Geometry.Manifold.MFDeriv.Atlas
import Mathlib.Geometry.Manifold.MFDeriv.FDeriv
import QOU.Core.AlternationSymmetricVanish

/-!
# `ManifoldForms`, step 20 of 22: `extDeriv_add`

Split from `QOU.Transcendental.MathlibExt.ManifoldForms` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 extDeriv_add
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


/-- Additivity of `d` on `C^s` forms, `1 ≤ s`. -/
theorem extDeriv_add {s : WithTop ℕ∞} {ω₁ ω₂ : ManifoldForm I M F k}
    (h₁ : ω₁.IsSmoothForm s) (h₂ : ω₂.IsSmoothForm s) (hs : 1 ≤ s) :
    (ω₁ + ω₂).extDeriv = ω₁.extDeriv + ω₂.extDeriv := by
  funext x
  have hmem := (isOpen_extChartAt_target (I := I) x).mem_nhds (mem_extChartAt_target x)
  exact extDeriv_add_apply (((h₁ x).differentiableOn (zero_lt_one.trans_le hs).ne').differentiableAt hmem)
    (((h₂ x).differentiableOn (zero_lt_one.trans_le hs).ne').differentiableAt hmem)


end ManifoldForm
end Manifold
end ManifoldForms
