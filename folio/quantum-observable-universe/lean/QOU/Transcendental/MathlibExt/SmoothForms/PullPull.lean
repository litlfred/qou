import QOU.Transcendental.MathlibExt.SmoothForms.PullOfEqOnId

/-!
# Smooth forms on an open set of a normed space, step 13 of 17: `pull_pull`

The overview is in `QOU.Transcendental.MathlibExt.SmoothForms`.

Archimedean step: T3 `SmoothForms.pull_pull`
-/

namespace MathlibExt.SmoothForms

open ManifoldForms Set TopologicalSpace
open scoped Topology ContDiff

variable {E E' E'' : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup E'] [NormedSpace ℝ E'] [NormedAddCommGroup E''] [NormedSpace ℝ E'']
  (F : Type*) [NormedAddCommGroup F] [NormedSpace ℝ F]

variable {F} {U : Opens E} {V : Opens E'} {W : Opens E''} {n : ℕ}

/-- Pullback is functorial; the maps need only agree on `U`. -/
theorem pull_pull {φ : E → E'} (hφ : ContDiffOn ℝ ∞ φ U) (h : MapsTo φ U V) {ψ : E' → E''}
    (hψ : ContDiffOn ℝ ∞ ψ V) (h' : MapsTo ψ V W) {θ : E → E''} (hθ : ContDiffOn ℝ ∞ θ U)
    (h'' : MapsTo θ U W) (hc : ∀ x ∈ U, θ x = ψ (φ x)) (η : smoothForms F W n) :
    pull φ hφ h (pull ψ hψ h' η) = pull θ hθ h'' η := by
  ext1 x hx
  have h₁ : θ =ᶠ[𝓝 x] ψ ∘ φ := Filter.eventuallyEq_of_mem (U.isOpen.mem_nhds hx) hc
  have h₂ : fderiv ℝ (ψ ∘ φ) x = (fderiv ℝ ψ (φ x)).comp (fderiv ℝ φ x) :=
    fderiv_comp x ((hψ.contDiffAt (V.isOpen.mem_nhds (h hx))).differentiableAt (by simp))
      ((hφ.contDiffAt (U.isOpen.mem_nhds hx)).differentiableAt (by simp))
  rw [pull_apply _ _ _ hx, pull_apply _ _ _ (h hx), pull_apply _ _ _ hx, h₁.fderiv_eq, hc x hx, h₂]
  rfl

end MathlibExt.SmoothForms
