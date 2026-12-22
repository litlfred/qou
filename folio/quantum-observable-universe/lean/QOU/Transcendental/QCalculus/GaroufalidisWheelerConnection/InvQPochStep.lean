import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.Defs

/-!
# `GaroufalidisWheelerConnection`, step 7 of 109: `inv_qPoch_step`

One archimedean step per module; the overview is in `GaroufalidisWheelerConnection.lean`.

Archimedean step: T2 inv_qPoch_step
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

/-- `(1 − q^{k+1}) / (q;q)_{k+1} = 1 / (q;q)_k`. -/
theorem inv_qPoch_step (hq : ‖q‖ < 1) (k : ℕ) :
    (1 - q ^ (k + 1)) * (qPoch q (k + 1))⁻¹ = (qPoch q k)⁻¹ := by
  have h := qPoch_ne_zero hq k; have h1 := qPoch_ne_zero hq (k + 1)
  rw [qPoch_succ] at h1 ⊢
  rw [mul_inv, mul_comm, mul_assoc, inv_mul_cancel₀ (right_ne_zero_of_mul h1), mul_one]

end QOU.QCalculus.GaroufalidisWheelerConnection
