import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.TsumTwo
import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.ConvCoeffRec
import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.ConvCoeffOne
import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.SquareSeriesSummable

/-!
# `GaroufalidisWheelerConnection`, step 31 of 109: `squareSeries_eq`

One archimedean step per module; the overview is in `GaroufalidisWheelerConnection.lean`.

Archimedean step: T2 squareSeries_eq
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

/-- The functional equation (204), with the corrected coefficient `2q^{1/2}ξ`. -/
theorem squareSeries_eq (hr0 : r ≠ 0) (hr : ‖r‖ < 1) {ξ : ℂ} (hξ : ‖ξ‖ < 1) :
    (1 - r ^ 2 * ξ ^ 2) * squareSeries r ξ = squareSeries r (r ^ 4 * ξ) - 2 * r ^ 2 * ξ * squareSeries r (r ^ 2 * ξ) := by
  have hrn : ∀ n : ℕ, ‖r ^ n * ξ‖ < 1 := fun n => by
    rw [norm_mul, norm_pow]
    exact (mul_le_of_le_one_left (norm_nonneg _) (pow_le_one₀ (norm_nonneg _) hr.le)).trans_lt hξ
  have h0 := squareSeries_summable hr0 hr hξ
  have h4 := squareSeries_summable hr0 hr (hrn 4)
  have h2 := squareSeries_summable hr0 hr (hrn 2)
  have e0 : squareSeries r ξ = squareCoeff r 0 + squareCoeff r 1 * ξ + ∑' k, squareCoeff r (k + 2) * ξ ^ (k + 2) := by
    unfold squareSeries; rw [tsum_two h0]; simp
  have e1 : squareSeries r (r ^ 4 * ξ) = squareCoeff r 0 + squareCoeff r 1 * (r ^ 4 * ξ) +
      ∑' k, squareCoeff r (k + 2) * (r ^ 4 * ξ) ^ (k + 2) := by
    unfold squareSeries; rw [tsum_two h4]; simp
  have e2 : squareSeries r (r ^ 2 * ξ) = squareCoeff r 0 + ∑' k, squareCoeff r (k + 1) * (r ^ 2 * ξ) ^ (k + 1) := by
    unfold squareSeries; rw [h2.tsum_eq_zero_add]; simp
  have rec1 : (1 - r ^ 4) * squareCoeff r 1 = -2 * r ^ 2 * squareCoeff r 0 := by
    unfold squareCoeff; linear_combination (-r ^ 2) * convCoeff_one hr
  have rec2 : ∀ k, (1 - r ^ (4 * (k + 2))) * squareCoeff r (k + 2) =
      r ^ 2 * squareCoeff r k - 2 * r ^ 2 * r ^ (2 * (k + 1)) * squareCoeff r (k + 1) := by
    intro k
    have hne : r ^ (4 * (k + 1)) ≠ 0 := pow_ne_zero _ hr0
    have key : r ^ ((k + 2) ^ 2 + (k + 2)) * (r ^ (4 * (k + 1)))⁻¹ = r ^ 2 * r ^ (k ^ 2 + k) := by
      rw [show (k + 2) ^ 2 + (k + 2) = 2 + (k ^ 2 + k) + 4 * (k + 1) by ring, pow_add,
        mul_assoc, mul_inv_cancel₀ hne, mul_one, pow_add]
    unfold squareCoeff
    linear_combination ((-1) ^ k * r ^ ((k + 2) ^ 2 + (k + 2))) * convCoeff_rec hr0 hr k +
      (-1) ^ k * convCoeff r k * key
  have e3 : (∑' k, squareCoeff r (k + 2) * ξ ^ (k + 2)) - ∑' k, squareCoeff r (k + 2) * (r ^ 4 * ξ) ^ (k + 2) =
      r ^ 2 * ξ ^ 2 * squareSeries r ξ -
        2 * r ^ 2 * ξ * ∑' k, squareCoeff r (k + 1) * (r ^ 2 * ξ) ^ (k + 1) := by
    unfold squareSeries
    have g0 := (summable_nat_add_iff 2).2 h0
    have g4 := (summable_nat_add_iff 2).2 h4
    have g2 := (summable_nat_add_iff 1).2 h2
    rw [← g0.tsum_sub g4, ← tsum_mul_left, ← tsum_mul_left,
      ← (h0.mul_left _).tsum_sub (g2.mul_left _)]
    refine tsum_congr fun k => ?_
    have := rec2 k
    simp only [mul_pow, ← pow_mul]
    linear_combination ξ ^ (k + 2) * this
  linear_combination e0 - e1 + e3 + ξ * rec1 + 2 * r ^ 2 * ξ * e2

end QOU.QCalculus.GaroufalidisWheelerConnection
