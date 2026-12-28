import QOU.Transcendental.MathlibExt.MurakamiYokota.Complex.NearSaddle.HasDerivAtExpoC

/-!
# The growth rate near the saddle point: `hasDerivAt_expoD`

One step towards the theorem of Murakami and Yokota on the figure-eight knot for complex parameters;
see `MurakamiYokota/Complex.lean`.

Archimedean step: T3 `hasDerivAt_expoD`
-/

set_option autoImplicit false

open Complex Filter Topology Set
open MathlibExt.FigureEightGrowth
open QOU.MathlibExt (cLiTwo)

namespace MathlibExt.MurakamiYokota

theorem hasDerivAt_expoD {u w : ℂ} (h1 : 1 - exp (-w - u) ∈ slitPlane)
    (h2 : 1 - exp (w - u) ∈ slitPlane) : HasDerivAt (expoD u) (expoDD u w) w := by
  have a1 := ((((hasDerivAt_id w).neg).sub_const u).cexp.const_sub 1).clog h1
  have a2 := (((hasDerivAt_id w).sub_const u).cexp.const_sub 1).clog h2
  refine ((a1.const_add u).add a2).congr_deriv ?_
  simp only [Pi.neg_apply, id, expoDD]; ring

end MathlibExt.MurakamiYokota
