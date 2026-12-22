import QOU.Transcendental.MathlibExt.ManifoldForms.ExtDerivExtDeriv
import Mathlib.Analysis.Calculus.DifferentialForm.Basic
import Mathlib.Analysis.Calculus.FDeriv.Analytic
import Mathlib.Geometry.Manifold.MFDeriv.Atlas
import Mathlib.Geometry.Manifold.MFDeriv.FDeriv
import QOU.Core.AlternationSymmetricVanish

/-!
# `ManifoldForms`, step 22 of 22: `ManifoldForm.extDeriv_modelSpace`

Split from `QOU.Transcendental.MathlibExt.ManifoldForms` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 ManifoldForm.extDeriv_modelSpace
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


/-- On the model space `E` itself (with the trivial model `𝓘(𝕜, E)`), the exterior derivative of
manifold forms is Mathlib's normed-space exterior derivative. -/
theorem ManifoldForm.extDeriv_modelSpace {k : ℕ} (ω : ManifoldForm 𝓘(𝕜, E) E F k) (x : E) :
    ω.extDeriv x = _root_.extDeriv (ω : E → E [⋀^Fin k]→L[𝕜] F) x := by
  have hc : ∀ y : E, ω.inChart y = (ω : E → E [⋀^Fin k]→L[𝕜] F) := by
    intro y
    funext z
    ext w
    simp [ManifoldForm.inChart, mfderiv_id]
    rfl
  ext v
  rw [ManifoldForm.extDeriv_apply, hc]
  simp [mfderiv_id]
  rfl


end Manifold

end ManifoldForms

-- Ref: [leitner2026] standard: Lee, Introduction to Smooth Manifolds, 2nd ed., Ch. 14 (differential forms, exterior derivative, naturality of d)


