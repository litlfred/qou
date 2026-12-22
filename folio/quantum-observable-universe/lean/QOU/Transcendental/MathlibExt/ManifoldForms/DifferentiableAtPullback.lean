import QOU.Transcendental.MathlibExt.ManifoldForms.FderivPullbackApplyApply
import Mathlib.Analysis.Calculus.DifferentialForm.Basic
import Mathlib.Analysis.Calculus.FDeriv.Analytic
import Mathlib.Geometry.Manifold.MFDeriv.Atlas
import Mathlib.Geometry.Manifold.MFDeriv.FDeriv
import QOU.Core.AlternationSymmetricVanish

/-!
# `ManifoldForms`, step 5 of 22: `differentiableAt_pullback`

Split from `QOU.Transcendental.MathlibExt.ManifoldForms` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 differentiableAt_pullback
-/


open Filter ContinuousAlternatingMap Set
open scoped Topology Manifold

namespace ManifoldForms

variable {𝕜 E E' F : Type*} [NontriviallyNormedField 𝕜]
  [NormedAddCommGroup E] [NormedSpace 𝕜 E]
  [NormedAddCommGroup E'] [NormedSpace 𝕜 E']
  [NormedAddCommGroup F] [NormedSpace 𝕜 F]
variable {n : ℕ} {φ : E → E'} {ω : E' → E' [⋀^Fin n]→L[𝕜] F} {x : E}


set_option maxSynthPendingDepth 3 in
theorem differentiableAt_pullback (hφ : DifferentiableAt 𝕜 φ x)
    (hφ' : DifferentiableAt 𝕜 (fderiv 𝕜 φ) x) (hω : DifferentiableAt 𝕜 ω (φ x)) :
    DifferentiableAt 𝕜 (pullback φ ω) x := by
  have hf : HasFDerivAt (fun y ↦ (ω (φ y)).toContinuousMultilinearMap)
      (toContinuousMultilinearMapLI.toContinuousLinearMap ∘L
          (fderiv 𝕜 ω (φ x) ∘L fderiv 𝕜 φ x)) x :=
    (toContinuousMultilinearMapLI (𝕜 := 𝕜) (E := E') (F := F)
      (ι := Fin n)).toContinuousLinearMap.hasFDerivAt.comp x
      (hω.hasFDerivAt.comp x hφ.hasFDerivAt)
  have hΨ := (hasFDerivAt_const
    (ContinuousMultilinearMap.compContinuousLinearMapContinuousMultilinear 𝕜
      (fun _ : Fin n ↦ E) (fun _ : Fin n ↦ E') F) x).continuousMultilinearMap_apply
    (g := fun (_ : Fin n) (y : E) ↦ fderiv 𝕜 φ y) (fun _ ↦ hφ'.hasFDerivAt)
  refine differentiableAt_of_hasFDerivAt_toContinuousMultilinearMap
    ((hΨ.clm_apply hf).congr_of_eventuallyEq (Eventually.of_forall fun y ↦ ?_))
  ext w
  rfl


end ManifoldForms
