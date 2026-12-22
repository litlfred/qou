import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.Defs

/-!
# `GaroufalidisWheelerConnection`, step 15 of 109: `norm_pow_four_lt`

One archimedean step per module; the overview is in `GaroufalidisWheelerConnection.lean`.

Archimedean step: T2 norm_pow_four_lt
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

/-- `‖r⁴‖ < 1` when `‖r‖ < 1`. -/
theorem norm_pow_four_lt (hr : ‖r‖ < 1) : ‖r ^ 4‖ < 1 := by
  rw [norm_pow]; exact pow_lt_one₀ (norm_nonneg _) hr (by norm_num)

end QOU.QCalculus.GaroufalidisWheelerConnection
