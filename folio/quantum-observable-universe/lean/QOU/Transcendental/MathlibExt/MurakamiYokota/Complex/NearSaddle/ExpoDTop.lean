import QOU.Transcendental.MathlibExt.MurakamiYokota.Complex.NearSaddle.SlitTop

/-!
# The growth rate near the saddle point: `expoD_top`

One step towards the theorem of Murakami and Yokota on the figure-eight knot for complex parameters;
see `MurakamiYokota/Complex.lean`.

Archimedean step: T3 `expoD_top`
-/

set_option autoImplicit false

open Complex Filter Topology Set
open MathlibExt.FigureEightGrowth
open QOU.MathlibExt (cLiTwo)

namespace MathlibExt.MurakamiYokota

theorem expoD_top : expoD 0 topPoint = 0 := by
  have h3 : (√3) ^ 2 = 3 := Real.sq_sqrt (by norm_num)
  have h3c : ((√3 : ℝ) : ℂ) ^ 2 = 3 := by exact_mod_cast h3
  have h := slit_top
  rw [sub_zero, sub_zero, exp_topPoint.1, exp_topPoint.2] at h
  rw [expoD, sub_zero, sub_zero, exp_topPoint.1, exp_topPoint.2, zero_add]
  have e : (1 : ℂ) - (1 / 2 - (√3 / 2 : ℝ) * I) = (1 - (1 / 2 + (√3 / 2 : ℝ) * I))⁻¹ := by
    refine eq_inv_of_mul_eq_one_left ?_
    push_cast
    linear_combination h3c / 4 - ((√3 : ℝ) : ℂ) ^ 2 / 4 * I_sq
  rw [e, Complex.log_inv _ (Complex.slitPlane_arg_ne_pi h.1), add_neg_cancel]

end MathlibExt.MurakamiYokota
