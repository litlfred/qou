import QOU.Transcendental.MathlibExt.MurakamiYokota.Complex.LargestProduct.DistZIntSub

/-!
# The largest partial product: `distZ_neg`

One step towards the theorem of Murakami and Yokota on the figure-eight knot for complex parameters;
see `MurakamiYokota/Complex.lean`.

Archimedean step: T3 `distZ_neg`
-/

set_option autoImplicit false

open Filter Topology Set

namespace MathlibExt.MurakamiYokota

theorem distZ_neg (x : ℝ) : distZ (-x) = distZ x := by
  simpa using distZ_int_sub 0 x

end MathlibExt.MurakamiYokota
