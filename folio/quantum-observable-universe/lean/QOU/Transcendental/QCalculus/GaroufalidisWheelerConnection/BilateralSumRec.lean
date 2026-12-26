import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.InvQPochStep
import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.BilateralTermSummable

/-!
# `GaroufalidisWheelerConnection`, step 70 of 111: `bilateralSum_rec`

One archimedean step per module; the overview is in `GaroufalidisWheelerConnection.lean`.

Archimedean step: T2 bilateralSum_rec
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

/-- The three-term recursion of `bilateralSum` in `m`. -/
theorem bilateralSum_rec (hr0 : r ≠ 0) (hr : ‖r‖ < 1) (m : ℤ) :
    (1 - r ^ (4 * m)) * bilateralSum r m = 2 * bilateralSum r (m - 1) - bilateralSum r (m - 2) := by
  have harm_succ : ∀ (q : ℂ) (k : ℕ),
      harm q (k + 1) = harm q k + (1 + q ^ (k + 1)) / (1 - q ^ (k + 1)) :=
    fun q k => sum_Icc_succ_top (by omega) _
  have hs := fun m => (bilateralTerm_summable hr0 hr m).of_norm
  set T : ℕ → ℂ := fun k => ((qPoch (r ^ 4) k)⁻¹) ^ 2 * r ^ (4 * (k : ℤ) ^ 2 - 4 * k + 4 * m * k) *
    (logWeight r m k * (1 - (r ^ 4) ^ k) ^ 2 - 2 * (1 - (r ^ 4) ^ k)) with hT
  have key : ∀ k, T k = bilateralTerm r m k - 2 * bilateralTerm r (m - 1) k + bilateralTerm r (m - 2) k := by
    intro k
    have h1 : r ^ (4 * (k : ℤ) ^ 2 + 4 * k + 4 * (m - 1) * k) =
        r ^ (4 * (k : ℤ) ^ 2 - 4 * k + 4 * m * k) * (r ^ 4) ^ k := by
      rw [← zpow_natCast (r ^ 4), pow_four_zpow, ← zpow_add₀ hr0]; congr 1; ring
    have h2 : r ^ (4 * (k : ℤ) ^ 2 + 4 * k + 4 * m * k) =
        r ^ (4 * (k : ℤ) ^ 2 - 4 * k + 4 * m * k) * ((r ^ 4) ^ k * (r ^ 4) ^ k) := by
      rw [← zpow_natCast (r ^ 4), pow_four_zpow, ← zpow_add₀ hr0, ← zpow_add₀ hr0]; congr 1; ring
    have h3 : r ^ (4 * (k : ℤ) ^ 2 + 4 * k + 4 * (m - 2) * k) =
        r ^ (4 * (k : ℤ) ^ 2 - 4 * k + 4 * m * k) := by congr 1; ring
    have w1 : logWeight r (m - 1) k = logWeight r m k - 1 := by unfold logWeight; push_cast; ring
    have w2 : logWeight r (m - 2) k = logWeight r m k - 2 := by unfold logWeight; push_cast; ring
    simp only [hT, bilateralTerm]
    rw [h1, h2, h3, w1, w2]; ring
  have h1 : HasSum T (bilateralSum r m - 2 * bilateralSum r (m - 1) + bilateralSum r (m - 2)) := by
    simp only [funext key]
    exact ((hs _).hasSum.sub ((hs _).hasSum.mul_left _)).add (hs _).hasSum
  have h2 : ∑' k, T k = r ^ (4 * m) * bilateralSum r m := by
    rw [h1.summable.tsum_eq_zero_add, bilateralSum, ← tsum_mul_left]
    simp only [hT, pow_zero, sub_self, ne_eq, OfNat.ofNat_ne_zero, not_false_eq_true, zero_pow, mul_zero, zero_add]
    refine tsum_congr fun k => ?_
    have hx := one_sub_pow_ne_zero (norm_pow_four_lt hr) k
    have w1 : logWeight r m (k + 1) * (1 - (r ^ 4) ^ (k + 1)) = logWeight r m k * (1 - (r ^ 4) ^ (k + 1)) + 2 := by
      unfold logWeight; rw [harm_succ]
      have : (1 + (r ^ 4) ^ (k + 1)) / (1 - (r ^ 4) ^ (k + 1)) * (1 - (r ^ 4) ^ (k + 1)) =
        1 + (r ^ 4) ^ (k + 1) := div_mul_cancel₀ _ hx
      push_cast; linear_combination this
    have e : r ^ (4 * ((k + 1 : ℕ) : ℤ) ^ 2 - 4 * (k + 1 : ℕ) + 4 * m * (k + 1 : ℕ)) =
        r ^ (4 * m) * r ^ (4 * (k : ℤ) ^ 2 + 4 * k + 4 * m * k) := by
      rw [← zpow_add₀ hr0]; congr 1; push_cast; ring
    unfold bilateralTerm
    rw [e, ← inv_qPoch_step (norm_pow_four_lt hr) k]
    linear_combination (((qPoch (r ^ 4) (k + 1))⁻¹) ^ 2 * (r ^ (4 * m) * r ^ (4 * (k : ℤ) ^ 2 + 4 * k + 4 * m * k)) * (1 - (r ^ 4) ^ (k + 1))) * w1
  rw [h1.tsum_eq] at h2
  linear_combination h2

end QOU.QCalculus.GaroufalidisWheelerConnection
