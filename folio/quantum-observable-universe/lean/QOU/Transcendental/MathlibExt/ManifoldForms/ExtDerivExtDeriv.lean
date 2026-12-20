import QOU.Transcendental.MathlibExt.ManifoldForms.ExtDerivAdd
import Mathlib.Analysis.Calculus.DifferentialForm.Basic
import Mathlib.Analysis.Calculus.FDeriv.Analytic
import Mathlib.Geometry.Manifold.MFDeriv.Atlas
import Mathlib.Geometry.Manifold.MFDeriv.FDeriv
import QOU.Core.AlternationSymmetricVanish

/-!
# `ManifoldForms`, step 21 of 22: `extDeriv_extDeriv`

Split from `QOU.Transcendental.MathlibExt.ManifoldForms` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 extDeriv_extDeriv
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


/-- **`d ∘ d = 0` on a manifold**, as an equality of manifold forms. -/
theorem extDeriv_extDeriv {r s : WithTop ℕ∞} [IsManifold I r M]
    (hr : minSmoothness 𝕜 2 ≤ r) {ω : ManifoldForm I M F k} (hω : ω.IsSmoothForm s)
    (hs : minSmoothness 𝕜 2 ≤ s) : ω.extDeriv.extDeriv = 0 :=
  funext (extDeriv_extDeriv_apply hr hω hs)

end ManifoldForm


end Manifold
end ManifoldForms
