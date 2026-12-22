import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.Defs

/-!
# `GaroufalidisWheelerConnection`, step 44 of 109: `theta_product`

One archimedean step per module; the overview is in `GaroufalidisWheelerConnection.lean`.

Archimedean step: T2 theta_product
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

/-- The Jacobi triple product. -/
theorem theta_product (hq0 : q ≠ 0) (hq : ‖q‖ < 1) {t : ℂ} (ht : t ≠ 0) :
    jacobiTheta t q = pochInf q (q * t) * pochInf q t⁻¹ * pochInf q q :=
  MathlibExt.JacobiTripleProductAnalytic.jacobiTripleProduct t q ht hq0 hq

end QOU.QCalculus.GaroufalidisWheelerConnection
