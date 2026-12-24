import QOU.Transcendental.MathlibExt.QEulerSeries.HasSumJackson

/-!
# `QEulerSeries`, step 19 of 21: `inv_pochInf`

One archimedean step per module; the overview is in `QEulerSeries.lean`.

Archimedean step: T2 inv_pochInf
-/

set_option autoImplicit false

namespace MathlibExt.QEulerSeries

open Filter Topology Finset QOU.Core.QGammaTower QOU.Core.QRothe

variable {𝕜 : Type*} [NormedField 𝕜]
variable [CompleteSpace 𝕜]

/-- `1/(z;q)_∞ = Σ zⁿ/(q;q)_n`. -/
theorem inv_pochInf {q z : 𝕜} (hq : ‖q‖ < 1) (hz : ‖z‖ < 1) :
    (pochInf q z)⁻¹ = ∑' n, recTerm q z n :=
  inv_eq_of_mul_eq_one_right (pochInf_mul_tsum_recTerm hq hz)

end MathlibExt.QEulerSeries
