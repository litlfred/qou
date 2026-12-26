import QOU.Transcendental.MathlibExt.SmoothForms.ContDiffAt

/-!
# Smooth forms on an open set of a normed space, step 5 of 17: `differentiableAt`

The overview is in `QOU.Transcendental.MathlibExt.SmoothForms`.

Archimedean step: T3 `SmoothForms.differentiableAt`
-/

namespace MathlibExt.SmoothForms

open ManifoldForms Set TopologicalSpace
open scoped Topology ContDiff

variable {E E' E'' : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup E'] [NormedSpace ℝ E'] [NormedAddCommGroup E''] [NormedSpace ℝ E'']
  (F : Type*) [NormedAddCommGroup F] [NormedSpace ℝ F]

variable {F} {U : Opens E} {V : Opens E'} {W : Opens E''} {n : ℕ}

theorem differentiableAt (η : smoothForms F U n) {x : E} (hx : x ∈ U) :
    DifferentiableAt ℝ η.1 x :=
  (contDiffAt η hx).differentiableAt (by simp)

end MathlibExt.SmoothForms
