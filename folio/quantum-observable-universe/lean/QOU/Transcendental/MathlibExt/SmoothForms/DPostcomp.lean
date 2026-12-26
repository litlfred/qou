import QOU.Transcendental.MathlibExt.SmoothForms.PostcompApply

/-!
# Smooth forms on an open set of a normed space, step 16 of 17: `d_postcomp`

The overview is in `QOU.Transcendental.MathlibExt.SmoothForms`.

Archimedean step: T3 `SmoothForms.d_postcomp`
-/

namespace MathlibExt.SmoothForms

open ManifoldForms Set TopologicalSpace
open scoped Topology ContDiff

variable {E E' E'' : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup E'] [NormedSpace ℝ E'] [NormedAddCommGroup E''] [NormedSpace ℝ E'']
  (F : Type*) [NormedAddCommGroup F] [NormedSpace ℝ F]

variable {F} {U : Opens E} {V : Opens E'} {W : Opens E''} {n : ℕ}

variable {F' : Type*} [NormedAddCommGroup F'] [NormedSpace ℝ F']

theorem d_postcomp (T : F →L[ℝ] F') (η : smoothForms F U n) :
    d (postcomp T η) = postcomp T (d η) := by
  ext1 x hx
  rw [d_apply _ hx, postcomp_apply _ _ hx, d_apply _ hx,
    show extDeriv (postcomp T η).1 x = _ from
      (ofFun_eventuallyEq (contDiffOn_postcomp T η) hx).extDeriv_eq]
  have h := ((ContinuousLinearMap.compContinuousAlternatingMapCLM ℝ E F F' (ι := Fin n)
    T).hasFDerivAt.comp x (differentiableAt η hx).hasFDerivAt).fderiv
  refine (congrArg ContinuousAlternatingMap.alternatizeUncurryFin h).trans ?_
  ext v
  simp [extDeriv, ContinuousAlternatingMap.alternatizeUncurryFin_apply]

end MathlibExt.SmoothForms
