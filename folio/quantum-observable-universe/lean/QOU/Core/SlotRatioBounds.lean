import Mathlib.Data.Real.Basic
import Mathlib.Algebra.Order.Archimedean.Basic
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

/-- For real `0 ≤ p < 1` every denominator `1 − p^{2n+2}` is a unit. -/
theorem isUnit_one_sub_sq_pow {p : ℝ} (hp0 : 0 ≤ p) (hp1 : p < 1) (n : ℕ) :
    IsUnit (1 - (p ^ 2) ^ (n + 1)) :=
  (sub_pos.mpr (pow_lt_one₀ (sq_nonneg p) (by nlinarith) (Nat.succ_ne_zero n))).ne'.isUnit

/-- `r_n ≤ p^{2n+1}/(1 − p²)`. -/
theorem slotRatio_le {p : ℝ} (hp0 : 0 ≤ p) (hp1 : p < 1) (n : ℕ) :
    slotRatio p n ≤ p ^ (2 * n + 1) / (1 - p ^ 2) := by
  rw [slotRatio, Ring.inverse_eq_inv', ← div_eq_mul_inv]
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
  have htail := slot_tail_le hp0 hp1 (isUnit_one_sub_sq_pow hp0 hp1) hy N n hρ
    (sub_pos.mpr hρ).ne'.isUnit
  rw [Ring.inverse_eq_inv', ← div_eq_mul_inv] at htail
  calc ∑ i ∈ range n, slotCoeff p i * y ^ i
      ≤ ∑ i ∈ range (N + 1 + n), slotCoeff p i * y ^ i :=
        sum_le_sum_of_subset_of_nonneg (range_mono (by omega : n ≤ N + 1 + n)) (fun i _ _ => hnn i)
    _ = ∑ i ∈ range (N + 1), slotCoeff p i * y ^ i +
          ∑ m ∈ range n, slotCoeff p (N + 1 + m) * y ^ (N + 1 + m) := by
        rw [sum_range_add]
    _ ≤ _ := by linarith

/-- For every `y ≥ 0` there is a level `N` with `y · r_{N+1} < 1`. -/
theorem exists_ratio_lt_one {p : ℝ} (hp0 : 0 ≤ p) (hp1 : p < 1) (y : ℝ) (hy : 0 ≤ y) :
    ∃ N : ℕ, y * slotRatio p (N + 1) < 1 := by
  have hpp : 0 < 1 - p ^ 2 := by nlinarith
  obtain ⟨n0, hn0⟩ := exists_pow_lt_of_lt_one (div_pos hpp (by linarith : (0 : ℝ) < y + 1)) hp1
  refine ⟨n0, ?_⟩
  have h1 := slotRatio_le hp0 hp1 (n0 + 1)
  have h2 : p ^ (2 * (n0 + 1) + 1) ≤ p ^ n0 :=
    pow_le_pow_of_le_one hp0 hp1.le (by omega)
  have h3 : slotRatio p (n0 + 1) < 1 / (y + 1) := by
    calc slotRatio p (n0 + 1) ≤ p ^ (2 * (n0 + 1) + 1) / (1 - p ^ 2) := h1
      _ ≤ p ^ n0 / (1 - p ^ 2) := div_le_div_of_nonneg_right h2 hpp.le
      _ < (1 - p ^ 2) / (y + 1) / (1 - p ^ 2) := div_lt_div_of_pos_right hn0 hpp
      _ = 1 / (y + 1) := by
        rw [div_div, mul_comm (y + 1) (1 - p ^ 2), ← div_div, div_self hpp.ne']
  have hr0 := slotRatio_nonneg hp0 hp1 (n0 + 1)
  calc y * slotRatio p (n0 + 1) ≤ y * (1 / (y + 1)) := mul_le_mul_of_nonneg_left h3.le hy
    _ < 1 := by rw [mul_one_div, div_lt_one (by linarith)]; linarith

end QOU.Transcendental.SlotRealEvaluation
