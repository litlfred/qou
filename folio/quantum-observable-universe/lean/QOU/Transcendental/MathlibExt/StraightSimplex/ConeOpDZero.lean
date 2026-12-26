import QOU.Transcendental.MathlibExt.StraightSimplex.DConeOpAdd

/-!
# Integration of forms over straight simplices, step 5 of 8: `coneOp_d_zero`

The overview is in `QOU.Transcendental.MathlibExt.StraightSimplex`.

Archimedean step: T3 `SmoothForms.coneOp_d_zero`
-/

namespace MathlibExt.SmoothForms

open Poincare ManifoldForms Set TopologicalSpace MeasureTheory
open scoped Topology ContDiff

variable {E E' F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup E'] [NormedSpace ℝ E'] [NormedAddCommGroup F] [NormedSpace ℝ F]
  [CompleteSpace F] {U : Opens E} {V : Opens E'} {n : ℕ}

theorem coneOp_d_zero (hU : Convex ℝ (U : Set E)) (p : U) (η : smoothForms F U 0) {x : E}
    (hx : x ∈ U) : (coneOp hU p (d η)).1 x = η.1 x - η.1 p := by
  rw [coneOp_apply _ _ _ hx, cone_d hU p η hx]
  exact cone_extDeriv_zero U.isOpen (hU.starConvex p.2) (η.2.1.of_le (by simp)) hx

end MathlibExt.SmoothForms
