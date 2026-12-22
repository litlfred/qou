import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.InvQPochStep
import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.NormPowFourLt

/-!
# `GaroufalidisWheelerConnection`, step 26 of 109: `convCoeff_one`

One archimedean step per module; the overview is in `GaroufalidisWheelerConnection.lean`.

Archimedean step: T2 convCoeff_one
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

/-- The first step of the recursion of `convCoeff`. -/
theorem convCoeff_one (hr : ‖r‖ < 1) : (1 - r ^ 4) * convCoeff r 1 = 2 * convCoeff r 0 := by
  have h := inv_qPoch_step (norm_pow_four_lt hr) 0
  have h0 : (qPoch (r ^ 4) 0)⁻¹ = 1 := by simp [qPoch]
  rw [h0] at h
  simp only [zero_add, pow_one] at h
  have e1 : convCoeff r 1 = 2 * (qPoch (r ^ 4) 1)⁻¹ := by
    rw [convCoeff, Finset.Nat.sum_antidiagonal_succ, Finset.Nat.antidiagonal_zero, sum_singleton]
    simp only [h0]; simp; ring
  have e0 : convCoeff r 0 = 1 := by simp [convCoeff, h0]
  rw [e0, e1]; linear_combination 2 * h

end QOU.QCalculus.GaroufalidisWheelerConnection
