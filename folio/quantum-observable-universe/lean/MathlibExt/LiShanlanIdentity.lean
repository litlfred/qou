/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Data.Nat.Choose.Vandermonde

/-!
# The Li Shanlan identity

`C(X, n)² = ∑ₖ C(n, k)² C(X + n - k, 2n)` for all natural numbers `X` and `n`.

Both sides are expanded in the binomials `C(X, n + j)`. A pair of `n`-subsets of an `X`-set whose
union has `n + j` elements is counted by `C(n, j) C(n + j, n) C(X, n + j)`; on the right the same
coefficient comes out of two applications of Vandermonde's identity.
-/

namespace MathlibExt.LiShanlan

open Finset Nat

/-- `∑ₖ C(n, k) C(j, k) = C(n + j, n)`. -/
theorem sum_choose_mul_choose (n j : ℕ) :
    ∑ k ∈ range (n + 1), n.choose k * j.choose k = (n + j).choose n := by
  rw [Nat.add_comm n j, Nat.add_choose_eq,
    Nat.sum_antidiagonal_eq_sum_range_succ (fun a b => j.choose a * n.choose b)]
  refine sum_congr rfl fun k hk => ?_
  rw [Nat.choose_symm (Nat.lt_succ_iff.1 (mem_range.1 hk)), Nat.mul_comm]

/-- Pairs of `n`-subsets, sorted by the size `n + j` of the union. -/
theorem choose_sq_eq_sum (X n : ℕ) :
    X.choose n ^ 2 = ∑ j ∈ range (n + 1), n.choose j * (n + j).choose n * X.choose (n + j) := by
  rcases lt_or_ge X n with h | h
  · rw [Nat.choose_eq_zero_of_lt h]
    simp only [ne_eq, OfNat.ofNat_ne_zero, not_false_eq_true, zero_pow]
    exact (sum_eq_zero fun j _ => by
      rw [Nat.choose_eq_zero_of_lt (n := X) (by omega), mul_zero]).symm
  · have hv : X.choose n = ∑ j ∈ range (n + 1), (X - n).choose j * n.choose j := by
      conv_lhs => rw [← Nat.sub_add_cancel h]
      rw [Nat.add_choose_eq,
        Nat.sum_antidiagonal_eq_sum_range_succ (fun a b => (X - n).choose a * n.choose b)]
      exact sum_congr rfl fun k hk => by
        rw [Nat.choose_symm (Nat.lt_succ_iff.1 (mem_range.1 hk))]
    rw [sq]
    nth_rewrite 2 [hv]
    rw [mul_sum]
    refine sum_congr rfl fun j _ => ?_
    have hm : X.choose (n + j) * (n + j).choose n = X.choose n * (X - n).choose j := by
      rcases le_or_gt (n + j) X with hj | hj
      · rw [Nat.choose_mul hj (Nat.le_add_right n j), Nat.add_sub_cancel_left]
      · rw [Nat.choose_eq_zero_of_lt hj, Nat.choose_eq_zero_of_lt (by omega : X - n < j)]; simp
    calc _ = X.choose n * (X - n).choose j * n.choose j := by ring
      _ = _ := by rw [← hm]; ring

/-- The coefficient of `C(X, n + j)` on the right-hand side of the identity. -/
theorem sum_choose_sq_mul (n j : ℕ) (hj : j ≤ n) :
    ∑ k ∈ range (n + 1), n.choose k ^ 2 * (n - k).choose (n - j) =
      n.choose j * (n + j).choose n := by
  rw [← sum_choose_mul_choose, mul_sum]
  refine sum_congr rfl fun k hk => ?_
  have hk' := Nat.lt_succ_iff.1 (mem_range.1 hk)
  rcases le_or_gt k j with h | h
  · have h1 := Nat.choose_mul (n := n) (k := j) (s := k) hj h
    have h2 : (n - k).choose (n - j) = (n - k).choose (j - k) := by
      rw [← Nat.choose_symm (by omega : j - k ≤ n - k)]; congr 1; omega
    rw [h2]
    calc _ = n.choose k * (n.choose k * (n - k).choose (j - k)) := by ring
      _ = _ := by rw [← h1]; ring
  · rw [Nat.choose_eq_zero_of_lt h, Nat.choose_eq_zero_of_lt (by omega : n - k < n - j)]; simp

/-- **Li Shanlan identity.** -/
theorem choose_sq (X n : ℕ) :
    X.choose n ^ 2 = ∑ k ∈ range (n + 1), n.choose k ^ 2 * (X + (n - k)).choose (2 * n) := by
  have hv : ∀ k ∈ range (n + 1), (X + (n - k)).choose (2 * n) =
      ∑ j ∈ range (n + 1), X.choose (n + j) * (n - k).choose (n - j) := fun k _ => by
    rw [Nat.add_choose_eq, Nat.sum_antidiagonal_eq_sum_range_succ
      (fun a b => X.choose a * (n - k).choose b), show (2 * n).succ = n + (n + 1) by omega,
      sum_range_add, sum_eq_zero, zero_add]
    · exact sum_congr rfl fun j _ => by congr 2; omega
    · intro i hi
      rw [Nat.choose_eq_zero_of_lt (n := n - k) (by have := mem_range.1 hi; omega), mul_zero]
  rw [choose_sq_eq_sum, sum_congr rfl fun k hk => congrArg (n.choose k ^ 2 * ·) (hv k hk)]
  simp only [mul_sum]
  rw [sum_comm]
  refine sum_congr rfl fun j hj => ?_
  rw [← sum_choose_sq_mul n j (Nat.lt_succ_iff.1 (mem_range.1 hj)), sum_mul]
  exact sum_congr rfl fun k _ => by ring

end MathlibExt.LiShanlan
