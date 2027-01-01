import QOU.Transcendental.MathlibExt.MurakamiYokota.Complex.Interpolation.XiCRe

/-!
# Interpolation of the partial products: `xiC_im`

One step towards the theorem of Murakami and Yokota on the figure-eight knot for complex parameters;
see `MurakamiYokota/Complex.lean`.

Archimedean step: T3 `xiC_im`
-/

set_option autoImplicit false

open Complex Filter Topology Set
open QOU.MathlibExt (cLiTwo)
open MathlibExt.QPochhammerTheta (qPochInf qPochInf_eq_mul_shift)
open QOU.BraidKnot.HabiroNewtonLadder (coloredJones41 coloredJones41_eq_newton_sum newtonLadder lam)
open MathlibExt.FigureEightGrowth

namespace MathlibExt.MurakamiYokota

theorem xiC_im (u : ℂ) : (xiC u).im = u.im + 2 * Real.pi := by simp [xiC]

end MathlibExt.MurakamiYokota
