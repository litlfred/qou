import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.ThetaProduct

/-!
# `GaroufalidisWheelerConnection`, step 101 of 109: `theta_neg_one`

One archimedean step per module; the overview is in `GaroufalidisWheelerConnection.lean`.

Archimedean step: T2 theta_neg_one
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

/-- The theta function does not vanish at `−1`. -/
theorem theta_neg_one (hq0 : q ≠ 0) (hq : ‖q‖ < 1) : jacobiTheta (-1) q ≠ 0 := by
  have h2 : pochInf q (-q) ≠ 0 := pochInf_ne_zero hq (by rwa [norm_neg])
  rw [theta_product hq0 hq (neg_ne_zero.2 one_ne_zero), show (-1 : ℂ)⁻¹ = -1 by norm_num, pochInf_shift hq (-1),
    mul_neg_one, neg_one_mul]
  exact mul_ne_zero (mul_ne_zero h2 (mul_ne_zero (by norm_num) h2)) (pochInf_ne_zero hq hq)

end QOU.QCalculus.GaroufalidisWheelerConnection
