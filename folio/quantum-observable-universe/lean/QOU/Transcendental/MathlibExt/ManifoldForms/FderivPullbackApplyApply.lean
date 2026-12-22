import QOU.Transcendental.MathlibExt.ManifoldForms.HasFDerivAtPullbackApply
import Mathlib.Analysis.Calculus.DifferentialForm.Basic
import Mathlib.Analysis.Calculus.FDeriv.Analytic
import Mathlib.Geometry.Manifold.MFDeriv.Atlas
import Mathlib.Geometry.Manifold.MFDeriv.FDeriv
import QOU.Core.AlternationSymmetricVanish

/-!
# `ManifoldForms`, step 4 of 22: `fderiv_pullback_apply_apply`

Split from `QOU.Transcendental.MathlibExt.ManifoldForms` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 fderiv_pullback_apply_apply
-/


open Filter ContinuousAlternatingMap Set
open scoped Topology Manifold

namespace ManifoldForms

variable {𝕜 E E' F : Type*} [NontriviallyNormedField 𝕜]
  [NormedAddCommGroup E] [NormedSpace 𝕜 E]
  [NormedAddCommGroup E'] [NormedSpace 𝕜 E']
  [NormedAddCommGroup F] [NormedSpace 𝕜 F]
variable {n : ℕ} {φ : E → E'} {ω : E' → E' [⋀^Fin n]→L[𝕜] F} {x : E}


theorem fderiv_pullback_apply_apply (hφ : DifferentiableAt 𝕜 φ x)
    (hφ' : DifferentiableAt 𝕜 (fderiv 𝕜 φ) x) (hω : DifferentiableAt 𝕜 ω (φ x))
    (w : Fin n → E) (u : E) :
    fderiv 𝕜 (fun y ↦ pullback φ ω y w) x u =
      fderiv 𝕜 ω (φ x) (fderiv 𝕜 φ x u) (fun k ↦ fderiv 𝕜 φ x (w k)) +
      ∑ j, ω (φ x) (Function.update (fun k ↦ fderiv 𝕜 φ x (w k)) j
        (fderiv 𝕜 (fderiv 𝕜 φ) x u (w j))) := by
  rw [(hasFDerivAt_pullback_apply hφ hφ' hω w).fderiv]
  simp


end ManifoldForms
