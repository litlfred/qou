import QOU.Transcendental.MathlibExt.FigureEightGrowth.MurakamiTheorem.HalfPowSq

/-!
# Murakami's theorem for the figure-eight knot: `sqrt_neg_pi`

A step of `MurakamiTheorem`.

Archimedean step: T3 sqrt_neg_pi
-/

set_option autoImplicit false

open Complex Filter Topology Set Asymptotics
open QOU.MathlibExt (cLiTwo cLiTwoExt cLiTwoExt_eq_cLiTwo invCombo invCombo_eq invDomain)
open QOU.BraidKnot.HabiroNewtonLadder (coloredJones41 coloredJones41_eq_newton_sum newtonLadder lam)
open scoped ComplexConjugate

namespace MathlibExt.FigureEightGrowth

variable {u : ℝ}

theorem sqrt_neg_pi : ((-Real.pi : ℝ) : ℂ) ^ (1 / 2 : ℂ) = I * √Real.pi := by
  have hpi := Real.pi_pos
  have h1 := Complex.ofReal_cpow_of_nonpos (x := -Real.pi) (by linarith) (1 / 2)
  rw [h1, Complex.ofReal_neg, neg_neg, Real.sqrt_eq_rpow, Complex.ofReal_cpow hpi.le,
    show (Real.pi : ℂ) * I * (1 / 2) = Real.pi / 2 * I by ring, Complex.exp_pi_div_two_mul_I]
  push_cast; ring

end MathlibExt.FigureEightGrowth
