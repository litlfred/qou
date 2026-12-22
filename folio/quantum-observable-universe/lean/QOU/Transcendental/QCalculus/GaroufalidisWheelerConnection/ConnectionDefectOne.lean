import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.ThetaInv
import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.LaplaceNumOne
import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.ThetaSplit

/-!
# `GaroufalidisWheelerConnection`, step 97 of 111: `connectionDefect_one`

One archimedean step per module; the overview is in `GaroufalidisWheelerConnection.lean`.

Archimedean step: T2 connectionDefect_one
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

/-- `connectionDefect` vanishes at `λ = t⁻¹`. -/
theorem connectionDefect_one (hr0 : r ≠ 0) (hr : ‖r‖ < 1) {t : ℂ} (ht : t ≠ 0) : connectionDefect r t t⁻¹ = 0 := by
  have hq := norm_pow_four_lt hr
  have hs := inv_ne_zero ht
  have e1 := laplaceNum_one hr0 hr hs
  have e2 := theta_split hr0 hr hs
  have e3 := theta_inv (pow_ne_zero 4 hr0) hq ht
  have e4 : ellipticFactor (r ^ 4) (r ^ 2) = pochInf (r ^ 4) (r ^ 2) ^ 2 := by
    unfold ellipticFactor
    rw [show r ^ 4 * (r ^ 2)⁻¹ = r ^ 2 by
      rw [show (4:ℕ) = 2 + 2 from rfl, pow_add, mul_assoc, mul_inv_cancel₀ (pow_ne_zero 2 hr0), mul_one]]
    exact (pow_two _).symm
  unfold connectionDefect
  rw [mul_inv_cancel₀ ht, one_pow, mul_one, e4, jacobiTheta_one]
  linear_combination (jacobiTheta t (r ^ 4) * t) * e1 + inverseSquareSeries r t⁻¹ * pochInf (r ^ 4) (r ^ 2) ^ 2 * e2 +
    (pochInf (r ^ 2) (r ^ 2) * pochInf (r ^ 4) (r ^ 2) ^ 2 * jacobiTheta (t⁻¹ * (r ^ 2)⁻¹) (r ^ 4) * inverseSquareSeries r t⁻¹) * e3 -
    jacobiTheta t (r ^ 4) * laplaceNum r 1 t⁻¹ * mul_inv_cancel₀ ht

end QOU.QCalculus.GaroufalidisWheelerConnection
