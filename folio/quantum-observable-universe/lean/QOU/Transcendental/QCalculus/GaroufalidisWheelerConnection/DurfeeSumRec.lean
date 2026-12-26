import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.InvQPochStep
import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.DurfeeTermBound

/-!
# `GaroufalidisWheelerConnection`, step 55 of 111: `durfeeSum_rec`

One archimedean step per module; the overview is in `GaroufalidisWheelerConnection.lean`.

Archimedean step: T2 durfeeSum_rec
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

/-- The three-term recursion of `durfeeSum` in `n`. -/
theorem durfeeSum_rec (hr0 : r ≠ 0) (hr : ‖r‖ < 1) (n : ℤ) :
    (1 - r ^ (4 * n + 2)) * durfeeSum r n = durfeeSum r (n + 2) - 2 * r ^ (2 * n + 2) * durfeeSum r (n + 1) := by
  have hs := fun n => (durfeeTerm_bound hr0 hr n).of_norm
  have key : ∀ k : ℕ, (1 - (r ^ 4) ^ k) ^ 2 * durfeeTerm r (n + 2) k =
      durfeeTerm r (n + 2) k - 2 * r ^ (2 * n + 2) * durfeeTerm r (n + 1) k + r ^ (4 * n + 2) * durfeeTerm r n k := by
    intro k
    have h1 : r ^ (2 * n + 2) * r ^ ((2 * (k : ℤ) - (n + 1)) ^ 2 + (2 * k - (n + 1))) =
        (r ^ 4) ^ k * r ^ ((2 * (k : ℤ) - (n + 2)) ^ 2 + (2 * k - (n + 2))) := by
      rw [← zpow_natCast (r ^ 4), pow_four_zpow, ← zpow_add₀ hr0, ← zpow_add₀ hr0]; congr 1; ring
    have h2 : r ^ (4 * n + 2) * r ^ ((2 * (k : ℤ) - n) ^ 2 + (2 * k - n)) =
        (r ^ 4) ^ k * ((r ^ 4) ^ k * r ^ ((2 * (k : ℤ) - (n + 2)) ^ 2 + (2 * k - (n + 2)))) := by
      rw [← zpow_natCast (r ^ 4), pow_four_zpow, ← zpow_add₀ hr0, ← zpow_add₀ hr0, ← zpow_add₀ hr0]
      congr 1; ring
    unfold durfeeTerm
    linear_combination (2 * ((qPoch (r ^ 4) k)⁻¹) ^ 2) * h1 - ((qPoch (r ^ 4) k)⁻¹) ^ 2 * h2
  have hT : HasSum (fun k => (1 - (r ^ 4) ^ k) ^ 2 * durfeeTerm r (n + 2) k)
      (durfeeSum r (n + 2) - 2 * r ^ (2 * n + 2) * durfeeSum r (n + 1) + r ^ (4 * n + 2) * durfeeSum r n) := by
    simp only [key]
    exact ((hs _).hasSum.sub ((hs _).hasSum.mul_left _)).add ((hs _).hasSum.mul_left _)
  have hT2 : ∑' k, (1 - (r ^ 4) ^ k) ^ 2 * durfeeTerm r (n + 2) k = durfeeSum r n := by
    rw [hT.summable.tsum_eq_zero_add]
    simp only [pow_zero, sub_self, ne_eq, OfNat.ofNat_ne_zero, not_false_eq_true, zero_pow, zero_mul, zero_add]
    refine tsum_congr fun k => ?_
    unfold durfeeTerm
    rw [← inv_qPoch_step (norm_pow_four_lt hr) k]
    push_cast
    rw [show (2 * ((k : ℤ) + 1) - (n + 2)) ^ 2 + (2 * (k + 1) - (n + 2)) =
      (2 * (k : ℤ) - n) ^ 2 + (2 * k - n) by ring]
    ring
  rw [hT.tsum_eq] at hT2
  linear_combination -hT2

end QOU.QCalculus.GaroufalidisWheelerConnection
