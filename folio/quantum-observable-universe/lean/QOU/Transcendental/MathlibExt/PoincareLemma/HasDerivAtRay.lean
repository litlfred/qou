import QOU.Transcendental.MathlibExt.PoincareLemma.HasFDerivAtRay

/-!
# The Poincaré lemma on an open star-shaped set, step 9 of 18: `hasDerivAt_ray`

The overview is in `QOU.Transcendental.MathlibExt.PoincareLemma`.

Archimedean step: T3 `Poincare.hasDerivAt_ray`
-/

namespace MathlibExt.Poincare

open ContinuousAlternatingMap MeasureTheory Set
open scoped Topology ContDiff

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F]
  [NormedSpace ℝ F] {n : ℕ}

variable {U : Set E} {p : E}

theorem hasDerivAt_ray (p x : E) (t : ℝ) :
    HasDerivAt (fun s => ray p (x, s)) (x - p) t := by
  simpa [ray] using ((hasDerivAt_id t).smul_const (x - p)).const_add p

end MathlibExt.Poincare
