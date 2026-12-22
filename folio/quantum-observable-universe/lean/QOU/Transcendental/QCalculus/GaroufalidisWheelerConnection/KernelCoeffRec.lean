import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.CCoefRec
import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.NormPowFourLt

/-!
# `GaroufalidisWheelerConnection`, step 21 of 109: `kernelCoeff_rec`

One archimedean step per module; the overview is in `GaroufalidisWheelerConnection.lean`.

Archimedean step: T2 kernelCoeff_rec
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

/-- The recursion of the coefficients of `kernelSeries`. -/
theorem kernelCoeff_rec (hr : ‖r‖ < 1) (k : ℕ) :
    (1 - r ^ (4 * (k + 2))) * kernelCoeff r (k + 2) =
      -(r ^ 6 * r ^ (4 * k)) * kernelCoeff r k - 2 * r ^ 2 * r ^ (2 * (k + 1)) * kernelCoeff r (k + 1) := by
  have h := (cCoef_rec (norm_pow_four_lt hr) k).1
  rw [← pow_mul] at h
  unfold kernelCoeff
  linear_combination (-(-1) ^ k * r ^ ((k + 2) ^ 2 + (k + 2)) : ℂ) * (-h)

end QOU.QCalculus.GaroufalidisWheelerConnection
