import QOU.Transcendental.MathlibExt.SmoothForms.DD

/-!
# Smooth forms on an open set of a normed space, step 9 of 17: `contDiffOn_pull`

The overview is in `QOU.Transcendental.MathlibExt.SmoothForms`.

Archimedean step: T3 `SmoothForms.contDiffOn_pull`
-/

namespace MathlibExt.SmoothForms

open ManifoldForms Set TopologicalSpace
open scoped Topology ContDiff

variable {E E' E'' : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup E'] [NormedSpace ℝ E'] [NormedAddCommGroup E''] [NormedSpace ℝ E'']
  (F : Type*) [NormedAddCommGroup F] [NormedSpace ℝ F]

variable {F} {U : Opens E} {V : Opens E'} {W : Opens E''} {n : ℕ}

theorem contDiffOn_pull {φ : E → E'} (hφ : ContDiffOn ℝ ∞ φ U) (h : MapsTo φ U V)
    (η : smoothForms F V n) : ContDiffOn ℝ ∞ (pullback φ η.1) U :=
  contDiffOn_pullback (by simp) U.isOpen hφ h η.2.1

end MathlibExt.SmoothForms
