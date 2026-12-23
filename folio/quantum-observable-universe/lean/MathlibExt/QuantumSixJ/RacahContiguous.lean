/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import MathlibExt.QuantumSixJ.QInt

/-!
# Contiguous relations of the Racah sum

The Racah sum is written here with integer arguments and with the convention that `1 / [n]! = 0`
for negative `n`.  No range of summation and no admissibility condition is then needed: a term
outside the range is zero.

## Main definitions

* `zInt δ n`: the quantum integer `[n]` for `n : ℤ`, with `[-n] = -[n]`.
* `rFact δ n`: `1 / [n]!` for `n : ℤ`, zero for negative `n`.
* `rSum δ α A B C P Q S`: the Racah sum
  `∑ₛ (-1) ^ s [s + 1]! / ([s - α]! [s - A]! [s - B]! [s - C]! [P - s]! [Q - s]! [S - s]!)`.

## Main results

* `zInt_shift`: `[m + k] [n + k] - [m] [n] = [k] [m + n + k]` for all integers.
* `rSum_up_up`, `rSum_down_down`, `rSum_up_down`: the three relations between a Racah sum and two
  of its neighbours.  They are the pentagon identity with one colour equal to `1`.  In each of
  them the difference of the two sides telescopes, and the summand of the telescope is a Racah
  term with one argument moved.

## References

* [kirillovreshetikhin1989] A. N. Kirillov, N. Yu. Reshetikhin, *Representations of the algebra
  `U_q(sl(2))`, `q`-orthogonal polynomials and invariants of links*, 1989, §5.
-/

set_option autoImplicit false

namespace MathlibExt.QuantumSixJ

open Finset

variable {R : Type*} [CommRing R]

/-! ## Quantum integers at integer arguments -/

/-- The quantum integer `[n]` for `n : ℤ`; it is odd in `n`. -/
def zInt (δ : R) : ℤ → R
  | Int.ofNat n => qInt δ n
  | Int.negSucc n => -qInt δ (n + 1)

@[simp] theorem zInt_natCast (δ : R) (n : ℕ) : zInt δ (n : ℤ) = qInt δ n := rfl

@[simp] theorem zInt_zero (δ : R) : zInt δ 0 = 0 := rfl

@[simp] theorem zInt_one (δ : R) : zInt δ 1 = 1 := rfl

theorem zInt_neg (δ : R) (n : ℤ) : zInt δ (-n) = -zInt δ n := by
  rcases n with n | n
  · cases n with
    | zero => simp
    | succ n => rfl
  · change zInt δ ((n + 1 : ℕ) : ℤ) = - -qInt δ (n + 1)
    rw [zInt_natCast, neg_neg]

/-- The three-term recursion holds at every integer. -/
theorem zInt_add_two (δ : R) (n : ℤ) : zInt δ (n + 2) = δ * zInt δ (n + 1) - zInt δ n := by
  rcases n with n | n
  · exact qInt_add_two δ n
  · match n with
    | 0 => change zInt δ 1 = δ * zInt δ 0 - -qInt δ 1; simp
    | 1 => change zInt δ 0 = δ * -qInt δ 1 - -qInt δ 2; simp
    | n + 2 =>
      change -qInt δ (n + 1) = δ * -qInt δ (n + 2) - -qInt δ (n + 3)
      rw [qInt_add_two δ (n + 1)]; ring

/-- Addition formula at all integers. -/
theorem zInt_add (δ : R) (m n : ℤ) :
    zInt δ (m + n) = zInt δ m * zInt δ (n + 1) - zInt δ (m - 1) * zInt δ n := by
  have key : ∀ k : ℕ, ∀ m : ℤ,
      zInt δ (m + k) = zInt δ m * zInt δ (k + 1) - zInt δ (m - 1) * zInt δ k ∧
      zInt δ (m + k + 1) = zInt δ m * zInt δ (k + 1 + 1) - zInt δ (m - 1) * zInt δ (k + 1) := by
    intro k m
    induction k with
    | zero =>
      have h := zInt_add_two δ (m - 1)
      have h2 := zInt_add_two δ 0
      rw [show m - 1 + 2 = m + 1 by ring, show m - 1 + 1 = m by ring] at h
      simp only [Nat.cast_zero, add_zero, zero_add, zInt_one, zInt_zero] at h2 ⊢
      refine ⟨by ring, ?_⟩
      rw [h, show (1 : ℤ) + 1 = 2 by norm_num, h2]; ring
    | succ k ih =>
      refine ⟨by push_cast; rw [← add_assoc]; exact ih.2, ?_⟩
      have h := zInt_add_two δ (m + k)
      have h2 := zInt_add_two δ (k + 1)
      have h3 := zInt_add_two δ k
      rw [show (k : ℤ) + 1 + 1 = k + 2 by ring] at ih h2
      push_cast
      rw [show m + ((k : ℤ) + 1) + 1 = m + k + 2 by ring, h, ih.1, ih.2,
        show (k : ℤ) + 1 + 1 + 1 = k + 1 + 2 by ring, h2, show (k : ℤ) + 1 + 1 = k + 2 by ring, h3]
      ring
  rcases le_total 0 n with hn | hn
  · obtain ⟨k, rfl⟩ := Int.eq_ofNat_of_zero_le hn
    exact (key k m).1
  · obtain ⟨k, hk⟩ := Int.eq_ofNat_of_zero_le (neg_nonneg.2 hn)
    obtain rfl : n = -(k : ℤ) := by omega
    have h := (key k (-m)).1
    have e1 := zInt_add_two δ (-m - 1)
    have e2 := zInt_add_two δ (-(k : ℤ) - 1)
    rw [show -m - 1 + 2 = -(m - 1) by ring, show -m - 1 + 1 = -m by ring] at e1
    rw [show -(k : ℤ) - 1 + 2 = -k + 1 by ring, show -(k : ℤ) - 1 + 1 = -k by ring,
      show -(k : ℤ) - 1 = -(k + 1) by ring] at e2
    rw [show m + -(k : ℤ) = -(-m + k) by ring, zInt_neg, h, e2]
    simp only [zInt_neg] at e1 ⊢
    linear_combination zInt δ (k : ℤ) * e1

/-- `[m + k] [n + k] - [m] [n] = [k] [m + n + k]` at all integers. -/
theorem zInt_shift (δ : R) (m n k : ℤ) :
    zInt δ (m + k) * zInt δ (n + k) - zInt δ m * zInt δ n = zInt δ k * zInt δ (m + n + k) := by
  have a1 := zInt_add δ m k
  have a2 := zInt_add δ n k
  have a3 := zInt_add δ (m + n) k
  have a4 := zInt_add δ m n
  have a5 := zInt_add δ (m - 1) n
  have r1 := zInt_add_two δ (n - 1)
  have r2 := zInt_add_two δ (m - 1 - 1)
  -- the Casoratian `[k + 1]² - δ [k] [k + 1] + [k]² = 1`
  have c : zInt δ (k + 1) ^ 2 - δ * zInt δ k * zInt δ (k + 1) + zInt δ k ^ 2 = 1 := by
    have h1 := zInt_add δ (k + 1) (-k)
    have h2 := zInt_add_two δ (k - 1)
    rw [show k + 1 + -k = 1 by ring, show -k + 1 = -(k - 1) by ring, show k + 1 - 1 = k by ring,
      zInt_neg, zInt_neg, zInt_one] at h1
    rw [show k - 1 + 2 = k + 1 by ring, show k - 1 + 1 = k by ring] at h2
    linear_combination -h1 + zInt δ (k + 1) * h2
  rw [show n - 1 + 2 = n + 1 by ring, show n - 1 + 1 = n by ring] at r1
  rw [show m - 1 - 1 + 2 = m by ring, show m - 1 - 1 + 1 = m - 1 by ring] at r2
  rw [show m - 1 + n = m + n - 1 by ring] at a5
  rw [a1, a2, a3, a4, a5, r1]
  linear_combination (zInt δ m * zInt δ n) * c - zInt δ k ^ 2 * zInt δ n * r2

/-! ## Inverse quantum factorials at integer arguments -/

/-- `1 / [n]!` for `n : ℤ`, equal to `0` for negative `n`. -/
noncomputable def rFact (δ : R) (n : ℤ) : R :=
  if 0 ≤ n then Ring.inverse (qFact δ n.toNat) else 0

theorem rFact_of_neg (δ : R) {n : ℤ} (h : n < 0) : rFact δ n = 0 := if_neg (not_le.2 h)

@[simp] theorem rFact_zero (δ : R) : rFact δ 0 = 1 := by simp [rFact]

variable {δ : R}

theorem isUnit_qFact' (hu : ∀ n : ℕ, IsUnit (qInt δ (n + 1))) (n : ℕ) : IsUnit (qFact δ n) :=
  isUnit_qFact δ n fun i hi _ => by
    obtain ⟨j, rfl⟩ := Nat.exists_eq_add_of_le' hi
    exact hu j

theorem qFact_mul_rFact (hu : ∀ n : ℕ, IsUnit (qInt δ (n + 1))) (n : ℕ) :
    qFact δ n * rFact δ n = 1 := by
  rw [rFact, if_pos (Int.natCast_nonneg n), Int.toNat_natCast]
  exact Ring.mul_inverse_cancel _ (isUnit_qFact' hu n)

theorem isUnit_rFact (hu : ∀ n : ℕ, IsUnit (qInt δ (n + 1))) {n : ℤ} (hn : 0 ≤ n) :
    IsUnit (rFact δ n) := by
  obtain ⟨k, rfl⟩ := Int.eq_ofNat_of_zero_le hn
  exact isUnit_iff_exists_inv'.2 ⟨qFact δ k, qFact_mul_rFact hu k⟩

/-- `1 / [n - 1]! = [n] / [n]!` at every integer. -/
theorem rFact_pred (hu : ∀ n : ℕ, IsUnit (qInt δ (n + 1))) (n : ℤ) :
    rFact δ (n - 1) = zInt δ n * rFact δ n := by
  rcases lt_trichotomy n 0 with h | rfl | h
  · rw [rFact_of_neg δ h, rFact_of_neg δ (by omega), mul_zero]
  · rw [rFact_of_neg δ (by omega), zInt_zero, zero_mul]
  · obtain ⟨k, rfl⟩ : ∃ k : ℕ, n = (k + 1 : ℕ) := ⟨(n - 1).toNat, by omega⟩
    have h1 := qFact_mul_rFact hu k
    have h2 := qFact_mul_rFact hu (k + 1)
    rw [show ((k + 1 : ℕ) : ℤ) - 1 = k by push_cast; ring, zInt_natCast]
    rw [qFact_succ] at h2
    linear_combination (qInt δ (k + 1) * rFact δ ((k + 1 : ℕ) : ℤ)) * h1 - rFact δ (k : ℤ) * h2

/-! ## The Racah sum at integer arguments -/

/-- The Racah term at summation index `s`. -/
noncomputable def rTerm (δ : R) (α A B C P Q S : ℤ) (s : ℕ) : R :=
  (-1) ^ s * qFact δ (s + 1) *
    (rFact δ (s - α) * rFact δ (s - A) * rFact δ (s - B) * rFact δ (s - C)) *
    (rFact δ (P - s) * rFact δ (Q - s) * rFact δ (S - s))

/-- **The Racah sum** at integer arguments. -/
noncomputable def rSum (δ : R) (α A B C P Q S : ℤ) : R :=
  ∑ s ∈ range ((P + Q + S).toNat + 1), rTerm δ α A B C P Q S s

theorem rTerm_eq_zero_of_lt {α A B C P Q S : ℤ} {s : ℕ} (h : P < s ∨ Q < s ∨ S < s) :
    rTerm δ α A B C P Q S s = 0 := by
  rcases h with h | h | h
  · simp [rTerm, rFact_of_neg δ (show P - (s : ℤ) < 0 by omega)]
  · simp [rTerm, rFact_of_neg δ (show Q - (s : ℤ) < 0 by omega)]
  · simp [rTerm, rFact_of_neg δ (show S - (s : ℤ) < 0 by omega)]

theorem rTerm_eq_zero_of_gt {α A B C P Q S : ℤ} {s : ℕ} (h : s < α ∨ s < A ∨ s < B ∨ s < C) :
    rTerm δ α A B C P Q S s = 0 := by
  rcases h with h | h | h | h
  · simp [rTerm, rFact_of_neg δ (show (s : ℤ) - α < 0 by omega)]
  · simp [rTerm, rFact_of_neg δ (show (s : ℤ) - A < 0 by omega)]
  · simp [rTerm, rFact_of_neg δ (show (s : ℤ) - B < 0 by omega)]
  · simp [rTerm, rFact_of_neg δ (show (s : ℤ) - C < 0 by omega)]

/-- The sum may be taken over any range that reaches one of the three upper arguments. -/
theorem rSum_eq_sum_range (α A B C P Q S : ℤ) {N : ℕ} (h : P < N ∨ Q < N ∨ S < N) :
    rSum δ α A B C P Q S = ∑ s ∈ range N, rTerm δ α A B C P Q S s := by
  have big : ∀ M : ℕ, (P < M ∨ Q < M ∨ S < M) → ∀ L, M ≤ L →
      ∑ s ∈ range M, rTerm δ α A B C P Q S s = ∑ s ∈ range L, rTerm δ α A B C P Q S s := by
    intro M hM L hL
    refine sum_subset (range_subset_range.2 hL) fun s _ hs => rTerm_eq_zero_of_lt ?_
    rw [mem_range, not_lt] at hs
    omega
  rw [rSum, big _ (by omega) _ (le_max_left _ N), ← big N h _ (le_max_right _ N)]

/-- A Racah sum with a face number above a pair number is zero. -/
theorem rSum_eq_zero {α A B C P Q S : ℤ}
    (h : (P < α ∨ P < A ∨ P < B ∨ P < C) ∨ (Q < α ∨ Q < A ∨ Q < B ∨ Q < C) ∨
      (S < α ∨ S < A ∨ S < B ∨ S < C)) :
    rSum δ α A B C P Q S = 0 := by
  refine sum_eq_zero fun s _ => ?_
  by_cases hs : P < s ∨ Q < s ∨ S < s
  · exact rTerm_eq_zero_of_lt hs
  · exact rTerm_eq_zero_of_gt (by omega)

/-- A Racah sum in which the largest face number equals the smallest pair number has one term. -/
theorem rSum_eq_single {α A B C P Q S : ℤ} {s : ℕ} (ha : s = α ∨ s = A ∨ s = B ∨ s = C)
    (hb : P = s ∨ Q = s ∨ S = s) : rSum δ α A B C P Q S = rTerm δ α A B C P Q S s := by
  rw [rSum_eq_sum_range (N := s + 1) _ _ _ _ _ _ _ (by push_cast; omega), sum_range_succ,
    sum_eq_zero, zero_add]
  intro t ht
  rw [mem_range] at ht
  exact rTerm_eq_zero_of_gt (by omega)

/-! ## The three contiguous relations -/

/-- **First contiguous relation** (both neighbouring colours go up). -/
theorem rSum_up_up (hu : ∀ n : ℕ, IsUnit (qInt δ (n + 1))) {α A B C P Q S : ℤ}
    (hA : 0 ≤ A) (h : α + A + B + C = P + Q + S) :
    zInt δ (C + 2) * zInt δ (A + B - S + 1) * rSum δ α A B C P Q S =
      zInt δ (S - A + 1) * zInt δ (S - B + 1) * rSum δ α A B (C + 1) P Q (S + 1)
        - zInt δ (P - α + 1) * zInt δ (Q - α + 1)
          * rSum δ α (A + 1) (B + 1) (C + 1) (P + 1) (Q + 1) (S + 1) := by
  obtain ⟨N, hN⟩ : ∃ N : ℕ, P < N := ⟨P.toNat + 1, by omega⟩
  let G : ℕ → R := fun s => (-1) ^ s * qFact δ (s + 1) *
    (rFact δ (s - α) * rFact δ (s - A - 1) * rFact δ (s - B - 1) * rFact δ (s - C - 1)) *
    (rFact δ (P - s) * rFact δ (Q - s) * rFact δ (S + 1 - s))
  have tele := sum_range_sub G N
  have h0 : G 0 = 0 := by simp [G, rFact_of_neg δ (show -A - 1 < 0 by omega)]
  have h1 : G N = 0 := by simp [G, rFact_of_neg δ (show P - (N : ℤ) < 0 by omega)]
  rw [h0, h1, sub_zero] at tele
  rw [rSum_eq_sum_range (N := N) α A B C P Q S (by omega),
    rSum_eq_sum_range (N := N) α A B (C + 1) P Q (S + 1) (by omega),
    rSum_eq_sum_range (N := N + 1) α (A + 1) (B + 1) (C + 1) (P + 1) (Q + 1) (S + 1)
      (by push_cast; omega), sum_range_succ',
    rTerm_eq_zero_of_gt (s := 0) (by push_cast; omega), add_zero, mul_sum, mul_sum, mul_sum,
    ← sub_eq_zero, ← sum_sub_distrib, ← sum_sub_distrib, ← tele]
  refine sum_congr rfl fun s _ => ?_
  simp only [G, rTerm]
  push_cast
  have q1 : qFact δ (s + 1 + 1) = qFact δ (s + 1) * zInt δ (s + 2) := by
    rw [qFact_succ]; rfl
  have e1 : rFact δ (s - α) = zInt δ (s + 1 - α) * rFact δ (s + 1 - α) := by
    rw [← rFact_pred hu]; ring_nf
  have e2 : rFact δ (S - s) = zInt δ (S + 1 - s) * rFact δ (S + 1 - s) := by
    rw [← rFact_pred hu]; ring_nf
  rw [show (s : ℤ) + 1 - A - 1 = s - A by ring, show (s : ℤ) + 1 - B - 1 = s - B by ring,
    show (s : ℤ) + 1 - C - 1 = s - C by ring, show P - ((s : ℤ) + 1) = P - s - 1 by ring,
    show Q - ((s : ℤ) + 1) = Q - s - 1 by ring, show S + 1 - ((s : ℤ) + 1) = S - s by ring,
    show (s : ℤ) + 1 - (A + 1) = s - A by ring, show (s : ℤ) + 1 - (B + 1) = s - B by ring,
    show (s : ℤ) + 1 - (C + 1) = s - C by ring, show P + 1 - ((s : ℤ) + 1) = P - s by ring,
    show Q + 1 - ((s : ℤ) + 1) = Q - s by ring, show (s : ℤ) - (C + 1) = s - C - 1 by ring,
    q1, e1, e2, rFact_pred hu (s - A), rFact_pred hu (s - B), rFact_pred hu (s - C),
    rFact_pred hu (P - s), rFact_pred hu (Q - s)]
  have i1 := zInt_shift δ (P - s) (Q - s) (s + 1 - α)
  have i2 := zInt_shift δ (s - A) (s - B) (S + 1 - s)
  have i3 := zInt_shift δ (s - C) (-(s + 1 + S - A - B)) (C + 2)
  rw [show P - s + (s + 1 - α) = P - α + 1 by ring, show Q - s + (s + 1 - α) = Q - α + 1 by ring,
    show P - s + (Q - s) + (s + 1 - α) = A + B + C - S - s + 1 by omega] at i1
  rw [show (s : ℤ) - A + (S + 1 - s) = S - A + 1 by ring,
    show (s : ℤ) - B + (S + 1 - s) = S - B + 1 by ring,
    show (s : ℤ) - A + (s - B) + (S + 1 - s) = s + 1 + S - A - B by ring] at i2
  rw [show (s : ℤ) - C + (C + 2) = s + 2 by ring,
    show -((s : ℤ) + 1 + S - A - B) + (C + 2) = A + B + C - S - s + 1 by ring,
    show (s : ℤ) - C + -(s + 1 + S - A - B) + (C + 2) = A + B - S + 1 by ring, zInt_neg] at i3
  rw [pow_succ]
  linear_combination ((-1) ^ s * qFact δ (s + 1) * rFact δ (s + 1 - α) * rFact δ (S + 1 - s)
    * rFact δ (s - A) * rFact δ (s - B) * rFact δ (s - C) * rFact δ (P - s) * rFact δ (Q - s))
    * (-(zInt δ (s + 1 - α) * zInt δ (S + 1 - s)) * i3
      - zInt δ (S + 1 - s) * zInt δ (s + 2) * i1 - zInt δ (s + 1 - α) * zInt δ (s - C) * i2)

/-- **Second contiguous relation** (both neighbouring colours go down). -/
theorem rSum_down_down (hu : ∀ n : ℕ, IsUnit (qInt δ (n + 1))) {α A B C P Q S : ℤ}
    (hα : 0 ≤ α) (h : α + A + B + C = P + Q + S) :
    zInt δ (S - α) * zInt δ (A + B - S + 1) * rSum δ α A B C P Q S =
      zInt δ (Q - C + 1) * zInt δ (P - C + 1) * rSum δ α A B (C - 1) P Q (S - 1)
        - zInt δ (A + 1) * zInt δ (B + 1)
          * rSum δ α (A - 1) (B - 1) (C - 1) (P - 1) (Q - 1) (S - 1) := by
  obtain ⟨N, hN⟩ : ∃ N : ℕ, P < N := ⟨P.toNat + 1, by omega⟩
  let G : ℕ → R := fun s => (-1) ^ s * qFact δ s *
    (rFact δ (s - α - 1) * rFact δ (s - A - 1) * rFact δ (s - B - 1) * rFact δ (s - C)) *
    (rFact δ (P - s) * rFact δ (Q - s) * rFact δ (S - s))
  -- the terms of the last sum, moved by one
  let T : ℕ → R := fun s => -((-1) ^ s * qFact δ s *
    (rFact δ (s - α - 1) * rFact δ (s - A) * rFact δ (s - B) * rFact δ (s - C)) *
    (rFact δ (P - s) * rFact δ (Q - s) * rFact δ (S - s)))
  have tele := sum_range_sub G (N + 1)
  have h0 : G 0 = 0 := by simp [G, rFact_of_neg δ (show -α - 1 < 0 by omega)]
  have h1 : G (N + 1) = 0 := by simp [G, rFact_of_neg δ (show P - ((N : ℤ) + 1) < 0 by omega)]
  have hT : rSum δ α (A - 1) (B - 1) (C - 1) (P - 1) (Q - 1) (S - 1)
      = ∑ s ∈ range (N + 1), T s := by
    have hT0 : T 0 = 0 := by simp [T, rFact_of_neg δ (show -α - 1 < 0 by omega)]
    rw [rSum_eq_sum_range (N := N) _ _ _ _ _ _ _ (by omega), sum_range_succ', hT0, add_zero]
    refine sum_congr rfl fun s _ => ?_
    simp only [T, rTerm]
    push_cast
    rw [show (s : ℤ) + 1 - α - 1 = s - α by ring, show (s : ℤ) - (A - 1) = s + 1 - A by ring,
      show (s : ℤ) - (B - 1) = s + 1 - B by ring, show (s : ℤ) - (C - 1) = s + 1 - C by ring,
      show P - 1 - (s : ℤ) = P - (s + 1) by ring, show Q - 1 - (s : ℤ) = Q - (s + 1) by ring,
      show S - 1 - (s : ℤ) = S - (s + 1) by ring, pow_succ]
    ring
  rw [h0, h1, sub_zero] at tele
  rw [rSum_eq_sum_range (N := N + 1) α A B C P Q S (by push_cast; omega),
    rSum_eq_sum_range (N := N + 1) α A B (C - 1) P Q (S - 1) (by push_cast; omega), hT,
    mul_sum, mul_sum, mul_sum, ← sub_eq_zero, ← sum_sub_distrib, ← sum_sub_distrib, ← tele]
  refine sum_congr rfl fun s _ => ?_
  simp only [G, T, rTerm]
  push_cast
  have q1 : qFact δ (s + 1) = qFact δ s * zInt δ (s + 1) := by
    rw [qFact_succ]; rfl
  have e1 : rFact δ (s - C) = zInt δ (s + 1 - C) * rFact δ (s + 1 - C) := by
    rw [← rFact_pred hu]; ring_nf
  rw [show (s : ℤ) + 1 - α - 1 = s - α by ring, show (s : ℤ) + 1 - A - 1 = s - A by ring,
    show (s : ℤ) + 1 - B - 1 = s - B by ring, show P - ((s : ℤ) + 1) = P - s - 1 by ring,
    show Q - ((s : ℤ) + 1) = Q - s - 1 by ring, show S - ((s : ℤ) + 1) = S - s - 1 by ring,
    show S - 1 - (s : ℤ) = S - s - 1 by ring, show (s : ℤ) - (C - 1) = s + 1 - C by ring,
    q1, e1, rFact_pred hu (s - α), rFact_pred hu (s - A), rFact_pred hu (s - B),
    rFact_pred hu (P - s), rFact_pred hu (Q - s), rFact_pred hu (S - s)]
  have i1 := zInt_shift δ (P - s) (Q - s) (s + 1 - C)
  have i2 := zInt_shift δ (-(s - A)) (-(s - B)) (s + 1)
  have i3 := zInt_shift δ (-(S - s)) (A + B + α - S - s + 1) (S - α)
  rw [show P - s + (s + 1 - C) = P - C + 1 by ring, show Q - s + (s + 1 - C) = Q - C + 1 by ring,
    show P - s + (Q - s) + (s + 1 - C) = A + B + α - S - s + 1 by omega] at i1
  rw [show -((s : ℤ) - A) + (s + 1) = A + 1 by ring, show -((s : ℤ) - B) + (s + 1) = B + 1 by ring,
    show -((s : ℤ) - A) + -(s - B) + (s + 1) = A + B - s + 1 by ring, zInt_neg, zInt_neg] at i2
  rw [show -(S - s) + (S - α) = s - α by ring,
    show A + B + α - S - s + 1 + (S - α) = A + B - s + 1 by ring,
    show -(S - s) + (A + B + α - S - s + 1) + (S - α) = A + B - S + 1 by ring, zInt_neg] at i3
  rw [pow_succ]
  linear_combination ((-1) ^ s * qFact δ s * rFact δ (s - α) * rFact δ (s + 1 - C)
    * rFact δ (s - A) * rFact δ (s - B) * rFact δ (P - s) * rFact δ (Q - s) * rFact δ (S - s))
    * (-(zInt δ (s + 1) * zInt δ (s + 1 - C)) * i3
      - zInt δ (s + 1) * zInt δ (S - s) * i1 - zInt δ (s - α) * zInt δ (s + 1 - C) * i2)

/-- **Third contiguous relation** (one neighbouring colour goes up, the other down). -/
theorem rSum_up_down (hu : ∀ n : ℕ, IsUnit (qInt δ (n + 1))) {α A B C P Q S : ℤ}
    (hα : 0 ≤ α) (h : α + A + B + C = P + Q + S) :
    zInt δ (Q - A) * zInt δ (A + B - S + 1) * rSum δ α A B C P Q S =
      zInt δ (P - α + 1) * zInt δ (P - C + 1) * rSum δ α (A + 1) B C (P + 1) Q S
        + zInt δ (S - B + 1) * zInt δ (B + 1) * rSum δ α A (B - 1) C P (Q - 1) S := by
  obtain ⟨N, hN⟩ : ∃ N : ℕ, Q < N := ⟨Q.toNat + 1, by omega⟩
  let G : ℕ → R := fun s => (-1) ^ s * qFact δ (s + 1) *
    (rFact δ (s - α - 1) * rFact δ (s - A - 1) * rFact δ (s - B) * rFact δ (s - C - 1)) *
    (rFact δ (P + 1 - s) * rFact δ (Q - s) * rFact δ (S - s))
  have tele := sum_range_sub G N
  have h0 : G 0 = 0 := by simp [G, rFact_of_neg δ (show -α - 1 < 0 by omega)]
  have h1 : G N = 0 := by simp [G, rFact_of_neg δ (show Q - (N : ℤ) < 0 by omega)]
  rw [h0, h1, sub_zero] at tele
  rw [rSum_eq_sum_range (N := N) α A B C P Q S (by omega),
    rSum_eq_sum_range (N := N) α (A + 1) B C (P + 1) Q S (by omega),
    rSum_eq_sum_range (N := N) α A (B - 1) C P (Q - 1) S (by omega),
    mul_sum, mul_sum, mul_sum, ← sub_eq_zero, ← sum_add_distrib, ← sum_sub_distrib, ← tele]
  refine sum_congr rfl fun s _ => ?_
  simp only [G, rTerm]
  push_cast
  have q1 : qFact δ (s + 1 + 1) = qFact δ (s + 1) * zInt δ (s + 2) := by
    rw [qFact_succ]; rfl
  have e1 : rFact δ (s - B) = zInt δ (s + 1 - B) * rFact δ (s + 1 - B) := by
    rw [← rFact_pred hu]; ring_nf
  have e2 : rFact δ (P - s) = zInt δ (P + 1 - s) * rFact δ (P + 1 - s) := by
    rw [← rFact_pred hu]; ring_nf
  rw [show (s : ℤ) + 1 - α - 1 = s - α by ring, show (s : ℤ) + 1 - A - 1 = s - A by ring,
    show (s : ℤ) + 1 - C - 1 = s - C by ring, show P + 1 - ((s : ℤ) + 1) = P - s by ring,
    show Q - ((s : ℤ) + 1) = Q - s - 1 by ring, show S - ((s : ℤ) + 1) = S - s - 1 by ring,
    show Q - 1 - (s : ℤ) = Q - s - 1 by ring, show (s : ℤ) - (A + 1) = s - A - 1 by ring,
    show (s : ℤ) - (B - 1) = s + 1 - B by ring,
    q1, e1, e2, rFact_pred hu (s - α), rFact_pred hu (s - A), rFact_pred hu (s - C),
    rFact_pred hu (Q - s), rFact_pred hu (S - s)]
  have i1 := zInt_shift δ (s - α) (s - C) (P + 1 - s)
  have i2 := zInt_shift δ (-(s + 2)) (S - s) (s + 1 - B)
  have i3 := zInt_shift δ (-(s - A)) (s + B + 1 - S - Q + A) (Q - A)
  rw [show (s : ℤ) - α + (P + 1 - s) = P - α + 1 by ring,
    show (s : ℤ) - C + (P + 1 - s) = P - C + 1 by ring,
    show (s : ℤ) - α + (s - C) + (P + 1 - s) = s + B + 1 - S - Q + A by omega] at i1
  rw [show -((s : ℤ) + 2) + (s + 1 - B) = -(B + 1) by ring,
    show S - (s : ℤ) + (s + 1 - B) = S - B + 1 by ring,
    show -((s : ℤ) + 2) + (S - s) + (s + 1 - B) = -(s + B + 1 - S) by ring,
    zInt_neg, zInt_neg, zInt_neg] at i2
  rw [show -((s : ℤ) - A) + (Q - A) = Q - s by ring,
    show (s : ℤ) + B + 1 - S - Q + A + (Q - A) = s + B + 1 - S by ring,
    show -((s : ℤ) - A) + (s + B + 1 - S - Q + A) + (Q - A) = A + B - S + 1 by ring, zInt_neg] at i3
  rw [pow_succ]
  linear_combination ((-1) ^ s * qFact δ (s + 1) * rFact δ (s + 1 - B) * rFact δ (P + 1 - s)
    * rFact δ (s - α) * rFact δ (s - A) * rFact δ (s - C) * rFact δ (Q - s) * rFact δ (S - s))
    * (-(zInt δ (P + 1 - s) * zInt δ (s + 1 - B)) * i3
      - zInt δ (s - A) * zInt δ (s + 1 - B) * i1 + zInt δ (Q - s) * zInt δ (P + 1 - s) * i2)

end MathlibExt.QuantumSixJ
