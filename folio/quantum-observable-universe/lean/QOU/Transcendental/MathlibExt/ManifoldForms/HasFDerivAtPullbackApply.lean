import QOU.Transcendental.MathlibExt.ManifoldForms.PullbackApply
import Mathlib.Analysis.Calculus.DifferentialForm.Basic
import Mathlib.Analysis.Calculus.FDeriv.Analytic
import Mathlib.Geometry.Manifold.MFDeriv.Atlas
import Mathlib.Geometry.Manifold.MFDeriv.FDeriv
import QOU.Core.AlternationSymmetricVanish

/-!
# `ManifoldForms`, step 3 of 22: `hasFDerivAt_pullback_apply`

Split from `QOU.Transcendental.MathlibExt.ManifoldForms` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 hasFDerivAt_pullback_apply
-/


open Filter ContinuousAlternatingMap Set
open scoped Topology Manifold

namespace ManifoldForms

variable {𝕜 E E' F : Type*} [NontriviallyNormedField 𝕜]
  [NormedAddCommGroup E] [NormedSpace 𝕜 E]
  [NormedAddCommGroup E'] [NormedSpace 𝕜 E']
  [NormedAddCommGroup F] [NormedSpace 𝕜 F]


variable {n : ℕ} {φ : E → E'} {ω : E' → E' [⋀^Fin n]→L[𝕜] F} {x : E}

theorem hasFDerivAt_pullback_apply (hφ : DifferentiableAt 𝕜 φ x)
    (hφ' : DifferentiableAt 𝕜 (fderiv 𝕜 φ) x) (hω : DifferentiableAt 𝕜 ω (φ x))
    (w : Fin n → E) :
    HasFDerivAt (fun y ↦ pullback φ ω y w)
      (ContinuousMultilinearMap.apply 𝕜 (fun _ : Fin n ↦ E') F
          (fun k ↦ fderiv 𝕜 φ x (w k)) ∘L
        (toContinuousMultilinearMapLI.toContinuousLinearMap ∘L
          (fderiv 𝕜 ω (φ x) ∘L fderiv 𝕜 φ x)) +
       ∑ j, (ω (φ x)).toContinuousMultilinearMap.toContinuousLinearMap
          (fun k ↦ fderiv 𝕜 φ x (w k)) j ∘L
          ((fderiv 𝕜 φ x).comp (0 : E →L[𝕜] E) + (fderiv 𝕜 (fderiv 𝕜 φ) x).flip (w j))) x := by
  have hf : HasFDerivAt (fun y ↦ (ω (φ y)).toContinuousMultilinearMap)
      (toContinuousMultilinearMapLI.toContinuousLinearMap ∘L
          (fderiv 𝕜 ω (φ x) ∘L fderiv 𝕜 φ x)) x :=
    (toContinuousMultilinearMapLI (𝕜 := 𝕜) (E := E') (F := F)
      (ι := Fin n)).toContinuousLinearMap.hasFDerivAt.comp x
      (hω.hasFDerivAt.comp x hφ.hasFDerivAt)
  have hg : ∀ j, HasFDerivAt (fun y ↦ fderiv 𝕜 φ y (w j))
      ((fderiv 𝕜 φ x).comp (0 : E →L[𝕜] E) + (fderiv 𝕜 (fderiv 𝕜 φ) x).flip (w j)) x :=
    fun j ↦ hφ'.hasFDerivAt.clm_apply (hasFDerivAt_const (w j) x)
  exact hf.continuousMultilinearMap_apply hg


end ManifoldForms
