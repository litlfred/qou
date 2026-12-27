import QOU.Transcendental.MathlibExt.FigureEightGrowth.SumLimit.RateBRe

/-!
# The limit of the sum: `growth_factor`

A step of `SumLimit`.

Archimedean step: T3 growth_factor
-/

set_option autoImplicit false

open Complex Filter Topology Set
open QOU.MathlibExt (cLiTwo)
open scoped ComplexConjugate

namespace MathlibExt.FigureEightGrowth

variable {u : ℝ}

theorem growth_factor (u y : ℝ) (N : ℕ) :
    expoF u (y * I) / (xiOf u / N) = N * rateB u * growthG u y := by
  rw [expoF_axis, div_div_eq_mul_div, rateB]; ring

end MathlibExt.FigureEightGrowth
