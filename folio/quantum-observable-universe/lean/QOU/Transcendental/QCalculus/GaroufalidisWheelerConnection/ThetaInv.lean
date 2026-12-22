import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.ThetaProduct

/-!
# `GaroufalidisWheelerConnection`, step 74 of 109: `theta_inv`

One archimedean step per module; the overview is in `GaroufalidisWheelerConnection.lean`.

Archimedean step: T2 theta_inv
-/

set_option autoImplicit false

namespace QOU.QCalculus.GaroufalidisWheelerConnection

open Filter Topology Finset
open QOU.QCalculus.GaroufalidisWheelerFigureEight MathlibExt.QEulerSeries
open QOU.QCalculus.GaroufalidisWheelerSlash (e e_add e_half e_int e_ne_zero e_one)
open MathlibExt.QPochhammerTheta (jacobiTheta jacobiThetaTerm jacobiTheta_div_q jacobiTheta_mul_q
  jacobiTheta_one)
open QOU.Core.QGammaTower (qPoch)
open QOU.Core.QPochhammerConvolution

variable {q : ℂ}

/-- `θ(t⁻¹; q) = -t θ(t; q)` -/
theorem theta_inv (hq0 : q ≠ 0) (hq : ‖q‖ < 1) {t : ℂ} (ht : t ≠ 0) :
    jacobiTheta t⁻¹ q = -t * jacobiTheta t q := by
  rw [theta_product hq0 hq ht, theta_product hq0 hq (inv_ne_zero ht), inv_inv, pochInf_shift hq t, pochInf_shift hq t⁻¹,
    mul_comm q t, mul_comm q t⁻¹]
  linear_combination (-pochInf q (t * q) * pochInf q (t⁻¹ * q) * pochInf q q) * mul_inv_cancel₀ ht

end QOU.QCalculus.GaroufalidisWheelerConnection
