import QOU.Transcendental.MathlibExt.FigureEightGrowth.GrowthFunction.DerivGrowthGPos

/-!
# The growth function on the imaginary axis: `growthG_anti`

A step of `GrowthFunction`.

Archimedean step: T3 growthG_anti
-/

set_option autoImplicit false

open Complex Filter Topology Set
open QOU.MathlibExt (cLiTwo cLiTwoExt cLiTwoExt_eq_cLiTwo cLiTwo_one hasDerivAt_cLiTwoExt'
  continuousOn_cLiTwo_closedBall)
open scoped ComplexConjugate

namespace MathlibExt.FigureEightGrowth

variable {u : ℝ}

variable (hu : 0 < u) (hu1 : 2 * Real.cosh u < 3)

include hu hu1

theorem growthG_anti : StrictAntiOn (growthG u) (Icc 0 (saddleAngle u)) := by
  refine strictAntiOn_of_deriv_neg (convex_Icc _ _)
    (fun y _ => (hasDerivAt_growthG hu y).continuousAt.continuousWithinAt) fun y hy => ?_
  rw [interior_Icc] at hy
  rw [(hasDerivAt_growthG hu y).deriv]
  exact deriv_growthG_neg hu hu1 hy.1.le hy.2

end MathlibExt.FigureEightGrowth
