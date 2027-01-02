import QOU.Transcendental.MathlibExt.FigureEightGrowth.MurakamiTheorem

/-!
# Interpolation of the partial products: `xiC_re`

One step towards the theorem of Murakami and Yokota on the figure-eight knot for complex parameters;
see `MurakamiYokota/Complex.lean`.

Archimedean step: T3 `xiC_re`
-/

set_option autoImplicit false

open Complex Filter Topology Set
open QOU.MathlibExt (cLiTwo)
open MathlibExt.QPochhammerTheta (qPochInf qPochInf_eq_mul_shift)
open QOU.BraidKnot.HabiroNewtonLadder (coloredJones41 coloredJones41_eq_newton_sum newtonLadder lam)
open MathlibExt.FigureEightGrowth

namespace MathlibExt.MurakamiYokota

/-- `ξ = u + 2πi` for complex `u`. -/
noncomputable def xiC (u : ℂ) : ℂ := u + 2 * Real.pi * I

theorem xiC_re (u : ℂ) : (xiC u).re = u.re := by simp [xiC]

end MathlibExt.MurakamiYokota
