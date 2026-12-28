import QOU.Transcendental.MathlibExt.FigureEightGrowth.GrowthFunction.GrowthGAnti

/-!
# The growth function on the imaginary axis: `growthG_mono`

A step of `GrowthFunction`.

Archimedean step: T3 growthG_mono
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

theorem growthG_mono : StrictMonoOn (growthG u)
    (Icc (saddleAngle u) (2 * Real.pi - saddleAngle u)) := by
  refine strictMonoOn_of_deriv_pos (convex_Icc _ _)
    (fun y _ => (hasDerivAt_growthG hu y).continuousAt.continuousWithinAt) fun y hy => ?_
  rw [interior_Icc] at hy
  rw [(hasDerivAt_growthG hu y).deriv]
  exact deriv_growthG_pos hu hu1 hy.1 hy.2

end MathlibExt.FigureEightGrowth
