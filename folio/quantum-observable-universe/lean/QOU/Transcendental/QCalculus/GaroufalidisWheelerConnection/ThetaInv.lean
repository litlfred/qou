import QOU.Transcendental.MathlibExt.QPochhammerTheta.Reflection
import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.ThetaProduct

/-!
# `GaroufalidisWheelerConnection`, step 74 of 111: `theta_inv`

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

/-- `θ(t⁻¹; q) = -t θ(t; q)`; the series identity needs neither hypothesis on `q`. -/
theorem theta_inv (_hq0 : q ≠ 0) (_hq : ‖q‖ < 1) {t : ℂ} (ht : t ≠ 0) :
    jacobiTheta t⁻¹ q = -t * jacobiTheta t q :=
  MathlibExt.QPochhammerTheta.jacobiTheta_inv ht q

end QOU.QCalculus.GaroufalidisWheelerConnection
