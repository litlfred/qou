import QOU.Transcendental.MathlibExt.FigureEightGrowth.GrowthFunction.DerivGrowthGNeg

/-!
# The growth function on the imaginary axis: `deriv_growthG_pos`

A step of `GrowthFunction`.

Archimedean step: T3 deriv_growthG_pos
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

theorem deriv_growthG_pos {y : ℝ} (h0 : saddleAngle u < y) (h : y < 2 * Real.pi - saddleAngle u) :
    0 < Real.log (2 * Real.cosh u - 2 * Real.cos y) := by
  have hm := saddleAngle_mem hu hu1
  have hc : Real.cos y < Real.cos (saddleAngle u) := by
    rcases le_total y Real.pi with hy | hy
    · exact Real.cos_lt_cos_of_nonneg_of_le_pi hm.1.le hy h0
    · rw [← Real.cos_two_pi_sub y]
      exact Real.cos_lt_cos_of_nonneg_of_le_pi hm.1.le (by linarith) (by linarith)
  rw [cos_saddleAngle hu hu1] at hc
  exact Real.log_pos (by linarith)

end MathlibExt.FigureEightGrowth
