/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import Mathlib.Data.Nat.Choose.Central
import Mathlib.Algebra.BigOperators.NatAntidiagonal
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.Ring.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

set_option autoImplicit false

/-!
# The coefficients of the inverse square root

`gc k = centralBinom k / 4 ^ k` is the coefficient of `x ^ k` in `(1 - x) ^ (-1/2)`, over any commutative ring in
which `4` is invertible. Its self-convolution is `1`, which is the statement `∑ centralBinom i * centralBinom j = 4 ^ m`
over `i + j = m` in the natural numbers. Over an ordered ring it is positive, decreasing, and
`(2 n + 1) (gc n) ^ 2 ≤ 1`.
-/

namespace MathlibExt.LegendreSum

open Finset Nat

/-- the convolution of the central binomial coefficients -/
theorem sum_centralBinom (m : ℕ) : ∑ p ∈ antidiagonal m, centralBinom p.1 * centralBinom p.2 = 4 ^ m := by
  induction m with
  | zero => simp
  | succ m ih =>
    have sym : ∀ n, 2 * ∑ p ∈ antidiagonal n, p.1 * (centralBinom p.1 * centralBinom p.2) =
        n * ∑ p ∈ antidiagonal n, centralBinom p.1 * centralBinom p.2 := by
      intro n
      have e : ∑ p ∈ antidiagonal n, p.1 * (centralBinom p.1 * centralBinom p.2) =
          ∑ p ∈ antidiagonal n, p.2 * (centralBinom p.1 * centralBinom p.2) := by
        rw [← Finset.Nat.sum_antidiagonal_swap]
        exact sum_congr rfl fun p _ => by simp only [Prod.fst_swap, Prod.snd_swap]; ring
      rw [two_mul]
      nth_rewrite 2 [e]
      rw [← sum_add_distrib, mul_sum]
      exact sum_congr rfl fun p hp => by rw [← mem_antidiagonal.1 hp]; ring
    have s := sym (m + 1)
    rw [Finset.Nat.sum_antidiagonal_succ, zero_mul, zero_add] at s
    have t : ∑ p ∈ antidiagonal m, (p.1 + 1) * (centralBinom (p.1 + 1) * centralBinom p.2) =
        4 * ∑ p ∈ antidiagonal m, p.1 * (centralBinom p.1 * centralBinom p.2) +
          2 * ∑ p ∈ antidiagonal m, centralBinom p.1 * centralBinom p.2 := by
      rw [mul_sum, mul_sum, ← sum_add_distrib]
      refine sum_congr rfl fun p _ => ?_
      rw [← mul_assoc, succ_mul_centralBinom_succ]; ring
    have r := sym m
    rw [t] at s
    refine Nat.eq_of_mul_eq_mul_left m.succ_pos ?_
    rw [Nat.succ_eq_add_one, ← s, pow_succ, ← ih]
    linear_combination 4 * r

/-- the central binomial coefficient is at most `4 ^ n / √(2 n + 1)` -/
theorem centralBinom_sq_le (n : ℕ) : (2 * n + 1) * centralBinom n ^ 2 ≤ 16 ^ n := by
  induction n with
  | zero => simp
  | succ n ih =>
    have h := succ_mul_centralBinom_succ n
    refine Nat.le_of_mul_le_mul_left ?_ (pow_pos n.succ_pos 2)
    calc (n + 1) ^ 2 * ((2 * (n + 1) + 1) * centralBinom (n + 1) ^ 2)
        = (2 * n + 3) * ((n + 1) * centralBinom (n + 1)) ^ 2 := by ring
      _ = 4 * (2 * n + 3) * (2 * n + 1) * ((2 * n + 1) * centralBinom n ^ 2) := by rw [h]; ring
      _ ≤ 4 * (2 * n + 3) * (2 * n + 1) * 16 ^ n := Nat.mul_le_mul_left _ ih
      _ ≤ 16 * (n + 1) ^ 2 * 16 ^ n := Nat.mul_le_mul_right _ (by nlinarith)
      _ = (n + 1) ^ 2 * 16 ^ (n + 1) := by ring

section Ring

variable {R : Type*} [CommRing R] [Invertible (4 : R)]

/-- the coefficient of `x ^ k` in `(1 - x) ^ (-1/2)` -/
def gc (k : ℕ) : R := centralBinom k * ⅟4 ^ k

theorem gc_zero : (gc 0 : R) = 1 := by simp [gc]

theorem gc_rec (k : ℕ) : 2 * ((k : R) + 1) * gc (k + 1) = (2 * k + 1) * gc k := by
  have h := congrArg (Nat.cast (R := R)) (succ_mul_centralBinom_succ k)
  push_cast at h
  have q := mul_invOf_self (4 : R)
  rw [gc, gc, pow_succ]
  linear_combination 2 * (⅟4 : R) ^ k * ⅟4 * h + (2 * (k : R) + 1) * centralBinom k * ⅟4 ^ k * q

/-- the self-convolution of the coefficients is `1` -/
theorem conv_one (m : ℕ) : ∑ p ∈ antidiagonal m, (gc p.1 : R) * gc p.2 = 1 := by
  have h := congrArg (Nat.cast (R := R)) (sum_centralBinom m)
  simp only [Nat.cast_sum, Nat.cast_mul, Nat.cast_pow, Nat.cast_ofNat] at h
  calc ∑ p ∈ antidiagonal m, (gc p.1 : R) * gc p.2
      = (∑ p ∈ antidiagonal m, (centralBinom p.1 : R) * centralBinom p.2) * ⅟4 ^ m := by
        rw [sum_mul]
        refine sum_congr rfl fun p hp => ?_
        rw [← mem_antidiagonal.1 hp, gc, gc, pow_add]; ring
    _ = 1 := by rw [h, ← mul_pow, mul_invOf_self, one_pow]

end Ring

section Order

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] [Invertible (4 : R)]

theorem gc_pos (k : ℕ) : 0 < (gc k : R) :=
  mul_pos (Nat.cast_pos.2 (centralBinom_pos k)) (pow_pos (invOf_pos.2 four_pos) k)

theorem gc_succ_le (k : ℕ) : (gc (k + 1) : R) ≤ gc k := by
  have h := gc_rec (R := R) k
  have p := gc_pos (R := R) k
  have hk : (0 : R) ≤ k := Nat.cast_nonneg k
  refine le_of_mul_le_mul_left (a := 2 * ((k : R) + 1)) ?_ (by linarith)
  linarith

theorem gc_anti : Antitone (gc : ℕ → R) := antitone_nat_of_succ_le gc_succ_le

theorem gc_le_one (k : ℕ) : (gc k : R) ≤ 1 := gc_zero (R := R) ▸ gc_anti (Nat.zero_le k)

theorem gc_sq_le (n : ℕ) : (2 * n + 1) * (gc n : R) ^ 2 ≤ 1 := by
  have h := Nat.cast_le (α := R).2 (centralBinom_sq_le n)
  push_cast at h
  have q : (0 : R) ≤ (⅟4 ^ n) ^ 2 := sq_nonneg _
  have e : (16 : R) ^ n * (⅟4 ^ n) ^ 2 = 1 := by
    rw [show (16 : R) = 4 ^ 2 by norm_num, ← pow_mul, mul_comm 2 n, pow_mul, ← mul_pow, ← mul_pow, mul_invOf_self,
      one_pow, one_pow]
  calc (2 * n + 1) * (gc n : R) ^ 2 = (2 * n + 1) * (centralBinom n : R) ^ 2 * (⅟4 ^ n) ^ 2 := by rw [gc]; ring
    _ ≤ 16 ^ n * (⅟4 ^ n) ^ 2 := mul_le_mul_of_nonneg_right h q
    _ = 1 := e

/-- the double sequence is decreasing in the first half -/
theorem half_anti {m k : ℕ} (h : 2 * k + 2 ≤ m) : (gc (m - (k + 1)) * gc (k + 1) : R) ≤ gc (m - k) * gc k := by
  obtain ⟨j, hj⟩ : ∃ j, m - k = j + 1 := ⟨m - k - 1, by omega⟩
  have hj2 : m - (k + 1) = j := by omega
  have hkj : (k : R) ≤ j := Nat.cast_le.2 (by omega)
  have hk : (0 : R) ≤ k := Nat.cast_nonneg k
  rw [hj2, hj]
  have a := gc_rec (R := R) j
  have b := gc_rec (R := R) k
  have p := mul_pos (gc_pos (R := R) j) (gc_pos (R := R) k)
  refine le_of_mul_le_mul_left (a := 2 * ((k : R) + 1) * (2 * (j + 1))) ?_ (by nlinarith)
  have l : 2 * ((k : R) + 1) * (2 * (j + 1)) * (gc j * gc (k + 1)) = 2 * (j + 1) * (2 * k + 1) * (gc j * gc k) := by
    linear_combination 2 * ((j : R) + 1) * gc j * b
  have r : 2 * ((k : R) + 1) * (2 * (j + 1)) * (gc (j + 1) * gc k) = 2 * (k + 1) * (2 * j + 1) * (gc j * gc k) := by
    linear_combination 2 * ((k : R) + 1) * gc k * a
  rw [l, r]
  exact mul_le_mul_of_nonneg_right (by linarith) p.le

end Order

end MathlibExt.LegendreSum
