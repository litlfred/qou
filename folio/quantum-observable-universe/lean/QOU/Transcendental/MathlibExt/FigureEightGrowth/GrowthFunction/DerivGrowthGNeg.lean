import QOU.Transcendental.MathlibExt.FigureEightGrowth.GrowthFunction.SaddleAngleMem

/-!
# The growth function on the imaginary axis: `deriv_growthG_neg`

A step of `GrowthFunction`.

Archimedean step: T3 deriv_growthG_neg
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

theorem deriv_growthG_neg {y : ℝ} (h0 : 0 ≤ y) (h : y < saddleAngle u) :
    Real.log (2 * Real.cosh u - 2 * Real.cos y) < 0 := by
  have hm := saddleAngle_mem hu hu1
  have := Real.cos_lt_cos_of_nonneg_of_le_pi h0 (by have := hm.2; linarith [Real.pi_pos]) h
  rw [cos_saddleAngle hu hu1] at this
  exact Real.log_neg (two_cosh_sub_pos hu y) (by linarith)

end MathlibExt.FigureEightGrowth
