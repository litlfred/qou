import QOU.Transcendental.MathlibExt.FigureEightGrowth.GrowthFunction.GrowthGReflect

/-!
# The growth function on the imaginary axis: `cos_saddleAngle`

A step of `GrowthFunction`.

Archimedean step: T3 cos_saddleAngle
-/

set_option autoImplicit false

open Complex Filter Topology Set
open QOU.MathlibExt (cLiTwo cLiTwoExt cLiTwoExt_eq_cLiTwo cLiTwo_one hasDerivAt_cLiTwoExt'
  continuousOn_cLiTwo_closedBall)
open scoped ComplexConjugate

namespace MathlibExt.FigureEightGrowth

variable {u : ℝ}

/-- `θ = arccos (cosh u - 1/2)`, so that `φ(u) = -iθ`. -/
noncomputable def saddleAngle (u : ℝ) : ℝ := Real.arccos (Real.cosh u - 1 / 2)

end MathlibExt.FigureEightGrowth

open Complex Filter Topology Set
open QOU.MathlibExt (cLiTwo cLiTwoExt cLiTwoExt_eq_cLiTwo cLiTwo_one hasDerivAt_cLiTwoExt'
  continuousOn_cLiTwo_closedBall)
open scoped ComplexConjugate

namespace MathlibExt.FigureEightGrowth

variable {u : ℝ}

variable (hu : 0 < u) (hu1 : 2 * Real.cosh u < 3)

include hu hu1

theorem cos_saddleAngle : Real.cos (saddleAngle u) = Real.cosh u - 1 / 2 := by
  have := Real.one_lt_cosh.2 hu.ne'
  exact Real.cos_arccos (by linarith) (by linarith)

end MathlibExt.FigureEightGrowth
