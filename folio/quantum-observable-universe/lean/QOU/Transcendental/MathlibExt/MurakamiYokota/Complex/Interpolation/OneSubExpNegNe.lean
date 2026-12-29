import QOU.Transcendental.MathlibExt.MurakamiYokota.Complex.Interpolation.XiCDiv

/-!
# Interpolation of the partial products: `one_sub_exp_neg_ne`

One step towards the theorem of Murakami and Yokota on the figure-eight knot for complex parameters;
see `MurakamiYokota/Complex.lean`.

Archimedean step: T3 `one_sub_exp_neg_ne`
-/

set_option autoImplicit false

open Complex Filter Topology Set
open QOU.MathlibExt (cLiTwo)
open MathlibExt.QPochhammerTheta (qPochInf qPochInf_eq_mul_shift)
open QOU.BraidKnot.HabiroNewtonLadder (coloredJones41 coloredJones41_eq_newton_sum newtonLadder lam)
open MathlibExt.FigureEightGrowth

namespace MathlibExt.MurakamiYokota

theorem one_sub_exp_neg_ne {u : ℂ} (hu : 0 < u.re) : 1 - exp (-u) ≠ 0 := fun h => by
  have : ‖exp (-u)‖ = 1 := by rw [← sub_eq_zero.1 h, norm_one]
  rw [norm_exp, Real.exp_eq_one_iff, neg_re] at this
  linarith

end MathlibExt.MurakamiYokota
