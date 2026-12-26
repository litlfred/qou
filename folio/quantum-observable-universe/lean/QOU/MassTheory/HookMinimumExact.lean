import QOU.MassTheory.InvolutionStatisticHookMinimum
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.IntervalCases
import Mathlib.Tactic.Ring

/-!
# `QOU.MassTheory.HookMinimumExact` — the least total hook length without an error term

`InvolutionStatisticHookMinimum` proves `H_min(n) = ∑_{T_k ≤ n-1} (n - T_k)`; the text then
estimates it as `(2√2/3) n^{3/2} + O(n)`. Writing `n = T_k + r` with `0 ≤ r ≤ k + 1`:

* `six_hMin`: `6 H_min(n) + k(k+1)(k+2) = 6(k+1) n`;
* `nine_hMin_sq`: `9 H_min(n)² = n²(8n + 1) + r(k + 1 - r)(8r + 3k² + 2k)`;
* `hMin_sq_bounds`: `n²(8n + 1) ≤ 9 H_min(n)²` and `36 H_min(n)² ≤ n²(32n + 17)`.

So `(n/3)√(8n + 1) ≤ H_min(n) ≤ (n/3)√(8n + 17/4)`, with equality on the left exactly at the triangular
numbers and on the right at `n = 2`. The error is of order `√n`, not `n`.
-/

namespace QOU.MassTheory.HookMinimumExact

open Finset QOU.MassTheory.InvolutionStatisticHookMinimum

theorem two_tri (k : ℕ) : 2 * tri k = k * (k + 1) := by
  induction k with
  | zero => rfl
  | succ k ih => simp only [tri]; linarith

theorem le_tri (k : ℕ) : k ≤ tri k := by
  cases k with
  | zero => simp
  | succ k => simp [tri]

/-- Only the terms `j ≤ k` of the sum survive when `T_k ≤ n ≤ T_{k+1}`. -/
theorem hMinClosed_eq_sum (n k : ℕ) (h2 : n ≤ tri (k + 1)) :
    hMinClosed n = ∑ j ∈ range (k + 1), (n - tri j) := by
  have hz : ∀ j, k + 1 ≤ j → n - tri j = 0 := fun j hj =>
    Nat.sub_eq_zero_of_le (h2.trans (tri_mono hj))
  have hz' : ∀ j, n ≤ j → n - tri j = 0 := fun j hj =>
    Nat.sub_eq_zero_of_le (hj.trans (le_tri j))
  rw [hMinClosed]
  rcases le_total n (k + 1) with h | h
  · refine sum_subset (range_mono h) fun j _ hj => hz' j ?_
    simpa using hj
  · refine (sum_subset (range_mono h) fun j _ hj => hz j ?_).symm
    simpa using hj

/-- **Closed form.** `6 H_min(n) + k(k+1)(k+2) = 6(k+1)n` for `T_k ≤ n ≤ T_{k+1}`. -/
theorem six_hMin (n k : ℕ) (h1 : tri k ≤ n) (h2 : n ≤ tri (k + 1)) :
    6 * hMinClosed n + k * (k + 1) * (k + 2) = 6 * (k + 1) * n := by
  rw [hMinClosed_eq_sum n k h2]
  clear h2
  have key : ∀ m, m ≤ k → 6 * ∑ j ∈ range (m + 1), (n - tri j) + m * (m + 1) * (m + 2) =
      6 * (m + 1) * n := by
    intro m
    induction m with
    | zero => intro _; simp [tri]
    | succ m ih =>
      intro hm
      have hle : tri (m + 1) ≤ n := (tri_mono hm).trans h1
      obtain ⟨s, hs⟩ := Nat.exists_eq_add_of_le hle
      have ht := two_tri (m + 1)
      have hs' : n - tri (m + 1) = s := by omega
      rw [sum_range_succ, hs']
      have := ih (by omega)
      nlinarith
  exact key k le_rfl

/-- **Exact square.** `9 H_min(n)² = n²(8n+1) + r(k+1-r)(8r+3k²+2k)`, for `n = T_k + r`, `r + s = k + 1`. -/
theorem nine_hMin_sq (n k r s : ℕ) (hn : n = tri k + r) (hrs : r + s = k + 1) :
    9 * hMinClosed n ^ 2 = n ^ 2 * (8 * n + 1) + r * s * (8 * r + 3 * k ^ 2 + 2 * k) := by
  have h := six_hMin n k (by omega) (by simp only [tri]; omega)
  have ht := two_tri k
  have hZ : (6 * hMinClosed n + k * (k + 1) * (k + 2) : ℤ) = 6 * (k + 1) * n := by exact_mod_cast h
  have h2n : (2 * n : ℤ) = k * (k + 1) + 2 * r := by
    have : 2 * n = k * (k + 1) + 2 * r := by rw [hn]; linarith
    exact_mod_cast this
  have hs : (s : ℤ) = k + 1 - r := by
    have : (r + s : ℤ) = k + 1 := by exact_mod_cast hrs
    linarith
  have hH : (6 * hMinClosed n : ℤ) = (k + 1) * (3 * (2 * n) - k * (k + 2)) := by
    linear_combination hZ
  rw [h2n] at hH
  have goal4 : (4 * (9 * hMinClosed n ^ 2) : ℤ) =
      4 * (n ^ 2 * (8 * n + 1) + r * s * (8 * r + 3 * k ^ 2 + 2 * k)) := by
    have e1 : (4 * (9 * hMinClosed n ^ 2) : ℤ) = (6 * hMinClosed n) ^ 2 := by ring
    have e2 : (4 * (n ^ 2 * (8 * n + 1) + r * s * (8 * r + 3 * k ^ 2 + 2 * k)) : ℤ) =
        (2 * n) ^ 2 * (4 * (2 * n) + 1) + 4 * (r * s * (8 * r + 3 * k ^ 2 + 2 * k)) := by ring
    rw [e1, e2, hH, h2n, hs]; ring
  have := mul_left_cancel₀ (by norm_num : (4 : ℤ) ≠ 0) goal4
  exact_mod_cast this

/-- **Two-sided bound**, sharp on the left at triangular `n` and on the right at `n = 2`. -/
theorem hMin_sq_bounds (n : ℕ) :
    n ^ 2 * (8 * n + 1) ≤ 9 * hMinClosed n ^ 2 ∧
      36 * hMinClosed n ^ 2 ≤ n ^ 2 * (32 * n + 17) := by
  obtain ⟨k, h1, h2⟩ := exists_band n
  obtain ⟨r, hr⟩ := Nat.exists_eq_add_of_le h1
  have hrk : r ≤ k + 1 := by simp only [tri] at h2; omega
  obtain ⟨s, hs⟩ := Nat.exists_eq_add_of_le hrk
  have h := nine_hMin_sq n k r s hr hs.symm
  refine ⟨by rw [h]; exact Nat.le_add_right _ _, ?_⟩
  have h2n : 2 * n = k * (k + 1) + 2 * r := by rw [hr]; linarith [two_tri k]
  suffices hE : 4 * (r * s * (8 * r + 3 * k ^ 2 + 2 * k)) ≤ 13 * n ^ 2 by nlinarith
  have hE' : 16 * (r * s * (8 * r + 3 * k ^ 2 + 2 * k)) ≤ 13 * (k * (k + 1) + 2 * r) ^ 2 := by
    have hrs : 4 * (r * s) ≤ (k + 1) ^ 2 := by rw [hs]; nlinarith [sq_nonneg ((r : ℤ) - s), four_mul_le_sq_add r s]
    rcases Nat.lt_or_ge k 9 with hk | hk
    · obtain rfl : s = k + 1 - r := by omega
      interval_cases k <;> interval_cases r <;> norm_num
    · obtain ⟨j, rfl⟩ := Nat.exists_eq_add_of_le hk
      calc 16 * (r * s * (8 * r + 3 * (9 + j) ^ 2 + 2 * (9 + j)))
          = 4 * (r * s) * (4 * (8 * r + 3 * (9 + j) ^ 2 + 2 * (9 + j))) := by ring
        _ ≤ (9 + j + 1) ^ 2 * (4 * (8 * r + 3 * (9 + j) ^ 2 + 2 * (9 + j))) :=
            Nat.mul_le_mul_right _ hrs
        _ ≤ _ := by nlinarith [Nat.zero_le (r * j), Nat.zero_le (r * j ^ 2), Nat.zero_le (j ^ 3),
            Nat.zero_le (j ^ 4), Nat.zero_le (r ^ 2)]
  have : 13 * (k * (k + 1) + 2 * r) ^ 2 = 4 * (13 * n ^ 2) := by rw [← h2n]; ring
  omega

end QOU.MassTheory.HookMinimumExact
