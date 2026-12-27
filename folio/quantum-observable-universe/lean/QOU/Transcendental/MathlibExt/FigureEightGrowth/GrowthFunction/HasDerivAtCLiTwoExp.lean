import QOU.Transcendental.MathlibExt.FigureEightGrowth.GrowthFunction.HasDerivAtCLiTwo

/-!
# The growth function on the imaginary axis: `hasDerivAt_cLiTwo_exp`

A step of `GrowthFunction`.

Archimedean step: T3 hasDerivAt_cLiTwo_exp
-/

set_option autoImplicit false

open Complex Filter Topology Set
open QOU.MathlibExt (cLiTwo cLiTwoExt cLiTwoExt_eq_cLiTwo cLiTwo_one hasDerivAt_cLiTwoExt'
  continuousOn_cLiTwo_closedBall)
open scoped ComplexConjugate

namespace MathlibExt.FigureEightGrowth

theorem hasDerivAt_cLiTwo_exp {w : ℂ} (hw : w.re < 0) :
    HasDerivAt (fun z => cLiTwo (exp z)) (-log (1 - exp w)) w := by
  have hn : ‖exp w‖ < 1 := by rw [norm_exp, Real.exp_lt_one_iff]; exact hw
  have h := (hasDerivAt_cLiTwo (exp_ne_zero w) hn).comp w (Complex.hasDerivAt_exp w)
  convert h using 1
  have := exp_ne_zero w
  field_simp

end MathlibExt.FigureEightGrowth
