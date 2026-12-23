import QOU.Transcendental.MathlibExt.StraightSimplex.ConeOpApply

/-!
# Integration of forms over straight simplices, step 3 of 8: `cone_d`

The overview is in `QOU.Transcendental.MathlibExt.StraightSimplex`.

Archimedean step: T3 `SmoothForms.cone_d`
-/

namespace MathlibExt.SmoothForms

open Poincare ManifoldForms Set TopologicalSpace MeasureTheory
open scoped Topology ContDiff

variable {E E' F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup E'] [NormedSpace ℝ E'] [NormedAddCommGroup F] [NormedSpace ℝ F]
  [CompleteSpace F] {U : Opens E} {V : Opens E'} {n : ℕ}

omit [CompleteSpace F] in
theorem cone_d (hU : Convex ℝ (U : Set E)) (p : U) (η : smoothForms F U n) {x : E} (hx : x ∈ U) :
    cone (p : E) (d η).1 x = cone (p : E) (extDeriv η.1) x := by
  refine intervalIntegral.integral_congr fun t ht => ?_
  rw [uIcc_of_le zero_le_one] at ht
  simp only [coneIntegrand]
  rw [d_apply _ (ray_mem (hU.starConvex p.2) hx ht)]

end MathlibExt.SmoothForms
