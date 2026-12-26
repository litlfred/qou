import QOU.Transcendental.MathlibExt.PoincareLemma.ContDiffOnCone

/-!
# The Poincaré lemma on an open star-shaped set, step 8 of 18: `hasFDerivAt_ray`

The overview is in `QOU.Transcendental.MathlibExt.PoincareLemma`.

Archimedean step: T3 `Poincare.hasFDerivAt_ray`
-/

namespace MathlibExt.Poincare

open ContinuousAlternatingMap MeasureTheory Set
open scoped Topology ContDiff

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F]
  [NormedSpace ℝ F] {n : ℕ}

variable {U : Set E} {p : E}

theorem hasFDerivAt_ray (p x : E) (t : ℝ) :
    HasFDerivAt (fun y => ray p (y, t)) (t • ContinuousLinearMap.id ℝ E) x :=
  (((hasFDerivAt_id x).sub_const p).const_smul t).const_add p

end MathlibExt.Poincare
