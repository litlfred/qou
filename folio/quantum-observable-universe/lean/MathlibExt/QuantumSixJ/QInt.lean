/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.RingTheory.Polynomial.Chebyshev
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-!
# Quantum integers in the loop variable `δ = q + q⁻¹`

Carrier module of the quantum `6j` infrastructure (`MathlibExt.QuantumSixJ`).  Everything here is
division-free and lives over an arbitrary commutative ring `R` with a chosen element `δ : R`; no
`q`, no inverse of `q`, no field.

## Main definitions

* `qInt δ n`: the balanced quantum integer `[n]` as a polynomial in `δ`, by the three-term recursion
  `[0] = 0`, `[1] = 1`, `[n + 2] = δ [n + 1] - [n]`.
* `qFact δ n`: the quantum factorial `[n]! = [1] [2] ⋯ [n]`.
* `qBinom δ a b`: the quantum binomial `[a + b]! / ([a]! [b]!)`, defined **without division** by the
  Pascal rule `qBinom (a + 1) (b + 1) = [b + 2] qBinom a (b + 1) - [a] qBinom (a + 1) b`.
* `qTriangle δ m n p`: the cleared triangle coefficient, a pair (numerator, denominator).

## Main results

* `qInt_add_succ`: the addition formula `[m + n + 1] = [m + 1] [n + 1] - [m] [n]`.
* `qInt_shift_mul_sub`: `[m + k] [n + k] - [m] [n] = [k] [m + n + k]`.
* `qInt_two_sq`: `[2] ^ 2 = [3] + 1`, the identity behind the spin-`1/2` recoupling weights.
* `qBinom_mul_qFact`: `qBinom a b * [a]! * [b]! = [a + b]!`, so `qBinom` is the quantum binomial
  wherever the factorials are regular.
* `sub_mul_qInt`: for `q * q' = 1`, `(q - q') * [n] = q ^ n - q' ^ n` at `δ = q + q'`.
* `qInt_succ_eq_aeval_chebyshevS`: `[n + 1]` is Mathlib's rescaled Chebyshev polynomial
  `Polynomial.Chebyshev.S ℤ n` evaluated at `δ`.

## References

* [kauffmanlins1994] L. H. Kauffman, S. L. Lins, *Temperley–Lieb Recoupling Theory and Invariants
  of 3-Manifolds*, Annals of Mathematics Studies 134, Princeton 1994, Ch. 3, Ch. 9.
* [kirillovreshetikhin1989] A. N. Kirillov, N. Yu. Reshetikhin, *Representations of the algebra
  `U_q(sl(2))`, `q`-orthogonal polynomials and invariants of links*, 1989, §1.
-/

set_option autoImplicit false

namespace MathlibExt.QuantumSixJ

open Finset

variable {R : Type*} [CommRing R]

/-! ## Quantum integers -/

/-- The quantum integer `[n]` as a polynomial in the loop variable `δ`: `[0] = 0`, `[1] = 1`,
`[n + 2] = δ [n + 1] - [n]`.  At `δ = q + q⁻¹` this is `(q ^ n - q ^ (-n)) / (q - q⁻¹)`
(`sub_mul_qInt`). -/
def qInt (δ : R) : ℕ → R
  | 0 => 0
  | 1 => 1
  | n + 2 => δ * qInt δ (n + 1) - qInt δ n

@[simp] theorem qInt_zero (δ : R) : qInt δ 0 = 0 := rfl

@[simp] theorem qInt_one (δ : R) : qInt δ 1 = 1 := rfl

theorem qInt_add_two (δ : R) (n : ℕ) : qInt δ (n + 2) = δ * qInt δ (n + 1) - qInt δ n := rfl

@[simp] theorem qInt_two (δ : R) : qInt δ 2 = δ := by simp [qInt_add_two]

theorem qInt_three (δ : R) : qInt δ 3 = δ ^ 2 - 1 := by
  rw [qInt_add_two, qInt_two, qInt_one]; ring

theorem qInt_four (δ : R) : qInt δ 4 = δ * (δ ^ 2 - 2) := by
  rw [qInt_add_two, qInt_three, qInt_two]; ring

/-- `[2] ^ 2 = [3] + 1`: the two squared recoupling weights of three spin-`1/2` strands,
`1 / [2] ^ 2` and `[3] / [2] ^ 2`, add up to one. -/
theorem qInt_two_sq (δ : R) : qInt δ 2 ^ 2 = qInt δ 3 + 1 := by
  rw [qInt_three, qInt_two]; ring

/-- Ring homomorphisms commute with quantum integers. -/
theorem map_qInt {S : Type*} [CommRing S] (f : R →+* S) (δ : R) :
    ∀ n, f (qInt δ n) = qInt (f δ) n
  | 0 => by simp
  | 1 => by simp
  | n + 2 => by
    rw [qInt_add_two, qInt_add_two, map_sub, map_mul, map_qInt f δ (n + 1), map_qInt f δ n]

/-- **Addition formula.**  `[m + n + 1] = [m + 1] [n + 1] - [m] [n]`. -/
theorem qInt_add_succ (δ : R) (m : ℕ) :
    ∀ n, qInt δ (m + n + 1) = qInt δ (m + 1) * qInt δ (n + 1) - qInt δ m * qInt δ n
  | 0 => by simp
  | 1 => by
    change qInt δ (m + 2) = _
    rw [qInt_add_two]; simp; ring
  | n + 2 => by
    have h1 := qInt_add_succ δ m (n + 1)
    have h0 := qInt_add_succ δ m n
    have e3 : qInt δ (m + (n + 2) + 1) = δ * qInt δ (m + (n + 1) + 1) - qInt δ (m + n + 1) :=
      qInt_add_two δ (m + n + 1)
    have e2 : qInt δ (n + 2 + 1) = δ * qInt δ (n + 1 + 1) - qInt δ (n + 1) := qInt_add_two δ (n + 1)
    have e1 : qInt δ (n + 2) = δ * qInt δ (n + 1) - qInt δ n := qInt_add_two δ n
    rw [e3, h1, h0, e2, e1]; ring

/-- `[k + 1] [n + k] - [k] [n + k + 1] = [n]`. -/
theorem qInt_succ_mul_sub (δ : R) (n : ℕ) :
    ∀ k, qInt δ (k + 1) * qInt δ (n + k) - qInt δ k * qInt δ (n + k + 1) = qInt δ n
  | 0 => by simp
  | k + 1 => by
    have ih := qInt_succ_mul_sub δ n k
    have e1 : qInt δ (k + 1 + 1) = δ * qInt δ (k + 1) - qInt δ k := qInt_add_two δ k
    have e2 : qInt δ (n + (k + 1) + 1) = δ * qInt δ (n + k + 1) - qInt δ (n + k) :=
      qInt_add_two δ (n + k)
    have e3 : qInt δ (n + (k + 1)) = qInt δ (n + k + 1) := rfl
    rw [e1, e2, e3]; linear_combination ih

/-- **Shifted product formula.**  `[m + k] [n + k] - [m] [n] = [k] [m + n + k]`.  At `k = 1` this is
the addition formula; at `m = n` it is the Cassini-type identity `[n + k] ^ 2 - [n] ^ 2 =
[k] [2 n + k]`. -/
theorem qInt_shift_mul_sub (δ : R) (n k : ℕ) :
    ∀ m, qInt δ (m + k) * qInt δ (n + k) - qInt δ m * qInt δ n = qInt δ k * qInt δ (m + n + k)
  | 0 => by simp
  | 1 => by
    have h := qInt_succ_mul_sub δ n k
    have e1 : qInt δ (1 + k) = qInt δ (k + 1) := by rw [Nat.add_comm]
    have e2 : qInt δ (1 + n + k) = qInt δ (n + k + 1) := by
      rw [Nat.add_comm 1 n, Nat.add_right_comm]
    rw [e1, e2]; simp only [qInt_one]; linear_combination h
  | m + 2 => by
    have h1 := qInt_shift_mul_sub δ n k (m + 1)
    have h0 := qInt_shift_mul_sub δ n k m
    have e1 : qInt δ (m + 2 + k) = δ * qInt δ (m + 1 + k) - qInt δ (m + k) := by
      rw [show m + 2 + k = (m + k) + 2 by omega, show m + 1 + k = (m + k) + 1 by omega]
      exact qInt_add_two δ (m + k)
    have e2 : qInt δ (m + 2 + n + k) = δ * qInt δ (m + 1 + n + k) - qInt δ (m + n + k) := by
      rw [show m + 2 + n + k = (m + n + k) + 2 by omega,
        show m + 1 + n + k = (m + n + k) + 1 by omega]
      exact qInt_add_two δ (m + n + k)
    have e3 : qInt δ (m + 2) = δ * qInt δ (m + 1) - qInt δ m := qInt_add_two δ m
    rw [e1, e2, e3]; linear_combination δ * h1 - h0

/-- **Cassini identity.**  `[n + 1] ^ 2 - [n] [n + 2] = 1`. -/
theorem qInt_cassini (δ : R) (n : ℕ) : qInt δ (n + 1) ^ 2 - qInt δ n * qInt δ (n + 2) = 1 := by
  have h := qInt_succ_mul_sub δ 1 n
  have e : qInt δ (1 + n) = qInt δ (n + 1) := by rw [Nat.add_comm]
  have e' : qInt δ (1 + n + 1) = qInt δ (n + 2) := by rw [Nat.add_comm 1 n]
  rw [e, e', qInt_one] at h
  linear_combination h

/-- At `δ = q + q'` with `q q' = 1`: `(q - q') [n] = q ^ n - q' ^ n`.  This is the quotient formula
`[n] = (q ^ n - q ^ (-n)) / (q - q⁻¹)` with the denominator cleared. -/
theorem sub_mul_qInt (q q' : R) (h : q * q' = 1) :
    ∀ n, (q - q') * qInt (q + q') n = q ^ n - q' ^ n
  | 0 => by simp
  | 1 => by simp
  | n + 2 => by
    have h1 := sub_mul_qInt q q' h (n + 1)
    have h0 := sub_mul_qInt q q' h n
    rw [qInt_add_two]
    linear_combination (q + q') * h1 - h0 + (q ^ n - q' ^ n) * h

/-- At `δ = q + q'` with `q q' = 1`, `[n]` is the balanced geometric sum
`∑_{j < n} q ^ (n - 1 - j) q' ^ j`. -/
theorem qInt_eq_sum (q q' : R) (h : q * q' = 1) :
    ∀ n, qInt (q + q') n = ∑ j ∈ range n, q ^ (n - 1 - j) * q' ^ j
  | 0 => by simp
  | 1 => by simp
  | n + 2 => by
    have h1 := qInt_eq_sum q q' h (n + 1)
    have h0 := qInt_eq_sum q q' h n
    have key : ∀ N : ℕ, (∑ j ∈ range (N + 1), q ^ (N + 1 - 1 - j) * q' ^ j)
        = q * (∑ j ∈ range N, q ^ (N - 1 - j) * q' ^ j) + q' ^ N := by
      intro N
      rw [sum_range_succ, mul_sum]
      congr 1
      · refine sum_congr rfl fun j hj => ?_
        have hj' : j < N := mem_range.mp hj
        rw [show N + 1 - 1 - j = (N - 1 - j) + 1 by omega]; ring
      · simp
    have key' : ∀ N : ℕ, q' * (∑ j ∈ range (N + 1), q ^ (N + 1 - 1 - j) * q' ^ j)
        = (∑ j ∈ range N, q ^ (N - 1 - j) * q' ^ j) + q' ^ (N + 1) := by
      intro N
      rw [key N]
      linear_combination (∑ j ∈ range N, q ^ (N - 1 - j) * q' ^ j) * h
    rw [qInt_add_two, h1, h0, key (n + 1), key n]
    have k' := key' n
    rw [key n] at k'
    linear_combination k'

/-- `[n + 1]` is the rescaled Chebyshev polynomial of the second kind `S_n` evaluated at `δ`. -/
theorem qInt_succ_eq_aeval_chebyshevS (δ : R) :
    ∀ n : ℕ, qInt δ (n + 1) = Polynomial.aeval δ (Polynomial.Chebyshev.S ℤ (n : ℤ))
  | 0 => by simp
  | 1 => by simp
  | n + 2 => by
    have h1 := qInt_succ_eq_aeval_chebyshevS δ (n + 1)
    have h0 := qInt_succ_eq_aeval_chebyshevS δ n
    have e : ((n + 2 : ℕ) : ℤ) = (n : ℤ) + 2 := by push_cast; ring
    have e1 : (((n + 1 : ℕ) : ℤ)) = (n : ℤ) + 1 := by push_cast; ring
    rw [e, Polynomial.Chebyshev.S_add_two, map_sub, map_mul, Polynomial.aeval_X, ← e1, ← h1, ← h0]
    exact qInt_add_two δ (n + 1)

/-! ## Quantum factorials -/

/-- The quantum factorial `[n]! = [1] [2] ⋯ [n]`. -/
def qFact (δ : R) (n : ℕ) : R := ∏ i ∈ range n, qInt δ (i + 1)

@[simp] theorem qFact_zero (δ : R) : qFact δ 0 = 1 := by simp [qFact]

theorem qFact_succ (δ : R) (n : ℕ) : qFact δ (n + 1) = qFact δ n * qInt δ (n + 1) := by
  simp [qFact, prod_range_succ]

@[simp] theorem qFact_one (δ : R) : qFact δ 1 = 1 := by simp [qFact_succ]

@[simp] theorem qFact_two (δ : R) : qFact δ 2 = δ := by simp [qFact_succ]

theorem qFact_three (δ : R) : qFact δ 3 = δ * (δ ^ 2 - 1) := by
  rw [qFact_succ, qFact_two, qInt_three]

theorem map_qFact {S : Type*} [CommRing S] (f : R →+* S) (δ : R) (n : ℕ) :
    f (qFact δ n) = qFact (f δ) n := by
  simp [qFact, map_prod, map_qInt]

/-- `[n]!` divides `[n + k]!`: `[n + k]! = [n]! * ∏_{i < k} [n + i + 1]`. -/
theorem qFact_add (δ : R) (n k : ℕ) :
    qFact δ (n + k) = qFact δ n * ∏ i ∈ range k, qInt δ (n + i + 1) := by
  simp only [qFact, prod_range_add]

/-- A quantum factorial is a unit as soon as its last factor's predecessors are: if every `[i]`
with `1 ≤ i ≤ n` is a unit then `[n]!` is a unit. -/
theorem isUnit_qFact (δ : R) (n : ℕ) (h : ∀ i, 1 ≤ i → i ≤ n → IsUnit (qInt δ i)) :
    IsUnit (qFact δ n) := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [qFact_succ]
    exact (ih fun i h1 hi => h i h1 (Nat.le_succ_of_le hi)).mul (h (n + 1) (Nat.succ_pos n) le_rfl)

/-! ## Quantum binomials, without division -/

/-- The quantum binomial `[a + b]! / ([a]! [b]!)` as a polynomial in `δ`, defined without division
by the Pascal rule `qBinom (a + 1) (b + 1) = [b + 2] qBinom a (b + 1) - [a] qBinom (a + 1) b`.
See `qBinom_mul_qFact`. -/
def qBinom (δ : R) : ℕ → ℕ → R
  | 0, _ => 1
  | _ + 1, 0 => 1
  | a + 1, b + 1 => qInt δ (b + 2) * qBinom δ a (b + 1) - qInt δ a * qBinom δ (a + 1) b

@[simp] theorem qBinom_zero_left (δ : R) (b : ℕ) : qBinom δ 0 b = 1 := by
  simp [qBinom]

@[simp] theorem qBinom_zero_right (δ : R) : ∀ a : ℕ, qBinom δ a 0 = 1
  | 0 => by simp
  | a + 1 => by simp [qBinom]

theorem qBinom_succ_succ (δ : R) (a b : ℕ) :
    qBinom δ (a + 1) (b + 1)
      = qInt δ (b + 2) * qBinom δ a (b + 1) - qInt δ a * qBinom δ (a + 1) b := by
  simp [qBinom]

/-- **The quantum binomial clears its denominators.**  `qBinom a b * [a]! * [b]! = [a + b]!`. -/
theorem qBinom_mul_qFact (δ : R) :
    ∀ a b : ℕ, qBinom δ a b * qFact δ a * qFact δ b = qFact δ (a + b)
  | 0, b => by simp
  | a + 1, 0 => by simp
  | a + 1, b + 1 => by
    have h1 := qBinom_mul_qFact δ a (b + 1)
    have h2 := qBinom_mul_qFact δ (a + 1) b
    have hadd : qInt δ (a + (b + 1) + 1)
        = qInt δ (a + 1) * qInt δ (b + 1 + 1) - qInt δ a * qInt δ (b + 1) :=
      qInt_add_succ δ a (b + 1)
    have e1 : qFact δ (a + 1 + (b + 1)) = qFact δ (a + (b + 1)) * qInt δ (a + (b + 1) + 1) := by
      rw [show a + 1 + (b + 1) = (a + (b + 1)) + 1 by omega]; exact qFact_succ δ _
    have e2 : qFact δ (a + 1 + b) = qFact δ (a + (b + 1)) := by
      rw [show a + 1 + b = a + (b + 1) by omega]
    rw [e2] at h2
    rw [qFact_succ δ b] at h1
    rw [qFact_succ δ a] at h2
    rw [qBinom_succ_succ, e1, hadd, qFact_succ δ a, qFact_succ δ b]
    linear_combination qInt δ (a + 1) * qInt δ (b + 1 + 1) * h1
      - qInt δ a * qInt δ (b + 1) * h2

theorem qBinom_one_left (δ : R) (b : ℕ) : qBinom δ 1 b = qInt δ (b + 1) := by
  cases b with
  | zero => simp
  | succ b => rw [qBinom_succ_succ]; simp

theorem map_qBinom {S : Type*} [CommRing S] (f : R →+* S) (δ : R) :
    ∀ a b : ℕ, f (qBinom δ a b) = qBinom (f δ) a b
  | 0, b => by simp
  | a + 1, 0 => by simp
  | a + 1, b + 1 => by
    rw [qBinom_succ_succ, qBinom_succ_succ, map_sub, map_mul, map_mul, map_qInt, map_qInt,
      map_qBinom f δ a (b + 1), map_qBinom f δ (a + 1) b]

/-- The quantum binomial is symmetric wherever the factorials are regular (not zero divisors). -/
theorem qBinom_symm_of_regular (δ : R) (a b : ℕ) (ha : IsRegular (qFact δ a))
    (hb : IsRegular (qFact δ b)) : qBinom δ a b = qBinom δ b a := by
  have h1 := qBinom_mul_qFact δ a b
  have h2 := qBinom_mul_qFact δ b a
  rw [Nat.add_comm b a] at h2
  apply (ha.mul hb).right
  show qBinom δ a b * (qFact δ a * qFact δ b) = qBinom δ b a * (qFact δ a * qFact δ b)
  linear_combination h1 - h2

/-! ## The triangle coefficient, cleared -/

/-- Numerator of the triangle coefficient of an admissible triple with internal strand counts
`m, n, p` (so the three colours are `m + n`, `n + p`, `p + m`): `[m]! [n]! [p]!`. -/
def qTriangleNum (δ : R) (m n p : ℕ) : R := qFact δ m * qFact δ n * qFact δ p

/-- Denominator of the triangle coefficient: `[m + n + p + 1]!`.  The triangle coefficient
`Δ(a, b, c) = [m]! [n]! [p]! / [m + n + p + 1]!` is the quotient `qTriangleNum / qTriangleDen`
wherever the denominator is a unit. -/
def qTriangleDen (δ : R) (m n p : ℕ) : R := qFact δ (m + n + p + 1)

theorem qTriangleNum_perm (δ : R) (m n p : ℕ) : qTriangleNum δ m n p = qTriangleNum δ n p m := by
  simp only [qTriangleNum]; ring

theorem qTriangleDen_perm (δ : R) (m n p : ℕ) : qTriangleDen δ m n p = qTriangleDen δ n p m := by
  simp only [qTriangleDen]
  rw [show m + n + p + 1 = n + p + m + 1 by omega]

end MathlibExt.QuantumSixJ
