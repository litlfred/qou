import QOU.Transcendental.MathlibExt.MurakamiYokota.Complex.LargestProduct.DistZPos

/-!
# The largest partial product: `distZ_le`

One step towards the theorem of Murakami and Yokota on the figure-eight knot for complex parameters;
see `MurakamiYokota/Complex.lean`.

Archimedean step: T3 `distZ_le`
-/

set_option autoImplicit false

open Filter Topology Set

namespace MathlibExt.MurakamiYokota

theorem distZ_le (x : ℝ) : distZ x ≤ 1 / 2 := abs_sub_round x

end MathlibExt.MurakamiYokota
