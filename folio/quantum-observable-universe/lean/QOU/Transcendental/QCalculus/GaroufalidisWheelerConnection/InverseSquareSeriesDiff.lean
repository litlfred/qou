import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.ExistsInvBound
import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.GaussDifferentiable
import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.NormPowFourLt

/-!
# `GaroufalidisWheelerConnection`, step 100 of 111: `inverseSquareSeries_diff`

One archimedean step per module; the overview is in `GaroufalidisWheelerConnection.lean`.

Archimedean step: T3 inverseSquareSeries_diff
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

/-- `inverseSquareSeries` is entire. -/
theorem inverseSquareSeries_diff (hr0 : r ≠ 0) (hr : ‖r‖ < 1) : Differentiable ℂ (inverseSquareSeries r) := by
  obtain ⟨K, h1, hK⟩ := exists_inv_bound (norm_pow_four_lt hr)
  have h : Differentiable ℂ fun s => ∑' k : ℕ, ((-1) ^ k * r ^ (2 * (k : ℤ) ^ 2 + 2 * k) * ((qPoch (r ^ 4) k)⁻¹) ^ 2) * s ^ k := by
    refine gauss_differentiable (C := K ^ 2) (norm_pos_iff.2 hr0) hr (by positivity) (le_refl 1) fun k => ?_
    rw [show 2 * (k : ℤ) ^ 2 + 2 * k = (2 * k ^ 2 + 2 * k : ℕ) by push_cast; ring, zpow_natCast,
      norm_mul, norm_mul, norm_pow, norm_neg, norm_one, one_pow, one_mul, norm_pow, norm_pow, mul_comm, mul_one]
    exact mul_le_mul (pow_le_pow_left₀ (norm_nonneg _) (hK k) 2)
      (pow_le_pow_of_le_one (norm_nonneg _) hr.le (by nlinarith)) (by positivity) (by positivity)
  have e : inverseSquareSeries r = fun s => (∑' k : ℕ, ((-1) ^ k * r ^ (2 * (k : ℤ) ^ 2 + 2 * k) * ((qPoch (r ^ 4) k)⁻¹) ^ 2) * s ^ k) * s := by
    funext s
    unfold inverseSquareSeries
    rw [← tsum_mul_right]
    exact tsum_congr fun k => by rw [pow_succ s k]; ring
  rw [e]; exact h.mul differentiable_id

end QOU.QCalculus.GaroufalidisWheelerConnection
