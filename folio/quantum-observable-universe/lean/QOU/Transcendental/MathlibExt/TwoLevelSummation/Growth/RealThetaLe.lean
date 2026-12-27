import QOU.Transcendental.MathlibExt.TwoLevelSummation.Poles
import QOU.Transcendental.MathlibExt.TwoLevelSummation.ThetaKernel
import Mathlib.Topology.Maps.Proper.CompactlyGenerated
import Mathlib.Analysis.Normed.Group.Bounded

/-!
# The growth order of the `q`-Borel transform of the square is exactly two: `realTheta_le`

A step of `Growth`.

Archimedean step: T2 realTheta_le
-/

set_option autoImplicit false

namespace MathlibExt.TwoLevel

open Finset Filter Topology
open QOU.Core.QPochhammerThetaTerm (tri two_mul_tri)

/-- `θ` of order `k` on the circles `|x| = Q^m z` grows at most like `Q^(k' m²/2)`, for each `k' >
k`. -/
theorem realTheta_le {Q k k' : ℝ} (hQ : 1 < Q) (hk : 0 < k) (hk' : k < k') {R : ℝ} (hR : 1 ≤ R) :
    ∃ S, 0 ≤ S ∧ ∀ (m : ℕ) (z : ℝ), R⁻¹ ≤ z → z ≤ R →
      realTheta (Q ^ (1 / k)) (Q ^ m * z) ≤ S * Q ^ (k' * m ^ 2 / 2 : ℝ) := by
  have hQ0 : 0 < Q := by linarith
  have hk0 : 0 < k' := hk.trans hk'
  set d := 1 / k - 1 / k' with hd
  have hd0 : 0 < d := sub_pos.2 (one_div_lt_one_div_of_lt hk hk')
  set b := Q ^ d with hb
  have hb1 : 1 < b := Real.one_lt_rpow hQ hd0
  set T := R * Q ^ (1 / (2 * k')) with hT
  have hR0 : 0 < R := by linarith
  have hT0 : 0 < T := by positivity
  have hT0' : 0 < R⁻¹ * Q ^ (1 / (2 * k')) := by positivity
  have hsum := (summable_realTheta hb1 hT0).add (summable_realTheta hb1 hT0')
  refine ⟨∑' n : ℤ, (b ^ (-(n * (n - 1) / 2)) * T ^ n + b ^ (-(n * (n - 1) / 2)) *
      (R⁻¹ * Q ^ (1 / (2 * k'))) ^ n),
    tsum_nonneg fun n => by positivity, fun m z hz1 hz2 => ?_⟩
  have hz : 0 < z := lt_of_lt_of_le (by positivity) hz1
  have hB : 1 < Q ^ (1 / k) := Real.one_lt_rpow hQ (by positivity)
  rw [realTheta, ← tsum_mul_right]
  refine (summable_realTheta hB (by positivity)).tsum_le_tsum (fun n => ?_) (hsum.mul_right _)
  have hc : (((n * (n - 1) / 2 : ℤ)) : ℝ) = n * (n - 1) / 2 := by
    have : (2 : ℤ) ∣ n * (n - 1) := (Int.even_mul_pred_self n).two_dvd
    rw [Int.cast_div this (by norm_num)]; push_cast; ring
  have e1 : ∀ c : ℝ, (Q ^ c) ^ (-(n * (n - 1) / 2)) = Q ^ (-c * (n * (n - 1) / 2)) := fun c => by
    rw [← Real.rpow_intCast, ← Real.rpow_mul hQ0.le, Int.cast_neg, hc]; congr 1; ring
  have e2 : (Q ^ m) ^ n = Q ^ ((m : ℝ) * n) := by
    rw [Real.rpow_mul hQ0.le, Real.rpow_natCast, Real.rpow_intCast]
  have e3 : (Q ^ (1 / (2 * k'))) ^ n = Q ^ (1 / (2 * k') * n) := by
    rw [Real.rpow_mul hQ0.le, Real.rpow_intCast]
  rw [mul_zpow, e1, e2, hT, mul_zpow, mul_zpow, e3, hb, e1]
  have h3 : z ^ n ≤ R ^ n + R⁻¹ ^ n := zpow_le_add hz hR0 (abs_le.2
    ⟨by rw [← Real.log_inv]; exact Real.log_le_log (by positivity) hz1, Real.log_le_log hz hz2⟩) n
  have h4 : Q ^ (-(1 / k) * (n * (n - 1) / 2 : ℝ)) * Q ^ ((m : ℝ) * n) ≤
      Q ^ (-d * (n * (n - 1) / 2 : ℝ)) * Q ^ (1 / (2 * k') * n) * Q ^ (k' * m ^ 2 / 2 : ℝ) := by
    rw [← Real.rpow_add hQ0, ← Real.rpow_add hQ0, ← Real.rpow_add hQ0]
    refine Real.rpow_le_rpow_of_exponent_le hQ.le ?_
    have : 0 ≤ (n - k' * m : ℝ) ^ 2 / (2 * k') := by positivity
    have e : -d * (n * (n - 1) / 2 : ℝ) + 1 / (2 * k') * n + k' * m ^ 2 / 2 -
        (-(1 / k) * (n * (n - 1) / 2 : ℝ) + (m : ℝ) * n) = (n - k' * m : ℝ) ^ 2 / (2 * k') := by
      rw [hd]; field_simp; ring
    linarith
  calc _ = (Q ^ (-(1 / k) * (n * (n - 1) / 2 : ℝ)) * Q ^ ((m : ℝ) * n)) * z ^ n := by ring
    _ ≤ (Q ^ (-d * (n * (n - 1) / 2 : ℝ)) * Q ^ (1 / (2 * k') * n) * Q ^ (k' * m ^ 2 / 2 : ℝ)) *
        (R ^ n + R⁻¹ ^ n) := mul_le_mul h4 h3 (by positivity) (by positivity)
    _ = _ := by ring

end MathlibExt.TwoLevel
