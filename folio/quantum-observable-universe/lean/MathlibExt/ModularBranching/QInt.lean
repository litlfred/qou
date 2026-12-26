import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Algebra.Ring.GeomSum
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# Quantum integers with a unit parameter

`qInt q u c` is the quantum integer `[c]_q = (q ^ c - 1) / (q - 1)` for an integer `c`, written
without a denominator: `1 + q + ⋯ + q ^ (c - 1)` for `c ≥ 0` and `-(u + ⋯ + u ^ (-c))` for `c < 0`,
where `u q = 1`. It is defined over every commutative ring.
-/

set_option autoImplicit false

namespace ModularBranching

variable {R : Type*} [CommRing R]

/-- The quantum integer `[c]_q`, with `u` the inverse of `q`. -/
def qInt (q u : R) : ℤ → R
  | Int.ofNat m => ∑ i ∈ Finset.range m, q ^ i
  | Int.negSucc m => -∑ i ∈ Finset.range (m + 1), u ^ (i + 1)

variable {q u : R}

theorem qInt_natCast (m : ℕ) : qInt q u m = ∑ i ∈ Finset.range m, q ^ i := rfl

@[simp] theorem qInt_zero : qInt q u 0 = 0 := by
  show ∑ i ∈ Finset.range 0, q ^ i = 0
  simp

theorem qInt_add_one (hu : u * q = 1) : ∀ c : ℤ, qInt q u (c + 1) = 1 + q * qInt q u c
  | Int.ofNat m => by
    show ∑ i ∈ Finset.range (m + 1), q ^ i = 1 + q * ∑ i ∈ Finset.range m, q ^ i
    rw [Finset.sum_range_succ', Finset.mul_sum, pow_zero, add_comm]
    simp only [pow_succ']
  | Int.negSucc 0 => by
    show qInt q u 0 = 1 + q * -∑ i ∈ Finset.range 1, u ^ (i + 1)
    rw [qInt_zero]
    simp only [Finset.range_one, Finset.sum_singleton, zero_add, pow_one]
    linear_combination hu
  | Int.negSucc (m + 1) => by
    show -∑ i ∈ Finset.range (m + 1), u ^ (i + 1)
      = 1 + q * -∑ i ∈ Finset.range (m + 1 + 1), u ^ (i + 1)
    have h : q * ∑ i ∈ Finset.range (m + 1 + 1), u ^ (i + 1)
        = 1 + ∑ i ∈ Finset.range (m + 1), u ^ (i + 1) := by
      rw [Finset.mul_sum, Finset.sum_range_succ', add_comm]
      refine congrArg₂ _ (by rw [zero_add, pow_one, mul_comm, hu])
        (Finset.sum_congr rfl fun i _ => ?_)
      rw [pow_succ' u (i + 1), ← mul_assoc, mul_comm q u, hu, one_mul]
    linear_combination h

/-- `[b + m] = [m] + q ^ m [b]`. -/
theorem qInt_natCast_add (hu : u * q = 1) (b : ℤ) (m : ℕ) :
    qInt q u (b + m) = qInt q u m + q ^ m * qInt q u b := by
  induction m with
  | zero => simp
  | succ m ih =>
    rw [Nat.cast_succ, ← add_assoc, qInt_add_one hu, qInt_add_one hu, ih]
    ring

theorem one_add_mul_qInt_natCast (hu : u * q = 1) (m : ℕ) :
    1 + (q - 1) * qInt q u (m : ℤ) = q ^ m := by
  induction m with
  | zero => simp
  | succ m ih => rw [Nat.cast_succ, qInt_add_one hu, pow_succ']; linear_combination q * ih

/-- `1 + (q - 1) [b]`, which is `q ^ b`, is a unit. -/
theorem isUnit_one_add_mul_qInt (hu : u * q = 1) (b : ℤ) : IsUnit (1 + (q - 1) * qInt q u b) := by
  have hqu : IsUnit q := ⟨⟨q, u, by rw [mul_comm, hu], hu⟩, rfl⟩
  obtain ⟨m, hm⟩ : ∃ m : ℕ, 0 ≤ b + m := ⟨b.natAbs, by omega⟩
  have h1 := qInt_natCast_add hu b m
  obtain ⟨a, ha⟩ := Int.eq_ofNat_of_zero_le hm
  have h2 : q ^ m * (1 + (q - 1) * qInt q u b) = q ^ a := by
    rw [← one_add_mul_qInt_natCast hu a, ← ha, h1]
    linear_combination -one_add_mul_qInt_natCast hu m
  exact isUnit_of_mul_isUnit_right (h2 ▸ hqu.pow a)

/-- Two quantum integers agree exactly when the one of the difference is `0`. -/
theorem qInt_eq_iff (hu : u * q = 1) (b : ℤ) (m : ℕ) :
    qInt q u (b + m) = qInt q u b ↔ qInt q u m = 0 := by
  have h2 : qInt q u (b + m) - qInt q u b = (1 + (q - 1) * qInt q u b) * qInt q u m := by
    rw [qInt_natCast_add hu b m, ← one_add_mul_qInt_natCast hu m]; ring
  rw [← sub_eq_zero, h2, (isUnit_one_add_mul_qInt hu b).mul_right_eq_zero]

end ModularBranching
