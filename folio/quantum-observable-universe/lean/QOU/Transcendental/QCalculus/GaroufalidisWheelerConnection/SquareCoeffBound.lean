import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.ExistsInvBound
import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.NormPowFourLt

/-!
# `GaroufalidisWheelerConnection`, step 27 of 109: `squareCoeff_bound`

One archimedean step per module; the overview is in `GaroufalidisWheelerConnection.lean`.

Archimedean step: T2 squareCoeff_bound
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

/-- The coefficients (203) decay geometrically. -/
theorem squareCoeff_bound (hr0 : r ≠ 0) (hr : ‖r‖ < 1) :
    ∃ C : ℝ, 0 ≤ C ∧ ∀ k, ‖squareCoeff r k‖ ≤ C * ((k + 1) * ‖r‖ ^ k) := by
  obtain ⟨K, h1, hK⟩ := exists_inv_bound (norm_pow_four_lt hr)
  have h0 : 0 ≤ K := by linarith
  have hρ : 0 < ‖r‖ := norm_pos_iff.2 hr0
  refine ⟨K * K, by positivity, fun k => ?_⟩
  unfold squareCoeff convCoeff
  rw [mul_sum]
  refine (norm_sum_le _ _).trans ?_
  refine (sum_le_card_nsmul _ _ (K * K * ‖r‖ ^ k) fun x hx => ?_).trans ?_
  · have hk := mem_antidiagonal.1 hx
    have e : k ^ 2 + k = 4 * x.1 * x.2 + (((x.1 : ℤ) - x.2).natAbs ^ 2 + k) := by
      rw [← hk]; zify; rw [sq_abs]; ring
    have h4 : r ^ (4 * x.1 * x.2) ≠ 0 := pow_ne_zero _ hr0
    have : (-1 : ℂ) ^ k * r ^ (k ^ 2 + k) * ((r ^ (4 * x.1 * x.2))⁻¹ * ((qPoch (r ^ 4) x.1)⁻¹ * (qPoch (r ^ 4) x.2)⁻¹))
        = (-1) ^ k * r ^ (((x.1 : ℤ) - x.2).natAbs ^ 2 + k) * ((qPoch (r ^ 4) x.1)⁻¹ * (qPoch (r ^ 4) x.2)⁻¹) := by
      rw [e, pow_add r (4 * x.1 * x.2)]
      calc _ = (-1 : ℂ) ^ k * (r ^ (4 * x.1 * x.2) * (r ^ (4 * x.1 * x.2))⁻¹) * r ^ (((x.1 : ℤ) - x.2).natAbs ^ 2 + k) * ((qPoch (r ^ 4) x.1)⁻¹ * (qPoch (r ^ 4) x.2)⁻¹) := by ring
        _ = _ := by rw [mul_inv_cancel₀ h4, mul_one]
    rw [this, norm_mul, norm_mul, norm_mul, norm_pow, norm_neg, norm_one, one_pow, one_mul, norm_pow, mul_comm]
    have h2 : ‖r‖ ^ (((x.1 : ℤ) - x.2).natAbs ^ 2 + k) ≤ ‖r‖ ^ k :=
      pow_le_pow_of_le_one hρ.le hr.le (Nat.le_add_left _ _)
    gcongr <;> exact hK _
  · rw [Finset.Nat.card_antidiagonal, nsmul_eq_mul]; push_cast; exact le_of_eq (by ring)

end QOU.QCalculus.GaroufalidisWheelerConnection
