import QOU.Transcendental.MathlibExt.FigureEightGrowth.GrowthFunction.ContinuousOnCLiTwoExp

/-!
# The growth function on the imaginary axis: `arg_one_sub_nonpos`

A step of `GrowthFunction`.

Archimedean step: T3 arg_one_sub_nonpos
-/

set_option autoImplicit false

open Complex Filter Topology Set
open QOU.MathlibExt (cLiTwo cLiTwoExt cLiTwoExt_eq_cLiTwo cLiTwo_one hasDerivAt_cLiTwoExt'
  continuousOn_cLiTwo_closedBall)
open scoped ComplexConjugate

namespace MathlibExt.FigureEightGrowth

theorem arg_one_sub_nonpos {x : ℂ} (hx : ‖x‖ < 1) (hi : 0 ≤ x.im) : (log (1 - x)).im ≤ 0 := by
  have : 0 ≤ (1 - x).re := by have := (re_le_norm x).trans_lt hx; simp; linarith
  rw [log_im, Complex.arg_of_re_nonneg this]
  refine Real.arcsin_nonpos.2 (div_nonpos_of_nonpos_of_nonneg ?_ (norm_nonneg _))
  simpa using hi

end MathlibExt.FigureEightGrowth
