import QOU.Transcendental.MathlibExt.FigureEightGrowth.SumLimit.GrowthFactor

/-!
# The limit of the sum: `norm_growth_factor`

A step of `SumLimit`.

Archimedean step: T3 norm_growth_factor
-/

set_option autoImplicit false

open Complex Filter Topology Set
open QOU.MathlibExt (cLiTwo)
open scoped ComplexConjugate

namespace MathlibExt.FigureEightGrowth

variable {u : ℝ}

theorem norm_growth_factor (u y : ℝ) (N : ℕ) :
    ‖exp (N * rateB u * growthG u y)‖ = Real.exp (N / ‖xiOf u‖ ^ 2 *
        (2 * Real.pi * growthG u y)) := by
  rw [norm_exp]
  have : (N * rateB u * growthG u y : ℂ) = ((N * growthG u y : ℝ) : ℂ) * rateB u :=
      by push_cast; ring
  rw [this, Complex.re_ofReal_mul, rateB_re]; congr 1; ring

end MathlibExt.FigureEightGrowth
