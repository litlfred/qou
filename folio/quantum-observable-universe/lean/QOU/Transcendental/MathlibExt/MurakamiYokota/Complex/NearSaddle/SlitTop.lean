import QOU.Transcendental.MathlibExt.MurakamiYokota.Complex.NearSaddle.ExpTopPoint

/-!
# The growth rate near the saddle point: `slit_top`

One step towards the theorem of Murakami and Yokota on the figure-eight knot for complex parameters;
see `MurakamiYokota/Complex.lean`.

Archimedean step: T3 `slit_top`
-/

set_option autoImplicit false

open Complex Filter Topology Set
open MathlibExt.FigureEightGrowth
open QOU.MathlibExt (cLiTwo)

namespace MathlibExt.MurakamiYokota

theorem slit_top : 1 - exp (-topPoint - 0) ∈ slitPlane ∧ 1 - exp (topPoint - 0) ∈ slitPlane := by
  rw [sub_zero, sub_zero, exp_topPoint.1, exp_topPoint.2]
  constructor <;> left <;> simp <;> norm_num

end MathlibExt.MurakamiYokota
