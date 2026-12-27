import QOU.Transcendental.MathlibExt.FigureEightGrowth.MurakamiTheorem.HalfPowLower

/-!
# Murakami's theorem for the figure-eight knot: `half_pow_sq`

A step of `MurakamiTheorem`.

Archimedean step: T3 half_pow_sq
-/

set_option autoImplicit false

open Complex Filter Topology Set Asymptotics
open QOU.MathlibExt (cLiTwo cLiTwoExt cLiTwoExt_eq_cLiTwo invCombo invCombo_eq invDomain)
open QOU.BraidKnot.HabiroNewtonLadder (coloredJones41 coloredJones41_eq_newton_sum newtonLadder lam)
open scoped ComplexConjugate

namespace MathlibExt.FigureEightGrowth

variable {u : ℝ}

theorem half_pow_sq (z : ℂ) : (z ^ (1 / 2 : ℂ)) ^ 2 = z := by
  rw [← Complex.cpow_nat_mul]; norm_num

end MathlibExt.FigureEightGrowth
