import QOU.Transcendental.MathlibExt.SmoothForms.DifferentiableAt

/-!
# Smooth forms on an open set of a normed space, step 6 of 17: `contDiffOn_d`

The overview is in `QOU.Transcendental.MathlibExt.SmoothForms`.

Archimedean step: T3 `SmoothForms.contDiffOn_d`
-/

namespace MathlibExt.SmoothForms

open ManifoldForms Set TopologicalSpace
open scoped Topology ContDiff

variable {E E' E'' : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup E'] [NormedSpace ℝ E'] [NormedAddCommGroup E''] [NormedSpace ℝ E'']
  (F : Type*) [NormedAddCommGroup F] [NormedSpace ℝ F]

variable {F} {U : Opens E} {V : Opens E'} {W : Opens E''} {n : ℕ}

theorem contDiffOn_d (η : smoothForms F U n) : ContDiffOn ℝ ∞ (extDeriv η.1) U :=
  Poincare.contDiffOn_extDeriv U.isOpen η.2.1 (by simp)

end MathlibExt.SmoothForms
