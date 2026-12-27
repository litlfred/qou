import QOU.Transcendental.MathlibExt.FigureEightGrowth.MurakamiTheorem.SqrtNegPi

/-!
# Murakami's theorem for the figure-eight knot: `murakamiT_eq`

A step of `MurakamiTheorem`.

Archimedean step: T3 murakamiT_eq
-/

set_option autoImplicit false

open Complex Filter Topology Set Asymptotics
open QOU.MathlibExt (cLiTwo cLiTwoExt cLiTwoExt_eq_cLiTwo invCombo invCombo_eq invDomain)
open QOU.BraidKnot.HabiroNewtonLadder (coloredJones41 coloredJones41_eq_newton_sum newtonLadder lam)
open scoped ComplexConjugate

namespace MathlibExt.FigureEightGrowth

variable {u : ℝ}

theorem murakamiT_eq (hu : 0 < u) (hu1 : 2 * Real.cosh u < 3) :
    murakamiT u = -I / Real.sin (saddleAngle u) := by
  have hm := saddleAngle_mem hu hu1
  have hsin : 0 < Real.sin (saddleAngle u) :=
    Real.sin_pos_of_pos_of_lt_pi hm.1 (by linarith [hm.2, Real.pi_pos])
  have h1 : -((Real.exp u + Real.exp (-u) + 1) * (Real.exp u + Real.exp (-u) - 3)) =
      (2 * Real.sin (saddleAngle u)) ^ 2 := by
    have h2 : Real.exp u + Real.exp (-u) = 2 * Real.cosh u := by rw [Real.cosh_eq]; ring
    rw [h2, mul_pow, Real.sin_sq, cos_saddleAngle hu hu1]; ring
  rw [murakamiT, h1, Real.sqrt_sq (by positivity)]
  have : (Real.sin (saddleAngle u) : ℂ) ≠ 0 := by exact_mod_cast hsin.ne'
  rw [div_eq_div_iff (mul_ne_zero I_ne_zero
      (by push_cast at this ⊢; exact mul_ne_zero two_ne_zero this)) this]
  push_cast; linear_combination (2 * sin (saddleAngle u : ℂ)) * I_sq

end MathlibExt.FigureEightGrowth
