import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.ExistsInvBound
import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.GaussGrowth
import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.NormPowFourLt

/-!
# `GaroufalidisWheelerConnection`, step 80 of 111: `pochInf_growth`

One archimedean step per module; the overview is in `GaroufalidisWheelerConnection.lean`.

Archimedean step: T2 pochInf_growth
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

/-- The infinite product grows at most like a Gaussian along a geometric sequence. -/
theorem pochInf_growth (hr0 : r ≠ 0) (hr : ‖r‖ < 1) {R : ℝ} (hR : 1 ≤ R) :
    ∃ D A : ℝ, 0 ≤ D ∧ 1 ≤ A ∧ ∀ (m : ℕ) (y : ℂ), ‖y‖ * ‖r‖ ^ (4 * m) ≤ R →
      ‖pochInf (r ^ 4) y‖ * ‖r‖ ^ (2 * m ^ 2) ≤ D * A ^ m := by
  have hρ : 0 < ‖r‖ := norm_pos_iff.2 hr0
  have hq := norm_pow_four_lt hr
  obtain ⟨K, h1, hK⟩ := exists_inv_bound hq
  have hA : 1 ≤ (‖r‖ ^ 2)⁻¹ := (one_le_inv₀ (by positivity)).2 (pow_le_one₀ hρ.le hr.le)
  obtain ⟨D, hD0, hD⟩ := gauss_growth (ρ := ‖r‖ ^ 2) (C := K) (A := (‖r‖ ^ 2)⁻¹) (R := R)
    (by positivity) (pow_lt_one₀ hρ.le hr two_ne_zero) (by linarith) hA hR
  refine ⟨D, (‖r‖ ^ 2)⁻¹ * R, hD0, by nlinarith, fun m y hy => ?_⟩
  have h := (hD (fun k => (-1) ^ k * (r ^ 4) ^ QOU.Core.QRothe.tri k * (qPoch (r ^ 4) k)⁻¹) (fun k => ?_) m y
    (by rw [← pow_mul, show 2 * (2 * m) = 4 * m by ring]; exact hy)).2
  · rw [pochInf_eq_tsum_eulerTerm hq, show 2 * m ^ 2 = 2 * (m ^ 2) by ring, pow_mul]
    refine le_of_eq_of_le ?_ h
    congr 2; refine tsum_congr fun k => ?_
    unfold eulerTerm; rw [Ring.inverse_eq_inv']; ring
  · have ht : 2 * QOU.Core.QRothe.tri k + k = k ^ 2 := by
      clear hD
      induction k with
      | zero => rfl
      | succ k ih =>
        have : QOU.Core.QRothe.tri (k + 1) = QOU.Core.QRothe.tri k + k := sum_range_succ _ _
        rw [this]; linarith [ih]
    rw [norm_mul, norm_mul, norm_pow, norm_neg, norm_one, one_pow, one_mul, norm_pow, norm_pow]
    have e : (‖r‖ ^ 4) ^ QOU.Core.QRothe.tri k = (‖r‖ ^ 2) ^ (k ^ 2) * (‖r‖ ^ 2)⁻¹ ^ k := by
      rw [← ht, pow_add, mul_assoc, ← mul_pow, mul_inv_cancel₀ (by positivity), one_pow, mul_one,
        ← pow_mul, ← pow_mul]
      congr 1; ring
    rw [e, mul_comm K]
    gcongr; exact hK k

end QOU.QCalculus.GaroufalidisWheelerConnection
