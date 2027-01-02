import QOU.Transcendental.MathlibExt.MurakamiYokota.Complex.GrowthRate.IsClosedStrip

/-!
# The growth rate for small parameters: `xiC_ne_zero`

One step towards the theorem of Murakami and Yokota on the figure-eight knot for complex parameters;
see `MurakamiYokota/Complex.lean`.

Archimedean step: T3 `xiC_ne_zero`
-/

set_option autoImplicit false

open Complex Filter Topology Set ClausenFunctionMathlibFiller
open MathlibExt.FigureEightGrowth
open QOU.MathlibExt (cLiTwo continuousOn_cLiTwo_closedBall)

namespace MathlibExt.MurakamiYokota

theorem xiC_ne_zero {u : ℂ} (hu : ‖u‖ ≤ 1) : xiC u ≠ 0 := fun h => by
  have h1 := congrArg Complex.im h
  rw [xiC_im, Complex.zero_im] at h1
  have := (abs_le.1 ((abs_im_le_norm u).trans hu)).1
  linarith [Real.pi_gt_three]

end MathlibExt.MurakamiYokota
