import QOU.Transcendental.MathlibExt.StraightSimplex.ConeD

/-!
# Integration of forms over straight simplices, step 4 of 8: `d_coneOp_add`

The overview is in `QOU.Transcendental.MathlibExt.StraightSimplex`.

Archimedean step: T3 `SmoothForms.d_coneOp_add`
-/

namespace MathlibExt.SmoothForms

open Poincare ManifoldForms Set TopologicalSpace MeasureTheory
open scoped Topology ContDiff

variable {E E' F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup E'] [NormedSpace ℝ E'] [NormedAddCommGroup F] [NormedSpace ℝ F]
  [CompleteSpace F] {U : Opens E} {V : Opens E'} {n : ℕ}

/-- The homotopy formula. -/
theorem d_coneOp_add (hU : Convex ℝ (U : Set E)) (p : U) (η : smoothForms F U (n + 1)) :
    d (coneOp hU p η) + coneOp hU p (d η) = η := by
  ext1 x hx
  rw [Submodule.coe_add, Pi.add_apply, d_apply _ hx, coneOp_apply _ _ _ hx, cone_d hU p η hx,
    show extDeriv (coneOp hU p η).1 x = _ from (ofFun_eventuallyEq
      (contDiffOn_cone U.isOpen (hU.starConvex p.2) η.2.1) hx).extDeriv_eq]
  exact extDeriv_cone_add U.isOpen (hU.starConvex p.2) (η.2.1.of_le (by simp)) hx

end MathlibExt.SmoothForms
