import QOU.Transcendental.MathlibExt.MurakamiYokota.Complex.GrowthRate.ExistsNear
import QOU.Transcendental.MathlibExt.MurakamiYokota.Complex.SaddlePoint.ExistsPhiCBound
import QOU.Transcendental.MathlibExt.MurakamiYokota.Complex.Calculus.SecondOrder

/-!
# The growth rate near the saddle point: `hasDerivAt_expoC`

One step towards the theorem of Murakami and Yokota on the figure-eight knot for complex parameters;
see `MurakamiYokota/Complex.lean`.

Archimedean step: T3 `hasDerivAt_expoC`
-/

set_option autoImplicit false

open Complex Filter Topology Set
open MathlibExt.FigureEightGrowth
open QOU.MathlibExt (cLiTwo)

namespace MathlibExt.MurakamiYokota

/-- The derivative of the exponent. -/
noncomputable def expoD (u w : ℂ) : ℂ := u + log (1 - exp (-w - u)) + log (1 - exp (w - u))

/-- The second derivative of the exponent. -/
noncomputable def expoDD (u w : ℂ) : ℂ :=
  exp (-w - u) / (1 - exp (-w - u)) - exp (w - u) / (1 - exp (w - u))

/-- The saddle point for `u = 0`. -/
noncomputable def topPoint : ℂ := (5 * Real.pi / 3 : ℝ) * I

theorem hasDerivAt_expoC {u w : ℂ} (h : |w.re| < u.re) :
    HasDerivAt (expoC u) (expoD u w) w := by
  obtain ⟨h1, h2⟩ := abs_lt.1 h
  have a1 := (hasDerivAt_cLiTwo_exp (w := -w - u) (by simp; linarith)).comp w
    (h := fun w => -w - u) (((hasDerivAt_id w).neg).sub_const u)
  have a2 := (hasDerivAt_cLiTwo_exp (w := w - u) (by simp; linarith)).comp w
    (h := fun w => w - u) ((hasDerivAt_id w).sub_const u)
  have a3 := ((hasDerivAt_id w).const_mul u).add a1 |>.sub a2
  refine a3.congr_deriv ?_
  unfold expoD; ring

end MathlibExt.MurakamiYokota
