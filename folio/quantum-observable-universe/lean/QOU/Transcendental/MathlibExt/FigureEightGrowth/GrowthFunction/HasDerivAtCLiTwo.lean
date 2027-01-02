import QOU.Transcendental.MathlibExt.FigureEightGrowth.GrowthFunction.NormCLiTwoLe

/-!
# The growth function on the imaginary axis: `hasDerivAt_cLiTwo`

A step of `GrowthFunction`.

Archimedean step: T3 hasDerivAt_cLiTwo
-/

set_option autoImplicit false

open Complex Filter Topology Set
open QOU.MathlibExt (cLiTwo cLiTwoExt cLiTwoExt_eq_cLiTwo cLiTwo_one hasDerivAt_cLiTwoExt'
  continuousOn_cLiTwo_closedBall)
open scoped ComplexConjugate

namespace MathlibExt.FigureEightGrowth

theorem hasDerivAt_cLiTwo {x : ℂ} (h0 : x ≠ 0) (hx : ‖x‖ < 1) :
    HasDerivAt cLiTwo (-(log (1 - x) / x)) x := by
  have hm : x ∈ QOU.MathlibExt.notCut := by
    right
    have := (re_le_norm x).trans_lt hx
    linarith
  refine (hasDerivAt_cLiTwoExt' hm h0).congr_of_eventuallyEq ?_
  have : {y : ℂ | ‖y‖ < 1} ∈ 𝓝 x := (isOpen_lt continuous_norm continuous_const).mem_nhds hx
  filter_upwards [this] with y hy
  exact (cLiTwoExt_eq_cLiTwo hy).symm

end MathlibExt.FigureEightGrowth
