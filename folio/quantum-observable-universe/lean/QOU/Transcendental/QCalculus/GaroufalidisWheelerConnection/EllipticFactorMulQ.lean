import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.Defs

/-!
# `GaroufalidisWheelerConnection`, step 45 of 109: `ellipticFactor_mul_q`

One archimedean step per module; the overview is in `GaroufalidisWheelerConnection.lean`.

Archimedean step: T2 ellipticFactor_mul_q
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

/-- Quasi-periodicity of `ellipticFactor` under `y ↦ qy`. -/
theorem ellipticFactor_mul_q (hq0 : q ≠ 0) (hq : ‖q‖ < 1) {y : ℂ} (hy : y ≠ 0) :
    ellipticFactor q y = -y * ellipticFactor q (y * q) := by
  unfold ellipticFactor
  have h1 := pochInf_shift hq y
  have h2 := pochInf_shift hq y⁻¹
  rw [h1, mul_inv, show q * (y⁻¹ * q⁻¹) = y⁻¹ by
    rw [mul_comm y⁻¹, mul_inv_cancel_left₀ hq0], h2, mul_comm y⁻¹ q]
  linear_combination (pochInf q (y * q) * pochInf q (q * y⁻¹)) * (-(mul_inv_cancel₀ hy))

end QOU.QCalculus.GaroufalidisWheelerConnection
