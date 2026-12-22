import QOU.Transcendental.MathlibExt.QEulerSeries.OneSubPowNeZero

/-!
# `QEulerSeries`, step 2 of 21: `qPoch_ne_zero`

One archimedean step per module; the overview is in `QEulerSeries.lean`.

Archimedean step: T2 qPoch_ne_zero
-/

set_option autoImplicit false

namespace MathlibExt.QEulerSeries

open Filter Topology Finset QOU.Core.QGammaTower QOU.Core.QRothe

variable {𝕜 : Type*} [NormedField 𝕜]

theorem qPoch_ne_zero {q : 𝕜} (hq : ‖q‖ < 1) (n : ℕ) : qPoch q n ≠ 0 :=
  prod_ne_zero_iff.mpr fun i _ => one_sub_pow_ne_zero hq i

end MathlibExt.QEulerSeries
