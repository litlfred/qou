import QOU.Transcendental.MathlibExt.FigureEightGrowth.GrowthFunction.HasDerivAtCLiTwoExp

/-!
# The growth function on the imaginary axis: `continuousOn_cLiTwo_exp`

A step of `GrowthFunction`.

Archimedean step: T3 continuousOn_cLiTwo_exp
-/

set_option autoImplicit false

open Complex Filter Topology Set
open QOU.MathlibExt (cLiTwo cLiTwoExt cLiTwoExt_eq_cLiTwo cLiTwo_one hasDerivAt_cLiTwoExt'
  continuousOn_cLiTwo_closedBall)
open scoped ComplexConjugate

namespace MathlibExt.FigureEightGrowth

theorem continuousOn_cLiTwo_exp : ContinuousOn (fun z => cLiTwo (exp z)) {z | z.re ≤ 0} := by
  refine continuousOn_cLiTwo_closedBall.comp Complex.continuous_exp.continuousOn fun z hz => ?_
  rw [mem_closedBall_zero_iff, norm_exp, Real.exp_le_one_iff]; exact hz

end MathlibExt.FigureEightGrowth
