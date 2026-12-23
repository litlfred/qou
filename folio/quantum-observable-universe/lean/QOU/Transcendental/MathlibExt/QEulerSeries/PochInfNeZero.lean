import QOU.Transcendental.MathlibExt.QEulerSeries.PochInfEqTsumEulerTerm

/-!
# `QEulerSeries`, step 15 of 21: `pochInf_ne_zero`

One archimedean step per module; the overview is in `QEulerSeries.lean`.

Archimedean step: T2 pochInf_ne_zero
-/

set_option autoImplicit false

namespace MathlibExt.QEulerSeries

open Filter Topology Finset QOU.Core.QGammaTower QOU.Core.QRothe

variable {𝕜 : Type*} [NormedField 𝕜]
variable [CompleteSpace 𝕜]

theorem pochInf_ne_zero {q z : 𝕜} (hq : ‖q‖ < 1) (hz : ‖z‖ < 1) : pochInf q z ≠ 0 :=
  left_ne_zero_of_mul_eq_one (pochInf_mul_tsum_recTerm hq hz)

end MathlibExt.QEulerSeries
