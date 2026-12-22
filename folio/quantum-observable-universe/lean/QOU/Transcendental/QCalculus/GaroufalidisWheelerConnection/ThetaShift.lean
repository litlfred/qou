import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.Defs

/-!
# `GaroufalidisWheelerConnection`, step 94 of 109: `theta_shift`

One archimedean step per module; the overview is in `GaroufalidisWheelerConnection.lean`.

Archimedean step: T2 theta_shift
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

/-- Quasi-periodicity of the theta function under `y ↦ qy`. -/
theorem theta_shift (hq0 : q ≠ 0) (hq : ‖q‖ < 1) {y : ℂ} (hy : y ≠ 0) :
    jacobiTheta y q = -(q * y) * jacobiTheta (q * y) q := by
  have h := jacobiTheta_div_q (mul_ne_zero hq0 hy) hq0 hq
  rwa [inv_mul_cancel_left₀ hq0] at h

end QOU.QCalculus.GaroufalidisWheelerConnection
