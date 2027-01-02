import Mathlib.Algebra.Algebra.Basic
import Mathlib.Algebra.Polynomial.Eval.Defs
import Mathlib.GroupTheory.Perm.Fin
import Mathlib.Tactic.IntervalCases
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Module
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
# Torus braids as operators

The braid of the torus link `T(p, n)` is `(σ₁ ⋯ σ_{p-1})^n`. Rings are commutative; `q p = 1`.

* `pow_two_eigenvalues`: an element `t` with `t² = (a + b) t - a b` has
  `t^(n+1) = [n+1]_{a,b} t - a b [n]_{a,b}`, where `[n]_{a,b} = Σ a^i b^(n-1-i)`.
  For a crossing `(a, b) = (q, -p)`, for a full turn of two strands `(a, b) = (q², p²)`.
  The number `[n]_q` belongs to `(a, b) = (q, p)`, which is neither.
* `crossing_nine`, `crossing_ten`: the coefficient of `σ` in `σ⁹` is `(q⁹ + p⁹)/(q + p)`, in `σ¹⁰` it is
  `(q - p) [10]/(q + p)`.
* `genus_four_torus_links`, `genus_le_four_torus_links`: the torus links whose fibre has genus four, or
  at most four, when links with several components are counted.
* `full_turns_genus_le_four`: how many full turns of `N` strands fit there.
* `rotation_pow_eq_one_iff`: `T(p, n)` returns every strand to its place exactly if `p ∣ n`.
  `even_crossings`: then its number of crossings is even.
* `hook_braid`, `hook_torus_four_not_scalar`, `hook_torus_five_not_scalar`: on the two-dimensional
  representation of three Hecke strands `T(3,4)` and `T(3,5)` are not scalars, over any nontrivial ring.
* `no_symmetric_tree_count`: a number of trees divisible by `4`, times anything, is not `q [9] [10]`.
-/

set_option autoImplicit false

namespace QOU.StandardModel.TorusKnotOperators

open Finset

section TwoStrands

variable {R : Type*} [CommRing R]

/-- `[n]_{a,b} = Σ_{i<n} a^i b^(n-1-i)`. -/
def bracket (a b : R) (n : ℕ) : R := ∑ i ∈ range n, a ^ i * b ^ (n - 1 - i)

@[simp] theorem bracket_zero (a b : R) : bracket a b 0 = 0 := by simp [bracket]

theorem bracket_succ (a b : R) (n : ℕ) : bracket a b (n + 1) = a ^ n + b * bracket a b n := by
  rw [bracket, sum_range_succ, bracket, mul_sum, add_comm]
  congr 1
  · simp
  · refine sum_congr rfl fun i hi => ?_
    have h := mem_range.1 hi
    rw [show n + 1 - 1 - i = n - 1 - i + 1 by omega, pow_succ]; ring

theorem bracket_mul (a b : R) (n : ℕ) : (a - b) * bracket a b n = a ^ n - b ^ n := by
  induction n with
  | zero => simp
  | succ n ih => rw [bracket_succ, pow_succ, pow_succ]; linear_combination b * ih

theorem bracket_add_two (a b : R) (n : ℕ) :
    bracket a b (n + 2) = (a + b) * bracket a b (n + 1) - a * b * bracket a b n := by
  rw [bracket_succ a b (n + 1), bracket_succ a b n]; ring

/-- **Powers of an element with two eigenvalues.** -/
theorem pow_two_eigenvalues {A : Type*} [Ring A] [Algebra R A] {a b : R} {t : A}
    (ht : t * t = (a + b) • t - (a * b) • (1 : A)) (n : ℕ) :
    t ^ (n + 1) = bracket a b (n + 1) • t - (a * b * bracket a b n) • (1 : A) := by
  induction n with
  | zero => simp [bracket]
  | succ n ih =>
    rw [pow_succ, ih, sub_mul, smul_mul_assoc, smul_mul_assoc, one_mul, ht, bracket_add_two]
    module

/-- A full turn `σ²` of two strands has the eigenvalues `q²`, `p²`. -/
theorem full_turn {A : Type*} [Ring A] [Algebra R A] {q p : R} {s : A} (hqp : q * p = 1)
    (hs : s * s = (q - p) • s + (1 : A)) :
    (s * s) * (s * s) = (q ^ 2 + p ^ 2) • (s * s) - (q ^ 2 * p ^ 2) • (1 : A) := by
  have h1 : q ^ 2 * p ^ 2 = 1 := by rw [← mul_pow, hqp, one_pow]
  have h2 : q ^ 2 + p ^ 2 = (q - p) ^ 2 + 2 := by linear_combination (2 : R) * hqp
  rw [h1, h2]
  have e : s * s * (s * s) = (q - p) • (s * (s * s)) + s * s := by
    nth_rewrite 1 [hs]; rw [add_mul, smul_mul_assoc, one_mul]
  have f : s * (s * s) = (q - p) • (s * s) + s := by
    nth_rewrite 1 [hs]; rw [mul_add, mul_smul_comm, mul_one]
  have g : (q - p) • s = s * s - 1 := by rw [hs]; abel
  rw [e, f, smul_add, g]
  module

/-- The coefficient of `σ` in `σ⁹`, cleared: it is `(q⁹ + p⁹)/[2]`. -/
theorem crossing_nine (q p : R) : (q + p) * bracket q (-p) 9 = q ^ 9 + p ^ 9 := by
  have h := bracket_mul q (-p) 9
  rw [sub_neg_eq_add] at h
  rw [h]; ring

/-- The coefficient of `σ` in `σ¹⁰`, cleared: it is `(q - p) [10]/[2]`. -/
theorem crossing_ten (q p : R) : (q + p) * bracket q (-p) 10 = (q - p) * bracket q p 10 := by
  have h := bracket_mul q (-p) 10
  rw [sub_neg_eq_add] at h
  rw [h, bracket_mul]; ring

/-- At `q = p = 1` the crossing gives `1` and `0`, the numbers `[9]`, `[10]` are `9` and `10`. -/
theorem crossing_is_not_qnumber :
    bracket (1 : ℤ) (-1) 9 = 1 ∧ bracket (1 : ℤ) (-1) 10 = 0 ∧
      bracket (1 : ℤ) 1 9 = 9 ∧ bracket (1 : ℤ) 1 10 = 10 := by decide

end TwoStrands

section Links

/-- `T(p, n)` with `2 ≤ p ≤ n` has `gcd p n` components and a fibre of genus `g` with
`2 g + gcd p n = (p - 1) (n - 1) + 1`. Genus four: four links. -/
theorem genus_four_torus_links (p n : ℕ) (hp : 2 ≤ p) (hpn : p ≤ n) :
    2 * 4 + Nat.gcd p n = (p - 1) * (n - 1) + 1 ↔
      (p = 2 ∧ n = 9) ∨ (p = 2 ∧ n = 10) ∨ (p = 3 ∧ n = 5) ∨ (p = 3 ∧ n = 6) := by
  constructor
  · intro h
    have hg : Nat.gcd p n ≤ p := Nat.gcd_le_left n (by omega)
    obtain ⟨a, rfl⟩ := Nat.exists_eq_add_of_le hp
    obtain ⟨b, rfl⟩ := Nat.exists_eq_add_of_le hpn
    have e : (2 + a - 1) * (2 + a + b - 1) = (1 + a) * (1 + a + b) := by congr 1 <;> omega
    rw [e] at h
    have ha : a ≤ 2 := by nlinarith
    have hb : b ≤ 8 := by nlinarith
    interval_cases a <;> interval_cases b <;> revert h <;> decide
  · rintro (⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩) <;> decide

/-- Genus at most four: six knots and eight links with several components. -/
theorem genus_le_four_torus_links (p n : ℕ) (hp : 2 ≤ p) (hpn : p ≤ n) :
    (p - 1) * (n - 1) + 1 ≤ 2 * 4 + Nat.gcd p n ↔
      (p = 2 ∧ n ≤ 10) ∨ (p = 3 ∧ n ≤ 6) ∨ (p = 4 ∧ n = 4) := by
  constructor
  · intro h
    have hg : Nat.gcd p n ≤ p := Nat.gcd_le_left n (by omega)
    obtain ⟨a, rfl⟩ := Nat.exists_eq_add_of_le hp
    obtain ⟨b, rfl⟩ := Nat.exists_eq_add_of_le hpn
    have e : (2 + a - 1) * (2 + a + b - 1) = (1 + a) * (1 + a + b) := by congr 1 <;> omega
    rw [e] at h
    have ha : a ≤ 2 := by nlinarith
    have hb : b ≤ 8 := by nlinarith
    interval_cases a <;> interval_cases b <;> revert h <;> decide
  · rintro (⟨rfl, h⟩ | ⟨rfl, h⟩ | ⟨rfl, rfl⟩)
    · interval_cases n <;> decide
    · interval_cases n <;> decide
    · decide

/-- **Full turns on a fibre of genus at most four.** `k` full turns of `N` strands are `T(N, N k)`. They fit
for two strands up to five turns, for three strands up to two, for four strands once. -/
theorem full_turns_genus_le_four (N k : ℕ) (hN : 2 ≤ N) (hk : 1 ≤ k) :
    (N - 1) * (N * k - 1) + 1 ≤ 2 * 4 + Nat.gcd N (N * k) ↔
      (N = 2 ∧ k ≤ 5) ∨ (N = 3 ∧ k ≤ 2) ∨ (N = 4 ∧ k = 1) := by
  rw [genus_le_four_torus_links N (N * k) hN (Nat.le_mul_of_pos_right N hk)]
  constructor
  · rintro (⟨rfl, h⟩ | ⟨rfl, h⟩ | ⟨rfl, h⟩) <;> omega
  · rintro (⟨rfl, h⟩ | ⟨rfl, h⟩ | ⟨rfl, rfl⟩) <;> omega

/-- **`T(m + 2, n)` returns every strand to its place exactly if `m + 2` divides `n`.** One factor
`σ₁ ⋯ σ_{m+1}` moves the places by one rotation. -/
theorem rotation_pow_eq_one_iff (m n : ℕ) : finRotate (m + 2) ^ n = 1 ↔ m + 2 ∣ n := by
  rw [← orderOf_dvd_iff_pow_eq_one, (isCycle_finRotate (n := m)).orderOf, support_finRotate]
  simp

/-- A torus braid that returns every strand has an even number `(p - 1) n` of crossings. -/
theorem even_crossings (p n : ℕ) (h : p ∣ n) : Even ((p - 1) * n) := by
  obtain ⟨k, rfl⟩ := h
  rw [← mul_assoc, mul_comm (p - 1) p]
  exact (Nat.even_mul_pred_self p).mul_right k

/-- On a line, where every crossing is the number `u`, the braid `T(p, n)` is `u^((p-1) n)`. -/
theorem line_value {M : Type*} [CommMonoid M] (u : M) (p n : ℕ) :
    (List.replicate (p - 1) u).prod ^ n = u ^ ((p - 1) * n) := by
  rw [List.prod_replicate, pow_mul]

end Links

section Hook

variable {R : Type*} [CommRing R]

/-- First crossing on the two-dimensional representation of three Hecke strands. -/
def hookA (q p : R) (x : R × R) : R × R := (q * x.1 + x.2, -p * x.2)

/-- Second crossing. -/
def hookB (q p : R) (x : R × R) : R × R := (-p * x.1, x.1 + q * x.2)

/-- One factor `σ₁ σ₂` of a torus braid on three strands. -/
def hookC (q p : R) (x : R × R) : R × R := hookA q p (hookB q p x)

/-- Both are Hecke crossings with the braid relation. -/
theorem hook_braid {q p : R} (h : q * p = 1) (x : R × R) :
    hookA q p (hookA q p x) = (q - p) • hookA q p x + x ∧
      hookB q p (hookB q p x) = (q - p) • hookB q p x + x ∧
      hookA q p (hookB q p (hookA q p x)) = hookB q p (hookA q p (hookB q p x)) := by
  refine ⟨Prod.ext ?_ ?_, Prod.ext ?_ ?_, Prod.ext ?_ ?_⟩ <;>
    simp only [hookA, hookB, Prod.fst_add, Prod.snd_add, Prod.smul_fst, Prod.smul_snd, smul_eq_mul]
  · linear_combination x.1 * h
  · linear_combination x.2 * h
  · linear_combination x.1 * h
  · linear_combination x.2 * h
  · linear_combination (-q * x.1 - p * x.1 - x.2) * h
  · linear_combination (p * x.2 + q * x.2 + x.1) * h

theorem hookC_eq {q p : R} (h : q * p = 1) (x : R × R) : hookC q p x = (q * x.2, -p * x.1 - x.2) := by
  refine Prod.ext ?_ ?_ <;> simp only [hookC, hookA, hookB]
  · linear_combination -x.1 * h
  · linear_combination -x.2 * h

/-- The full turn `T(3,3)` is the identity here. -/
theorem hook_full_turn {q p : R} (h : q * p = 1) (x : R × R) : (hookC q p)^[3] x = x := by
  simp only [Function.iterate_succ, Function.iterate_zero, Function.comp, id, hookC_eq h]
  refine Prod.ext ?_ ?_ <;> dsimp only
  · linear_combination (x.1 - q * x.2) * h
  · linear_combination (2 * x.2 + p * x.1) * h

/-- **`T(3,4)` is not a scalar on this representation**, over any nontrivial ring. -/
theorem hook_torus_four_not_scalar [Nontrivial R] {q p : R} (h : q * p = 1) :
    ¬ ∃ r : R, ∀ x, (hookC q p)^[4] x = r • x := by
  rintro ⟨r, hr⟩
  have e := hr (1, 0)
  rw [show (4 : ℕ) = 1 + 3 from rfl, Function.iterate_add_apply, hook_full_turn h] at e
  simp only [Function.iterate_one, hookC_eq h, Prod.smul_mk, smul_eq_mul, Prod.mk.injEq] at e
  have hp : p = 0 := by linear_combination -e.2
  exact one_ne_zero (by rw [← h, hp, mul_zero] : (1 : R) = 0)

/-- **`T(3,5)` is not a scalar on this representation**, over any nontrivial ring. -/
theorem hook_torus_five_not_scalar [Nontrivial R] {q p : R} (h : q * p = 1) :
    ¬ ∃ r : R, ∀ x, (hookC q p)^[5] x = r • x := by
  rintro ⟨r, hr⟩
  have e := hr (1, 0)
  rw [show (5 : ℕ) = 2 + 3 from rfl, Function.iterate_add_apply, hook_full_turn h] at e
  simp only [Function.iterate_succ, Function.iterate_zero, Function.comp, id, hookC_eq h,
    Prod.smul_mk, smul_eq_mul, Prod.mk.injEq] at e
  have hp : p = 0 := by linear_combination e.2
  exact one_ne_zero (by rw [← h, hp, mul_zero] : (1 : R) = 0)

end Hook

section Network

variable {R : Type*} [CommRing R]

/-- **No tree count with equal weights.** If a network has `4 N` trees and all edges carry one weight,
its weighted count is `4 N w`. This is never `q [9] [10]`, nor `[9] [10]` (`e = 0`), in a ring in which
`q` can be sent to `1`. -/
theorem no_symmetric_tree_count (φ : R →+* ℤ) {q p : R} (hq : φ q = 1) (hp : φ p = 1) (N : ℤ) (w : R)
    (e : ℕ) : ((4 * N : ℤ) : R) * w ≠ q ^ e * (bracket q p 9 * bracket q p 10) := by
  intro h
  have h' := congrArg φ h
  simp only [bracket, map_mul, map_intCast, map_pow, map_sum, hq, hp, one_pow, mul_one, sum_const,
    card_range, nsmul_eq_mul, one_mul] at h'
  push_cast at h'
  have : (4 : ℤ) ∣ 90 := ⟨N * φ w, by linarith [h']⟩
  revert this; decide

end Network

end QOU.StandardModel.TorusKnotOperators
