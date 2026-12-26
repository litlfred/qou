import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.SummableNpow
import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.BilateralTermSummable

/-!
# `GaroufalidisWheelerConnection`, step 71 of 111: `bilateralSum_asymp`

One archimedean step per module; the overview is in `GaroufalidisWheelerConnection.lean`.

Archimedean step: T2 bilateralSum_asymp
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

/-- The growth of `bilateralSum` as `m → ∞`, which fixes the solution of the recursion. -/
theorem bilateralSum_asymp (hr0 : r ≠ 0) (hr : ‖r‖ < 1) :
    Tendsto (fun m : ℕ => bilateralSum r m - (m + 1 - 2 * lambertSum (r ^ 4))) atTop (𝓝 0) := by
  obtain ⟨C, h0, hC⟩ := bilateralTerm_bound hr
  have hS := summable_quad_lin hr0 hr 4 4 0 (by norm_num)
  have hS1 := (summable_nat_add_iff 1).2 hS
  have hq := norm_pow_four_lt hr
  have t := ((summable_npow hq).mul_right (C * ∑' k : ℕ, (((k + 1 : ℕ) : ℝ) + 1) *
    ‖r ^ (4 * ((k + 1 : ℕ) : ℤ) ^ 2 + 4 * (k + 1 : ℕ) + 0)‖)).tendsto_atTop_zero
  refine squeeze_zero_norm (fun m => ?_) t
  have e : bilateralSum r m - (m + 1 - 2 * lambertSum (r ^ 4)) = ∑' k, bilateralTerm r m (k + 1) := by
    rw [bilateralSum, (bilateralTerm_summable hr0 hr m).of_norm.tsum_eq_zero_add]
    have : bilateralTerm r m 0 = m + 1 - 2 * lambertSum (r ^ 4) := by simp [bilateralTerm, logWeight, harm, qPoch]
    rw [this]; ring
  have hb : ∀ k : ℕ, ‖bilateralTerm r m (k + 1)‖ ≤ (C * (m + 1) * ‖r ^ 4‖ ^ m) * ((((k + 1 : ℕ) : ℝ) + 1) *
      ‖r ^ (4 * ((k + 1 : ℕ) : ℤ) ^ 2 + 4 * (k + 1 : ℕ) + 0)‖) := by
    intro k
    refine (hC m (k + 1)).trans ?_
    have e1 : ‖r ^ (4 * ((k + 1 : ℕ) : ℤ) ^ 2 + (4 + 4 * (m : ℤ)) * (k + 1 : ℕ) + 0)‖ =
        ‖r ^ (4 * ((k + 1 : ℕ) : ℤ) ^ 2 + 4 * (k + 1 : ℕ) + 0)‖ * ‖r ^ 4‖ ^ (m * (k + 1)) := by
      rw [← norm_pow, ← norm_mul, ← zpow_natCast (r ^ 4), pow_four_zpow, ← zpow_add₀ hr0]
      congr 2; push_cast; ring
    have e2 : ‖r ^ 4‖ ^ (m * (k + 1)) ≤ ‖r ^ 4‖ ^ m :=
      pow_le_pow_of_le_one (norm_nonneg _) hq.le (by nlinarith)
    have e3 : ((|(m : ℤ)| : ℤ) : ℝ) = m := by simp
    rw [e1, e3]
    calc _ ≤ C * ((m : ℝ) + 1) * ((((k + 1 : ℕ) : ℝ) + 1) * (‖r ^ (4 * ((k + 1 : ℕ) : ℤ) ^ 2 + 4 * (k + 1 : ℕ) + 0)‖ * ‖r ^ 4‖ ^ m)) := by gcongr
      _ = _ := by ring
  rw [e]
  refine (tsum_of_norm_bounded ((hS1.mul_left _).hasSum) hb).trans (le_of_eq ?_)
  rw [tsum_mul_left]; ring

end QOU.QCalculus.GaroufalidisWheelerConnection
