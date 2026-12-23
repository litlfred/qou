import QOU.Transcendental.MathlibExt.SmoothForms.OfFunEventuallyEq

/-!
# Smooth forms on an open set of a normed space, step 4 of 17: `contDiffAt`

The overview is in `QOU.Transcendental.MathlibExt.SmoothForms`.

Archimedean step: T3 `SmoothForms.contDiffAt`
-/

namespace MathlibExt.SmoothForms

open ManifoldForms Set TopologicalSpace
open scoped Topology ContDiff

variable {E E' E'' : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup E'] [NormedSpace ℝ E'] [NormedAddCommGroup E''] [NormedSpace ℝ E'']
  (F : Type*) [NormedAddCommGroup F] [NormedSpace ℝ F]

variable {F} {U : Opens E} {V : Opens E'} {W : Opens E''} {n : ℕ}

theorem contDiffAt (η : smoothForms F U n) {x : E} (hx : x ∈ U) : ContDiffAt ℝ ∞ η.1 x :=
  η.2.1.contDiffAt (U.isOpen.mem_nhds hx)

end MathlibExt.SmoothForms
