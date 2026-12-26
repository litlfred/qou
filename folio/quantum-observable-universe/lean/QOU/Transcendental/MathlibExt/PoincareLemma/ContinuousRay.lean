import QOU.Transcendental.MathlibExt.PoincareLemma.ContractionAlternatize

/-!
# The Poincaré lemma on an open star-shaped set, step 5 of 18: `continuous_ray`

The overview is in `QOU.Transcendental.MathlibExt.PoincareLemma`.

Archimedean step: T3 `Poincare.continuous_ray`
-/

namespace MathlibExt.Poincare

open ContinuousAlternatingMap MeasureTheory Set
open scoped Topology ContDiff

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F]
  [NormedSpace ℝ F] {n : ℕ}

theorem continuous_ray (p : E) : Continuous (ray p : E × ℝ → E) := by
  unfold ray
  fun_prop

end MathlibExt.Poincare
