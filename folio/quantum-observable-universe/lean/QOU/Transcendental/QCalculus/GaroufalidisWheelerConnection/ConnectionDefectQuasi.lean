import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.NormPowFourLt
import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.EllipticFactorMulQ
import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.NormSqLt
import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.LaplaceNumQuasi
import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.ThetaShift

/-!
# `GaroufalidisWheelerConnection`, step 96 of 111: `connectionDefect_quasi`

One archimedean step per module; the overview is in `GaroufalidisWheelerConnection.lean`.

Archimedean step: T2 connectionDefect_quasi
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

/-- Quasi-periodicity of `connectionDefect` in `λ`. -/
theorem connectionDefect_quasi (hr0 : r ≠ 0) (hr : ‖r‖ < 1) {t l : ℂ} (ht : t ≠ 0) (hl : l ≠ 0) :
    r ^ 4 * l * (t * l) ^ 2 * connectionDefect r t (r ^ 2 * l) = connectionDefect r t l := by
  have hq := norm_pow_four_lt hr; have hp := norm_sq_lt hr
  have hx : t * l ≠ 0 := mul_ne_zero ht hl
  have h2i := inv_ne_zero (pow_ne_zero 2 hr0)
  have e1 := laplaceNum_quasi hr0 hx hl
  have e2 := theta_shift (pow_ne_zero 2 hr0) hp hl
  have e3 := theta_shift (pow_ne_zero 2 hr0) hp hx
  have e4 := theta_shift (pow_ne_zero 4 hr0) hq (mul_ne_zero (mul_ne_zero ht (pow_ne_zero 2 hl)) h2i)
  have e5 := ellipticFactor_mul_q (pow_ne_zero 4 hr0) hq (mul_ne_zero (pow_ne_zero 2 hr0) (pow_ne_zero 2 hx))
  have c : r ^ 2 * (r ^ 2)⁻¹ = 1 := mul_inv_cancel₀ (pow_ne_zero 2 hr0)
  unfold connectionDefect
  rw [e2, e3, e4, e5, ← e1, show t * (r ^ 2 * l) = r ^ 2 * (t * l) by ring,
    show t * (r ^ 2 * l) ^ 2 * (r ^ 2)⁻¹ = r ^ 4 * (t * l ^ 2 * (r ^ 2)⁻¹) by ring,
    show r ^ 2 * (r ^ 2 * (t * l)) ^ 2 = r ^ 2 * (t * l) ^ 2 * r ^ 4 by ring]
  linear_combination (logSeries r t * jacobiTheta (r ^ 2 * (t * l)) (r ^ 2) * jacobiTheta (r ^ 4 * (t * l ^ 2 * (r ^ 2)⁻¹)) (r ^ 4) *
    (r ^ 4 * t ^ 2 * l ^ 3)) * c

end QOU.QCalculus.GaroufalidisWheelerConnection
