import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.TendstoInvQPoch

/-!
# `GaroufalidisWheelerConnection`, step 59 of 111: `tailPoch_tendsto`

One archimedean step per module; the overview is in `GaroufalidisWheelerConnection.lean`.

Archimedean step: T2 tailPoch_tendsto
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

/-- The tail product tends to 1. -/
theorem tailPoch_tendsto (hq : ‖q‖ < 1) : Tendsto (tailPoch q) atTop (𝓝 1) := by
  have := (tendsto_inv_qPoch hq).const_mul (pochInf q q)
  rwa [mul_inv_cancel₀ (pochInf_ne_zero hq hq)] at this

end QOU.QCalculus.GaroufalidisWheelerConnection
