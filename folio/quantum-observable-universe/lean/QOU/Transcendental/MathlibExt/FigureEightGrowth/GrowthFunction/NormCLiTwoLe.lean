import QOU.Transcendental.MathlibExt.FigureEightGrowth.GrowthFunction.CLiTwoConj

/-!
# The growth function on the imaginary axis: `norm_cLiTwo_le`

A step of `GrowthFunction`.

Archimedean step: T3 norm_cLiTwo_le
-/

set_option autoImplicit false

open Complex Filter Topology Set
open QOU.MathlibExt (cLiTwo cLiTwoExt cLiTwoExt_eq_cLiTwo cLiTwo_one hasDerivAt_cLiTwoExt'
  continuousOn_cLiTwo_closedBall)
open scoped ComplexConjugate

namespace MathlibExt.FigureEightGrowth

theorem norm_cLiTwo_le {x : ℂ} (hx : ‖x‖ ≤ 1) : ‖cLiTwo x‖ ≤ Real.pi ^ 2 / 6 := by
  rw [← (hasSum_cLiTwo hx).tsum_eq]
  refine tsum_of_norm_bounded hasSum_zeta_two fun m => ?_
  rw [norm_div, norm_pow, norm_pow, Complex.norm_natCast]
  gcongr
  exact pow_le_one₀ (norm_nonneg _) hx

end MathlibExt.FigureEightGrowth
