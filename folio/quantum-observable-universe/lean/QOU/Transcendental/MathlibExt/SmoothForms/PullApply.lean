import QOU.Transcendental.MathlibExt.SmoothForms.ContDiffOnPull

/-!
# Smooth forms on an open set of a normed space, step 10 of 17: `pull_apply`

The overview is in `QOU.Transcendental.MathlibExt.SmoothForms`.

Archimedean step: T3 `SmoothForms.pull_apply`
-/

namespace MathlibExt.SmoothForms

open ManifoldForms Set TopologicalSpace
open scoped Topology ContDiff

variable {E E' E'' : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup E'] [NormedSpace ℝ E'] [NormedAddCommGroup E''] [NormedSpace ℝ E'']
  (F : Type*) [NormedAddCommGroup F] [NormedSpace ℝ F]

variable {F} {U : Opens E} {V : Opens E'} {W : Opens E''} {n : ℕ}

/-- The pullback of smooth forms along a smooth map. -/
noncomputable def pull (φ : E → E') (hφ : ContDiffOn ℝ ∞ φ U) (h : MapsTo φ U V) :
    smoothForms F V n →ₗ[ℝ] smoothForms F U n where
  toFun η := ofFun (pullback φ η.1) (contDiffOn_pull hφ h η)
  map_add' η ζ := by
    ext1 x hx
    rw [ofFun_apply _ hx, Submodule.coe_add, Submodule.coe_add, Pi.add_apply, ofFun_apply _ hx,
      ofFun_apply _ hx]
    rfl
  map_smul' c η := by
    ext1 x hx
    rw [ofFun_apply _ hx, Submodule.coe_smul, Submodule.coe_smul, Pi.smul_apply, ofFun_apply _ hx]
    rfl

theorem pull_apply {φ : E → E'} (hφ : ContDiffOn ℝ ∞ φ U) (h : MapsTo φ U V)
    (η : smoothForms F V n) {x : E} (hx : x ∈ U) :
    (pull φ hφ h η).1 x = (η.1 (φ x)).compContinuousLinearMap (fderiv ℝ φ x) :=
  ofFun_apply (contDiffOn_pull hφ h η) hx

end MathlibExt.SmoothForms
