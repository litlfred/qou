import QOU.Transcendental.MathlibExt.FigureEightGrowth.Interpolation.XiOfIm

/-!
# An interpolation of the partial products: `exp_xiOf`

A step of `Interpolation`.

Archimedean step: T3 exp_xiOf
-/

set_option autoImplicit false

open Complex Filter Topology Set
open MathlibExt.QPochhammerTheta (qPochInf qPochInf_eq_mul_shift)
open QOU.MathlibExt (cLiTwo cLiTwo_one)
open scoped ComplexConjugate

namespace MathlibExt.FigureEightGrowth

theorem exp_xiOf (u : ℝ) : exp (xiOf u) = Real.exp u := by
  rw [xiOf, Complex.exp_periodic, Complex.ofReal_exp]

end MathlibExt.FigureEightGrowth
