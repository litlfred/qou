import QOU.Transcendental.MathlibExt.MurakamiYokota.Complex.LargestProduct.AbsCosFLeMul

/-!
# The largest partial product: `log_div_tendsto_zero`

One step towards the theorem of Murakami and Yokota on the figure-eight knot for complex parameters;
see `MurakamiYokota/Complex.lean`.

Archimedean step: T3 `log_div_tendsto_zero`
-/

set_option autoImplicit false

open Filter Topology Set

namespace MathlibExt.MurakamiYokota

theorem log_div_tendsto_zero : Tendsto (fun N : ℕ => Real.log N / N) atTop (𝓝 0) :=
  Real.isLittleO_log_id_atTop.tendsto_div_nhds_zero.comp tendsto_natCast_atTop_atTop

end MathlibExt.MurakamiYokota
