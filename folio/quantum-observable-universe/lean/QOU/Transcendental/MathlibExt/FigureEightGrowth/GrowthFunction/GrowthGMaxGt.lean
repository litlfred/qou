import QOU.Transcendental.MathlibExt.FigureEightGrowth.GrowthFunction.GrowthGSaddleNeg

/-!
# The growth function on the imaginary axis: `growthG_max_gt`

A step of `GrowthFunction`.

Archimedean step: T3 growthG_max_gt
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

/-- the maximum is larger than the value at `2π` -/
theorem growthG_max_gt : 2 * Real.pi * u < growthG u (2 * Real.pi - saddleAngle u) := by
  rw [growthG_reflect]; have := growthG_saddle_neg hu hu1; linarith

end MathlibExt.FigureEightGrowth
