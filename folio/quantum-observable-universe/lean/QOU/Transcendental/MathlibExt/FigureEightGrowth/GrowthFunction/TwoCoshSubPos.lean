import QOU.Transcendental.MathlibExt.FigureEightGrowth.GrowthFunction.ImCLiTwoNonneg

/-!
# The growth function on the imaginary axis: `two_cosh_sub_pos`

A step of `GrowthFunction`.

Archimedean step: T3 two_cosh_sub_pos
-/

set_option autoImplicit false

open Complex Filter Topology Set
open QOU.MathlibExt (cLiTwo cLiTwoExt cLiTwoExt_eq_cLiTwo cLiTwo_one hasDerivAt_cLiTwoExt'
  continuousOn_cLiTwo_closedBall)
open scoped ComplexConjugate

namespace MathlibExt.FigureEightGrowth

/-- The growth function on the imaginary axis. -/
noncomputable def growthG (u y : ℝ) : ℝ := u * y - 2 * (cLiTwo (exp (-u + y * I))).im

end MathlibExt.FigureEightGrowth

open Complex Filter Topology Set
open QOU.MathlibExt (cLiTwo cLiTwoExt cLiTwoExt_eq_cLiTwo cLiTwo_one hasDerivAt_cLiTwoExt'
  continuousOn_cLiTwo_closedBall)
open scoped ComplexConjugate

namespace MathlibExt.FigureEightGrowth

variable {u : ℝ}

theorem two_cosh_sub_pos (hu : 0 < u) (y : ℝ) : 0 < 2 * Real.cosh u - 2 * Real.cos y := by
  have := Real.one_lt_cosh.2 hu.ne'
  have := Real.cos_le_one y
  linarith

end MathlibExt.FigureEightGrowth
