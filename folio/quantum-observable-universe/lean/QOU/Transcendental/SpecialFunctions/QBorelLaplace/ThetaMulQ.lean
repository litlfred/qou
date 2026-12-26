import QOU.Transcendental.SpecialFunctions.QBorelLaplace.HasSumTheta

/-!
# The theta function at `xq`

The shift of the series.

Archimedean step: T3 theta_mul_q
-/

set_option autoImplicit false

namespace QOU.SpecialFunctions.QBorelLaplace

open Filter Topology Finset QOU.Core.QGammaTower QOU.Core.QRothe MathlibExt.QEulerSeries

variable {A : Type*} [NormedCommRing A] [NormOneClass A] [CompleteSpace A]

/-- `θ(xq) = θ(x)/x`. -/
theorem theta_mul_q {q : Aˣ} (hq : ‖(q : A)‖ < 1) (x : Aˣ) :
    theta q (x * q) = ((x⁻¹ : Aˣ) : A) * theta q x := by
  rw [← (hasSum_theta hq x).tsum_eq, ← (hasSum_theta hq (x * q)).tsum_eq, tsum_thetaTerm_mul_q hq]

end QOU.SpecialFunctions.QBorelLaplace
