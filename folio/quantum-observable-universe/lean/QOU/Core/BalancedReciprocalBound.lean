import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# `QOU.Core.BalancedReciprocalBound` — how far a `q`-integer is from its classical value

Let `x = q - 2 + q⁻¹`. The balanced `q`-integers satisfy `a₀ = 0`, `a₁ = 1`,
`a_{n+2} = (2 + x) a_{n+1} - a_n`. This file proves, with no real numbers:

* `seq_eq` (any commutative ring): `a_n = n + x ∑_{k<n} (n - k) a_k`, an exact remainder;
* `seq_upper`, `seq_lower` (ordered commutative ring, `x ≥ 0`):
  `n (n² - 1) x ≤ 6 (a_n - n) ≤ (n² - 1) x a_n`.

Divided by `6 n a_n` the second line reads
`x (n² - 1)/(6 [n]) ≤ 1/n - 1/[n] ≤ x (n² - 1)/(6 n)`: both sides have the exact leading coefficient, so the
constant `1/6` cannot be improved.
-/

namespace QOU.Core.BalancedReciprocalBound

open Finset

/-- The Chebyshev recursion of the balanced `q`-integers, in `x = q - 2 + q⁻¹`. -/
def seq {R : Type*} [CommRing R] (x : R) : ℕ → R
  | 0 => 0
  | 1 => 1
  | n + 2 => (2 + x) * seq x (n + 1) - seq x n

section Ring

variable {R : Type*} [CommRing R] (x : R)

theorem seq_succ_sub (n : ℕ) :
    seq x (n + 1) - seq x n = 1 + x * ∑ k ∈ range (n + 1), seq x k := by
  induction n with
  | zero => simp [seq]
  | succ n ih =>
    rw [sum_range_succ, seq]
    linear_combination ih

/-- **Exact remainder.** `a_n = n + x ∑_{k<n} (n - k) a_k`. -/
theorem seq_eq (n : ℕ) :
    seq x n = n + x * ∑ k ∈ range n, ((n : R) - k) * seq x k := by
  induction n with
  | zero => simp [seq]
  | succ n ih =>
    have h := seq_succ_sub x n
    have e : ∑ k ∈ range (n + 1), (((n + 1 : ℕ) : R) - k) * seq x k =
        ∑ k ∈ range n, ((n : R) - k) * seq x k + ∑ k ∈ range (n + 1), seq x k := by
      rw [sum_range_succ, sum_range_succ (f := fun k => seq x k), ← add_assoc, ← sum_add_distrib]
      push_cast
      congr 1
      · exact sum_congr rfl fun k _ => by ring
      · ring
    rw [e]; push_cast
    linear_combination h + ih

/-- `6 ∑_{k<n} (n - k) k = n (n² - 1)`. -/
theorem six_sum (n : ℕ) :
    6 * ∑ k ∈ range n, ((n : R) - k) * k = n * ((n : R) ^ 2 - 1) := by
  have h1 : ∀ m : ℕ, 2 * ∑ k ∈ range m, (k : R) = m * ((m : R) - 1) := by
    intro m
    induction m with
    | zero => simp
    | succ m ih => rw [sum_range_succ]; push_cast; linear_combination ih
  induction n with
  | zero => simp
  | succ n ih =>
    have e : ∑ k ∈ range (n + 1), (((n + 1 : ℕ) : R) - k) * k =
        ∑ k ∈ range n, ((n : R) - k) * k + ∑ k ∈ range (n + 1), (k : R) := by
      rw [sum_range_succ, sum_range_succ (f := fun k => (k : R)), ← add_assoc, ← sum_add_distrib]
      push_cast
      congr 1
      · exact sum_congr rfl fun k _ => by ring
      · ring
    have h := h1 (n + 1)
    rw [e]; push_cast at h ⊢
    linear_combination ih + 3 * h

/-- The sequence is the balanced `q`-integer: `qⁿ a_{n+1} = ∑_{k ≤ n} q^{2k}` when `q x = (q - 1)²`. -/
theorem pow_mul_seq_succ {q x : R} (hx : q * x = (q - 1) ^ 2) (n : ℕ) :
    q ^ n * seq x (n + 1) = ∑ k ∈ range (n + 1), (q ^ 2) ^ k := by
  induction n using Nat.twoStepInduction with
  | zero => simp [seq]
  | one => simp only [seq, sum_range_succ, sum_range_zero]; linear_combination hx
  | more n ih1 ih2 =>
    rw [seq, sum_range_succ, ← ih2]
    have h2 := ih2
    rw [sum_range_succ, ← ih1] at h2
    linear_combination q ^ (n + 1) * seq x (n + 2) * hx + q ^ 2 * h2

end Ring

section Ordered

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] {x : R}

theorem natCast_le_seq (hx : 0 ≤ x) (n : ℕ) : (n : R) ≤ seq x n := by
  induction n using Nat.strong_induction_on with
  | _ n ih =>
    rw [seq_eq]
    refine le_add_of_nonneg_right (mul_nonneg hx (sum_nonneg fun k hk => ?_))
    have hk := mem_range.1 hk
    exact mul_nonneg (sub_nonneg.2 (Nat.cast_le.2 hk.le)) ((Nat.cast_nonneg k).trans (ih k hk))

theorem seq_nonneg (hx : 0 ≤ x) (n : ℕ) : 0 ≤ seq x n :=
  (Nat.cast_nonneg n).trans (natCast_le_seq hx n)

/-- `a_n / n` increases: `(n + 1) a_n ≤ n a_{n+1}`. -/
theorem succ_mul_seq_le (hx : 0 ≤ x) (n : ℕ) : ((n : R) + 1) * seq x n ≤ n * seq x (n + 1) := by
  induction n with
  | zero => simp [seq]
  | succ n ih =>
    have h : 0 ≤ ((n : R) + 1) * (x * seq x (n + 1)) := by
      have := seq_nonneg hx (n + 1)
      positivity
    rw [seq]; push_cast
    linarith

/-- `n a_k ≤ k a_n` for `k ≤ n`. -/
theorem mul_seq_le (hx : 0 ≤ x) {k n : ℕ} (hkn : k ≤ n) : (n : R) * seq x k ≤ k * seq x n := by
  induction hkn with
  | refl => exact le_rfl
  | @step n hkn ih =>
    rcases Nat.eq_zero_or_pos n with rfl | hn
    · obtain rfl : k = 0 := Nat.le_zero.1 hkn
      simp [seq]
    · have hn' : (0 : R) < n := Nat.cast_pos.2 hn
      have h1 := succ_mul_seq_le hx n
      have h2 : ((n : R) + 1) * (n * seq x k) ≤ (n + 1) * (k * seq x n) :=
        mul_le_mul_of_nonneg_left ih (by positivity)
      have h3 : (k : R) * ((n + 1) * seq x n) ≤ k * (n * seq x (n + 1)) :=
        mul_le_mul_of_nonneg_left h1 (Nat.cast_nonneg k)
      refine le_of_mul_le_mul_left ?_ hn'
      push_cast
      linarith

/-- **Lower bound**, with the exact leading coefficient. -/
theorem seq_lower (hx : 0 ≤ x) (n : ℕ) : n * ((n : R) ^ 2 - 1) * x ≤ 6 * (seq x n - n) := by
  have h : ∑ k ∈ range n, ((n : R) - k) * k ≤ ∑ k ∈ range n, ((n : R) - k) * seq x k :=
    sum_le_sum fun k hk => mul_le_mul_of_nonneg_left (natCast_le_seq hx k)
      (sub_nonneg.2 (Nat.cast_le.2 (mem_range.1 hk).le))
  have h2 := mul_le_mul_of_nonneg_left h hx
  have h3 := six_sum (R := R) n
  have h4 := seq_eq x n
  have h5 : n * ((n : R) ^ 2 - 1) * x = 6 * (x * ∑ k ∈ range n, ((n : R) - k) * k) := by
    rw [← h3]; ring
  linarith

/-- **Upper bound**, with the exact leading coefficient. -/
theorem seq_upper (hx : 0 ≤ x) (n : ℕ) : 6 * (seq x n - n) ≤ ((n : R) ^ 2 - 1) * x * seq x n := by
  rcases Nat.eq_zero_or_pos n with rfl | hn
  · simp [seq]
  have hn' : (0 : R) < n := Nat.cast_pos.2 hn
  have h : n * ∑ k ∈ range n, ((n : R) - k) * seq x k ≤
      seq x n * ∑ k ∈ range n, ((n : R) - k) * k := by
    rw [mul_sum, mul_sum]
    refine sum_le_sum fun k hk => ?_
    have hk := mem_range.1 hk
    have := mul_le_mul_of_nonneg_left (mul_seq_le hx hk.le)
      (sub_nonneg.2 (Nat.cast_le (α := R).2 hk.le))
    linarith
  have h2 := mul_le_mul_of_nonneg_left h hx
  have h3 := six_sum (R := R) n
  have h4 := seq_eq x n
  refine le_of_mul_le_mul_left ?_ hn'
  have h5 : (n : R) * (((n : R) ^ 2 - 1) * x * seq x n) =
      6 * (x * (seq x n * ∑ k ∈ range n, ((n : R) - k) * k)) := by
    linear_combination -(x * seq x n) * h3
  have h6 : (n : R) * (6 * (seq x n - n)) =
      6 * (x * (n * ∑ k ∈ range n, ((n : R) - k) * seq x k)) := by
    linear_combination 6 * (n : R) * h4
  linarith

end Ordered

end QOU.Core.BalancedReciprocalBound
