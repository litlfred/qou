import QOU.Transcendental.MathlibExt.SmoothForms.DPull

/-!
# Smooth forms on an open set of a normed space, step 12 of 17: `pull_of_eqOn_id`

The overview is in `QOU.Transcendental.MathlibExt.SmoothForms`.

Archimedean step: T3 `SmoothForms.pull_of_eqOn_id`
-/

namespace MathlibExt.SmoothForms

open ManifoldForms Set TopologicalSpace
open scoped Topology ContDiff

variable {E E' E'' : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup E'] [NormedSpace ℝ E'] [NormedAddCommGroup E''] [NormedSpace ℝ E'']
  (F : Type*) [NormedAddCommGroup F] [NormedSpace ℝ F]

variable {F} {U : Opens E} {V : Opens E'} {W : Opens E''} {n : ℕ}

/-- The pullback along a map that is the identity on `U`. -/
theorem pull_of_eqOn_id {φ : E → E} (hφ : ContDiffOn ℝ ∞ φ U) (h : MapsTo φ U U)
    (hid : ∀ x ∈ U, φ x = x) (η : smoothForms F U n) : pull φ hφ h η = η := by
  ext1 x hx
  have h₁ : φ =ᶠ[𝓝 x] id := Filter.eventuallyEq_of_mem (U.isOpen.mem_nhds hx) hid
  rw [pull_apply _ _ _ hx, h₁.fderiv_eq, hid x hx, fderiv_id]
  rfl

end MathlibExt.SmoothForms
