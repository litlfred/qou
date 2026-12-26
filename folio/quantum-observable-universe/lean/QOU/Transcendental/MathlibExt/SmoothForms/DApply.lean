import QOU.Transcendental.MathlibExt.SmoothForms.ContDiffOnD

/-!
# Smooth forms on an open set of a normed space, step 7 of 17: `d_apply`

The overview is in `QOU.Transcendental.MathlibExt.SmoothForms`.

Archimedean step: T3 `SmoothForms.d_apply`
-/

namespace MathlibExt.SmoothForms

open ManifoldForms Set TopologicalSpace
open scoped Topology ContDiff

variable {E E' E'' : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup E'] [NormedSpace ℝ E'] [NormedAddCommGroup E''] [NormedSpace ℝ E'']
  (F : Type*) [NormedAddCommGroup F] [NormedSpace ℝ F]

variable {F} {U : Opens E} {V : Opens E'} {W : Opens E''} {n : ℕ}

/-- The exterior derivative on smooth forms. -/
noncomputable def d : smoothForms F U n →ₗ[ℝ] smoothForms F U (n + 1) where
  toFun η := ofFun (extDeriv η.1) (contDiffOn_d η)
  map_add' η ζ := by
    ext1 x hx
    rw [ofFun_apply _ hx, Submodule.coe_add, Submodule.coe_add, Pi.add_apply, ofFun_apply _ hx,
      ofFun_apply _ hx, extDeriv_add (differentiableAt η hx) (differentiableAt ζ hx)]
  map_smul' c η := by
    ext1 x hx
    rw [ofFun_apply _ hx, Submodule.coe_smul, Submodule.coe_smul, Pi.smul_apply, ofFun_apply _ hx,
      extDeriv_smul]
    rfl

theorem d_apply (η : smoothForms F U n) {x : E} (hx : x ∈ U) : (d η).1 x = extDeriv η.1 x :=
  ofFun_apply (contDiffOn_d η) hx

end MathlibExt.SmoothForms
