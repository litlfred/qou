import Mathlib.Algebra.Ring.Basic
import Mathlib.Algebra.Ring.Regular
import Mathlib.Data.Nat.Choose.Sum
import Mathlib.RingTheory.Nilpotent.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# The interaction part of the main term

Audit: `docs/audits/2026-12-27-frame-coaction-many-strands.md`.

The main term takes the value `f n = qⁿ⁺¹ + pⁿ⁺¹ - q - p` on total spin `n/2`, with `q p = 1` and
the free scale set to `1`. The interaction of parts is the value on the whole minus the values on
the parts. Write `d = q + p` for the loop value, so `d - 2` vanishes at `q = 1`.
-/

set_option autoImplicit false

namespace QOU.QuantumGroup.PairInteraction

variable {R : Type*} [CommRing R]

/-- Value of the main term on total spin `n/2`. -/
def f (q p : R) (n : ℕ) : R := q ^ (n + 1) + p ^ (n + 1) - q - p

/-- Two strands in the triplet. -/
theorem pair_triplet {q p : R} (h : q * p = 1) :
    f q p 2 - 2 * f q p 1 = (q + p - 2) * ((q + p) ^ 2 - 2) := by
  unfold f; linear_combination (4 - 3 * (q + p)) * h

/-- Two strands in the singlet. -/
theorem pair_singlet {q p : R} (h : q * p = 1) :
    f q p 0 - 2 * f q p 1 = -2 * (q + p - 2) * (q + p + 1) := by
  unfold f; linear_combination 4 * h

/-- Three strands of top spin: what is left after the pair terms. It is not zero, so the main
term is not a sum over pairs; it is of second order in `d - 2`. -/
theorem triple_top {q p : R} (h : q * p = 1) :
    f q p 3 - 3 * f q p 1 - 3 * (f q p 2 - 2 * f q p 1) =
      (q + p - 2) ^ 2 * ((q + p) ^ 2 + (q + p) - 1) := by
  have h2 : q ^ 2 * p ^ 2 = 1 := by linear_combination (q * p + 1) * h
  unfold f; linear_combination (-4 * (q ^ 2 + p ^ 2) + 9 * (q + p) + 2) * h - 6 * h2

theorem alt_sum (x : R) (k : ℕ) :
    ∑ j ∈ Finset.range (k + 1), (-1) ^ (k - j) * (k.choose j : R) * x ^ j = (x - 1) ^ k := by
  rw [sub_eq_add_neg, add_pow]
  exact Finset.sum_congr rfl fun j _ => by ring

/-- The `k`-strand term on top spin. -/
theorem top_term (q p : R) {k : ℕ} (hk : k ≠ 0) :
    ∑ j ∈ Finset.range (k + 1), (-1) ^ (k - j) * (k.choose j : R) * f q p j =
      q * (q - 1) ^ k + p * (p - 1) ^ k := by
  have h1 := alt_sum (1 : R) k
  rw [sub_self, zero_pow hk] at h1
  rw [← alt_sum q, ← alt_sum p, ← sub_zero (q * _ + p * _), ← mul_zero (q + p), ← h1]
  simp only [Finset.mul_sum, ← Finset.sum_add_distrib, ← Finset.sum_sub_distrib]
  exact Finset.sum_congr rfl fun j _ => by unfold f; ring

theorem top_even {q p : R} (h : q * p = 1) (m : ℕ) :
    q * (q - 1) ^ (2 * m) + p * (p - 1) ^ (2 * m) =
      (q + p - 2) ^ m * (q ^ (m + 1) + p ^ (m + 1)) := by
  have hq : (q - 1) ^ 2 = q * (q + p - 2) := by linear_combination -h
  have hp : (p - 1) ^ 2 = p * (q + p - 2) := by linear_combination -h
  rw [pow_mul, pow_mul, hq, hp, mul_pow, mul_pow]; ring

/-- The odd bracket is divisible by `d - 2`. -/
theorem odd_dvd {q p : R} (h : q * p = 1) (n : ℕ) :
    (q + p - 2) ∣ q ^ n * (q - 1) + p ^ n * (p - 1) ∧
      (q + p - 2) ∣ q ^ (n + 1) * (q - 1) + p ^ (n + 1) * (p - 1) := by
  induction n with
  | zero => exact ⟨⟨1, by ring⟩, ⟨q + p + 1, by linear_combination -2 * h⟩⟩
  | succ n ih =>
      refine ⟨ih.2, ?_⟩
      have e : q ^ (n + 1 + 1) * (q - 1) + p ^ (n + 1 + 1) * (p - 1) =
          (q + p) * (q ^ (n + 1) * (q - 1) + p ^ (n + 1) * (p - 1)) -
            (q ^ n * (q - 1) + p ^ n * (p - 1)) := by
        linear_combination -(q ^ n * (q - 1) + p ^ n * (p - 1)) * h
      rw [e]; exact dvd_sub (ih.2.mul_left _) ih.1

/-- The `k`-strand term on top spin for odd `k = 2 m + 1`. -/
theorem top_odd {q p : R} (h : q * p = 1) (m : ℕ) :
    q * (q - 1) ^ (2 * m + 1) + p * (p - 1) ^ (2 * m + 1) =
      (q + p - 2) ^ m * (q ^ (m + 1) * (q - 1) + p ^ (m + 1) * (p - 1)) := by
  have hq : (q - 1) ^ 2 = q * (q + p - 2) := by linear_combination -h
  have hp : (p - 1) ^ 2 = p * (q + p - 2) := by linear_combination -h
  have e (x : R) : (x - 1) ^ (2 * m + 1) = ((x - 1) ^ 2) ^ m * (x - 1) := by
    rw [← pow_mul, ← pow_succ]
  rw [e, e, hq, hp, mul_pow, mul_pow]; ring

/-- For odd `k = 2 m + 1` the term is divisible by `(d - 2) ^ (m + 1)`. -/
theorem top_odd_dvd {q p : R} (h : q * p = 1) (m : ℕ) :
    (q + p - 2) ^ (m + 1) ∣
      q * (q - 1) ^ (2 * m + 1) + p * (p - 1) ^ (2 * m + 1) := by
  rw [top_odd h, pow_succ]
  exact mul_dvd_mul_left _ (odd_dvd h m).2

/-- The `k`-strand term on top spin in one product. -/
theorem top_product {q p : R} (h : q * p = 1) (k : ℕ) :
    q ^ (k + 1) * (q * (q - 1) ^ k + p * (p - 1) ^ k) =
      (q - 1) ^ k * (q ^ (k + 2) + (-1) ^ k) := by
  have e : q ^ k * (p - 1) ^ k = (-1) ^ k * (q - 1) ^ k := by
    rw [← mul_pow, ← mul_pow]
    congr 1
    linear_combination h
  linear_combination q * p * e + (-1) ^ k * (q - 1) ^ k * h

/-- Over a domain, the `k`-strand term on top spin vanishes only at `q = 1` or `q ^ (k + 2) = ±1`. -/
theorem top_term_eq_zero_iff [IsDomain R] {q p : R} (h : q * p = 1) {k : ℕ} (hk : k ≠ 0) :
    q * (q - 1) ^ k + p * (p - 1) ^ k = 0 ↔ q = 1 ∨ q ^ (k + 2) = -(-1) ^ k := by
  have hq : q ^ (k + 1) ≠ 0 := pow_ne_zero _ (left_ne_zero_of_mul (h ▸ one_ne_zero))
  have h0 : q * (q - 1) ^ k + p * (p - 1) ^ k = 0 ↔
      q ^ (k + 1) * (q * (q - 1) ^ k + p * (p - 1) ^ k) = 0 := by simp [hq]
  rw [h0, top_product h, mul_eq_zero, pow_eq_zero_iff hk, sub_eq_zero, ← eq_neg_iff_add_eq_zero]

end QOU.QuantumGroup.PairInteraction
