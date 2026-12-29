import QOU.Transcendental.MathlibExt.MurakamiYokota.Complex.Interpolation.InterpCAdd

/-!
# Interpolation of the partial products: `interpC_zero`

One step towards the theorem of Murakami and Yokota on the figure-eight knot for complex parameters;
see `MurakamiYokota/Complex.lean`.

Archimedean step: T3 `interpC_zero`
-/

set_option autoImplicit false

open Complex Filter Topology Set
open QOU.MathlibExt (cLiTwo)
open MathlibExt.QPochhammerTheta (qPochInf qPochInf_eq_mul_shift)
open QOU.BraidKnot.HabiroNewtonLadder (coloredJones41 coloredJones41_eq_newton_sum newtonLadder lam)
open MathlibExt.FigureEightGrowth

namespace MathlibExt.MurakamiYokota

theorem interpC_zero {u h : ℂ} (hu : 0 < u.re) (hh : 0 < h.re) : interpC u h 0 = 1 := by
  unfold interpC
  have h1 := qPochInf_eq_mul_shift (exp (0 - u)) (norm_exp_neg_lt hh)
  have h2 : qPochInf (exp (-0 - u - h)) (exp (-h)) ≠ 0 :=
    qPochInf_ne_zero hh (by simp; linarith)
  have e : exp (0 - u) * exp (-h) = exp (-0 - u - h) := by rw [← Complex.exp_add]; congr 1; ring
  rw [h1, e, zero_sub, mul_zero, zero_div, Complex.exp_zero, one_mul]
  exact div_self (mul_ne_zero (one_sub_exp_neg_ne hu) h2)

end MathlibExt.MurakamiYokota
