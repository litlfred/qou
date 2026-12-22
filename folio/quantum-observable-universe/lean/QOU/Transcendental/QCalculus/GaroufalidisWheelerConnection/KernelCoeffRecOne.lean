import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.CCoefRec
import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.NormPowFourLt

/-!
# `GaroufalidisWheelerConnection`, step 22 of 111: `kernelCoeff_rec_one`

One archimedean step per module; the overview is in `GaroufalidisWheelerConnection.lean`.

Archimedean step: T2 kernelCoeff_rec_one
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

/-- The first step of the recursion of the coefficients of `kernelSeries`. -/
theorem kernelCoeff_rec_one (hr : ‖r‖ < 1) : (1 - r ^ 4) * kernelCoeff r 1 = -2 * r ^ 2 * kernelCoeff r 0 := by
  have h := (cCoef_rec (norm_pow_four_lt hr) 0).2
  unfold kernelCoeff
  linear_combination (- r ^ 2 : ℂ) * h

end QOU.QCalculus.GaroufalidisWheelerConnection
