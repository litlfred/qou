import QOU.Transcendental.MathlibExt.SmoothForms.ContDiffOnPostcomp

/-!
# Smooth forms on an open set of a normed space, step 15 of 17: `postcomp_apply`

The overview is in `QOU.Transcendental.MathlibExt.SmoothForms`.

Archimedean step: T3 `SmoothForms.postcomp_apply`
-/

namespace MathlibExt.SmoothForms

open ManifoldForms Set TopologicalSpace
open scoped Topology ContDiff

variable {E E' E'' : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup E'] [NormedSpace ℝ E'] [NormedAddCommGroup E''] [NormedSpace ℝ E'']
  (F : Type*) [NormedAddCommGroup F] [NormedSpace ℝ F]

variable {F} {U : Opens E} {V : Opens E'} {W : Opens E''} {n : ℕ}

variable {F' : Type*} [NormedAddCommGroup F'] [NormedSpace ℝ F']

/-- Composition of the values of a form with a continuous linear map. -/
noncomputable def postcomp (T : F →L[ℝ] F') : smoothForms F U n →ₗ[ℝ] smoothForms F' U n where
  toFun η := ofFun _ (contDiffOn_postcomp T η)
  map_add' η ζ := by
    ext1 x hx
    refine (ofFun_apply (contDiffOn_postcomp T (η + ζ)) hx).trans ?_
    rw [Submodule.coe_add, Submodule.coe_add, Pi.add_apply, Pi.add_apply,
      ofFun_apply (contDiffOn_postcomp T η) hx, ofFun_apply (contDiffOn_postcomp T ζ) hx]
    exact ContinuousAlternatingMap.ext fun v => map_add T _ _
  map_smul' c η := by
    ext1 x hx
    refine (ofFun_apply (contDiffOn_postcomp T (c • η)) hx).trans ?_
    rw [Submodule.coe_smul, Submodule.coe_smul, Pi.smul_apply, Pi.smul_apply,
      ofFun_apply (contDiffOn_postcomp T η) hx]
    exact ContinuousAlternatingMap.ext fun v => map_smul T _ _

theorem postcomp_apply (T : F →L[ℝ] F') (η : smoothForms F U n) {x : E} (hx : x ∈ U) :
    (postcomp T η).1 x = T.compContinuousAlternatingMap (η.1 x) :=
  ofFun_apply (contDiffOn_postcomp T η) hx

end MathlibExt.SmoothForms
