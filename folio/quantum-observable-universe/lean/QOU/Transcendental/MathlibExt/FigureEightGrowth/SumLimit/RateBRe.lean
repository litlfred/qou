import QOU.Transcendental.MathlibExt.FigureEightGrowth.SumLimit.RateBEq

/-!
# The limit of the sum: `rateB_re`

A step of `SumLimit`.

Archimedean step: T3 rateB_re
-/

set_option autoImplicit false

open Complex Filter Topology Set
open QOU.MathlibExt (cLiTwo)
open scoped ComplexConjugate

namespace MathlibExt.FigureEightGrowth

variable {u : ℝ}

theorem rateB_re (u : ℝ) : (rateB u).re = 2 * Real.pi / ‖xiOf u‖ ^ 2 := by
  rw [rateB_eq, Complex.re_ofReal_mul]; simp; ring

end MathlibExt.FigureEightGrowth
