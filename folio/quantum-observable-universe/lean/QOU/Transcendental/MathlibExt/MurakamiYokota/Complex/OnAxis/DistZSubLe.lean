import QOU.Transcendental.MathlibExt.MurakamiYokota.Complex.OnAxis.RateCImagEq

/-!
# The limit on the imaginary axis: `distZ_sub_le`

One step towards the theorem of Murakami and Yokota on the figure-eight knot for complex parameters;
see `MurakamiYokota/Complex.lean`.

Archimedean step: T3 `distZ_sub_le`
-/

set_option autoImplicit false

open Complex Filter Topology Set
open MathlibExt.FigureEightGrowth
open QOU.MathlibExt (cLiTwo cLiTwoExt)
open BlochWignerLobachevsky (Cl_2_neg)
open QOU.BraidKnot.HabiroNewtonLadder (coloredJones41)

namespace MathlibExt.MurakamiYokota

theorem distZ_sub_le (x y : ℝ) : distZ (x - y) ≤ distZ x + distZ y := by
  refine (round_le _ (round x - round y)).trans ?_
  have := abs_sub (x - round x) (y - round y)
  unfold distZ
  refine le_trans (le_of_eq ?_) this
  congr 1; push_cast; ring

end MathlibExt.MurakamiYokota
