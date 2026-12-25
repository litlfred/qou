import QOU.Transcendental.MathlibExt.QEulerSeries.QPochNeZero

/-!
# `QEulerSeries`, step 3 of 21: `tendsto_norm_one_sub`

One archimedean step per module; the overview is in `QEulerSeries.lean`.

Archimedean step: T2 tendsto_norm_one_sub
-/

set_option autoImplicit false

namespace MathlibExt.QEulerSeries

open Filter Topology Finset QOU.Core.QGammaTower QOU.Core.QRothe

variable {𝕜 : Type*} [NormedField 𝕜]

theorem tendsto_norm_one_sub {q : 𝕜} (hq : ‖q‖ < 1) :
    Tendsto (fun n : ℕ => ‖1 - q ^ (n + 1)‖) atTop (𝓝 1) := by
  have h := (tendsto_pow_atTop_nhds_zero_of_norm_lt_one hq).comp (tendsto_add_atTop_nat 1)
  simpa using (h.const_sub (1 : 𝕜)).norm

end MathlibExt.QEulerSeries
