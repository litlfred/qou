import QOU.Transcendental.MathlibExt.MurakamiYokota.Complex.NearSaddle.ExpoDTop

/-!
# The growth rate near the saddle point: `expoDD_top`

One step towards the theorem of Murakami and Yokota on the figure-eight knot for complex parameters;
see `MurakamiYokota/Complex.lean`.

Archimedean step: T3 `expoDD_top`
-/

set_option autoImplicit false

open Complex Filter Topology Set
open MathlibExt.FigureEightGrowth
open QOU.MathlibExt (cLiTwo)

namespace MathlibExt.MurakamiYokota

theorem expoDD_top : expoDD 0 topPoint = (√3 : ℝ) * I := by
  have h3 : (√3) ^ 2 = 3 := Real.sq_sqrt (by norm_num)
  have h3c : ((√3 : ℝ) : ℂ) ^ 2 = 3 := by exact_mod_cast h3
  have h := slit_top
  have n1 := slitPlane_ne_zero h.1
  have n2 := slitPlane_ne_zero h.2
  rw [expoDD]
  rw [sub_zero, exp_topPoint.1] at n1 ⊢
  rw [sub_zero, exp_topPoint.2] at n2 ⊢
  rw [div_sub_div _ _ n1 n2, div_eq_iff (mul_ne_zero n1 n2)]
  push_cast
  linear_combination -((√3 : ℝ) : ℂ) * I * h3c / 4 + ((√3 : ℝ) : ℂ) ^ 3 * I / 4 * I_sq

end MathlibExt.MurakamiYokota
