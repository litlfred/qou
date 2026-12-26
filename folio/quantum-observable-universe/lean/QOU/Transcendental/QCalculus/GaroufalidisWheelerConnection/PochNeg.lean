import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.NormPowFourLt
import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.NormSqLt

/-!
# `GaroufalidisWheelerConnection`, step 51 of 111: `poch_neg`

One archimedean step per module; the overview is in `GaroufalidisWheelerConnection.lean`.

Archimedean step: T2 poch_neg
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

variable {r : ℂ}

/-- `(p;p)_∞ (-p;p)_∞ = (p²;p²)_∞` -/
theorem poch_neg (hr : ‖r‖ < 1) :
    pochInf (r ^ 2) (r ^ 2) * pochInf (r ^ 2) (-r ^ 2) = pochInf (r ^ 4) (r ^ 4) := by
  have hp := norm_sq_lt hr; have hq := norm_pow_four_lt hr
  have m1 := MathlibExt.QPochhammerTheta.qPochInf_multipliable (r ^ 2) hp
  have m2 := MathlibExt.QPochhammerTheta.qPochInf_multipliable (-r ^ 2) hp
  unfold pochInf
  rw [← m1.tprod_mul m2]
  exact tprod_congr fun n => by ring

end QOU.QCalculus.GaroufalidisWheelerConnection
