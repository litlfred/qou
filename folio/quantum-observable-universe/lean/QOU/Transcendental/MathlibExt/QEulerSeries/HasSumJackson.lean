import QOU.Transcendental.MathlibExt.QEulerSeries.HasSumJacksonRing
import QOU.Transcendental.MathlibExt.QEulerSeries.PochInfNeZero
import QOU.Transcendental.MathlibExt.QEulerSeries.TendstoNormOneSub

/-!
# `QEulerSeries`, step 18 of 21: `hasSum_jackson`

One archimedean step per module; the overview is in `QEulerSeries.lean`.

Archimedean step: T2 hasSum_jackson
-/

set_option autoImplicit false

namespace MathlibExt.QEulerSeries

open Filter Topology Finset QOU.Core.QGammaTower QOU.Core.QRothe

variable {𝕜 : Type*} [NormedField 𝕜]
variable [CompleteSpace 𝕜]

/-- **The Jackson sum equals the product**:
`Σ_n zⁿ (q^{n+1};q)_∞ = (q;q)_∞ / (z;q)_∞` for `‖q‖, ‖z‖ < 1`. At `z = q^x` the left side is the
Jackson integral of `Γ_q(x)`, up to the factor `(1 − q)^{1−x}`. -/
theorem hasSum_jackson {q z : 𝕜} (hq : ‖q‖ < 1) (hz : ‖z‖ < 1) :
    HasSum (fun n => z ^ n * pochInf q (q ^ (n + 1))) (pochInf q q / pochInf q z) := by
  simpa [div_eq_mul_inv] using hasSum_jackson_ring hq hz

end MathlibExt.QEulerSeries
