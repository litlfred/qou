import QOU.Transcendental.MathlibExt.SmoothForms.PullPull

/-!
# Smooth forms on an open set of a normed space, step 14 of 17: `contDiffOn_postcomp`

The overview is in `QOU.Transcendental.MathlibExt.SmoothForms`.

Archimedean step: T3 `SmoothForms.contDiffOn_postcomp`
-/

namespace MathlibExt.SmoothForms

open ManifoldForms Set TopologicalSpace
open scoped Topology ContDiff

variable {E E' E'' : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup E'] [NormedSpace ℝ E'] [NormedAddCommGroup E''] [NormedSpace ℝ E'']
  (F : Type*) [NormedAddCommGroup F] [NormedSpace ℝ F]

variable {F} {U : Opens E} {V : Opens E'} {W : Opens E''} {n : ℕ}

variable {F' : Type*} [NormedAddCommGroup F'] [NormedSpace ℝ F']

theorem contDiffOn_postcomp (T : F →L[ℝ] F') (η : smoothForms F U n) :
    ContDiffOn ℝ ∞ (fun x => T.compContinuousAlternatingMap (η.1 x)) U :=
  (ContinuousLinearMap.compContinuousAlternatingMapCLM ℝ E F F' (ι := Fin n) T).contDiff
    |>.comp_contDiffOn η.2.1

end MathlibExt.SmoothForms
