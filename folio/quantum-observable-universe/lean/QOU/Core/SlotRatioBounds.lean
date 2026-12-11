import Mathlib.Data.Real.Basic
import Mathlib.Tactic
import Mathlib.Algebra.Order.Field.Basic
import QOU.Core.SlotCoeffBounds

/-!
# Slot coefficient bounds over `ℝ` (order inequalities only)

Moved out of `QOU.Transcendental.SlotRealEvaluation` by the per-theorem strangler (names and
namespace unchanged): the geometric bound `r_n ≤ p^{2n+1}/(1 − p²)` on the slot ratio and the
bound on finite partial sums of `e_n yⁿ` by a head plus a geometric tail. Finite sums and
order inequalities on `ℝ`; no limit or `tsum` occurs.
-/

set_option autoImplicit false

namespace QOU.Transcendental.SlotRealEvaluation

open Finset QOU.Core.QPochhammerHornSplit

/-- `r_n ≤ p^{2n+1}/(1 − p²)`. -/
theorem slotRatio_le {p : ℝ} (hp0 : 0 ≤ p) (hp1 : p < 1) (n : ℕ) :
    slotRatio p n ≤ p ^ (2 * n + 1) / (1 - p ^ 2) := by
  unfold slotRatio
  have hpp : 0 < 1 - p ^ 2 := by nlinarith
  have hle : (p ^ 2) ^ (n + 1) ≤ p ^ 2 :=
    pow_le_of_le_one (sq_nonneg p) (by nlinarith) (Nat.succ_ne_zero n)
  apply div_le_div_of_nonneg_left (pow_nonneg hp0 _) hpp
  linarith

/-- Partial sums of `e_n yⁿ` (`y ≥ 0`) are bounded. -/
theorem sum_range_le {p y : ℝ} (hp0 : 0 ≤ p) (hp1 : p < 1) (hy : 0 ≤ y) (N : ℕ)
    (hρ : y * slotRatio p (N + 1) < 1) (n : ℕ) :
    ∑ i ∈ range n, slotCoeff p i * y ^ i ≤
      ∑ i ∈ range (N + 1), slotCoeff p i * y ^ i +
        slotCoeff p (N + 1) * y ^ (N + 1) / (1 - y * slotRatio p (N + 1)) := by
  have hnn : ∀ i, 0 ≤ slotCoeff p i * y ^ i := fun i =>
    mul_nonneg (slotCoeff_nonneg hp0 hp1 i) (pow_nonneg hy i)
  have htail := slot_tail_le hp0 hp1 hy N n hρ
  calc ∑ i ∈ range n, slotCoeff p i * y ^ i
      ≤ ∑ i ∈ range (N + 1 + n), slotCoeff p i * y ^ i :=
        sum_le_sum_of_subset_of_nonneg (range_mono (by omega : n ≤ N + 1 + n)) (fun i _ _ => hnn i)
    _ = ∑ i ∈ range (N + 1), slotCoeff p i * y ^ i +
          ∑ m ∈ range n, slotCoeff p (N + 1 + m) * y ^ (N + 1 + m) := by
        rw [sum_range_add]
    _ ≤ _ := by linarith

end QOU.Transcendental.SlotRealEvaluation
