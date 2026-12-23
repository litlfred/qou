import QOU.Transcendental.MathlibExt.QEulerSeries.PochInfSelfSplit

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
  have h := (summable_recTerm hq hz).of_norm.hasSum.mul_left (pochInf q q)
  have h1 : pochInf q q * ∑' n, recTerm q z n = pochInf q q / pochInf q z := by
    rw [eq_div_iff (pochInf_ne_zero hq hz), mul_assoc, mul_comm (∑' n, _),
      pochInf_mul_tsum_recTerm hq hz, mul_one]
  rw [h1] at h
  refine h.congr_fun fun n => ?_
  have := qPoch_ne_zero hq n
  rw [pochInf_self_split hq n, recTerm]; field_simp

end MathlibExt.QEulerSeries
