import QOU.Transcendental.MathlibExt.MurakamiYokota.Complex.LargestProduct.DistZNeg

/-!
# The largest partial product: `distZ_pos`

One step towards the theorem of Murakami and Yokota on the figure-eight knot for complex parameters;
see `MurakamiYokota/Complex.lean`.

Archimedean step: T3 `distZ_pos`
-/

set_option autoImplicit false

open Filter Topology Set

namespace MathlibExt.MurakamiYokota

theorem distZ_pos {x : ℝ} (h : Irrational x) : 0 < distZ x :=
  abs_pos.2 (sub_ne_zero.2 (h.ne_int _))

end MathlibExt.MurakamiYokota
