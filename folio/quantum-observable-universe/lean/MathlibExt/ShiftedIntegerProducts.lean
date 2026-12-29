/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Data.Nat.Factorial.BigOperators
import Mathlib.Tactic

/-!
# Two products of shifted integers

The product of the shifts `j - k` for `j < k`, and a lower bound for the product of the distances
`|c - (m+1) + j|` for `j ≤ m`. They give the residues of `Γ` and the size of `Γ` between its poles.
-/

set_option autoImplicit false

namespace Finset

/-- `∏_{j<k} (j - k) = (-1)^k k!`. -/
theorem prod_range_neg_add {R : Type*} [CommRing R] (k : ℕ) :
    ∏ j ∈ Finset.range k, (-(k : R) + j) = (-1) ^ k * (k.factorial : R) := by
  have h : ∀ j ∈ Finset.range k, (-(k : R) + j) = -1 * (((k - 1 - j : ℕ) : R) + 1) := by
    intro j hj
    have hj := Finset.mem_range.1 hj
    have : ((k - 1 - j : ℕ) : R) = (k : R) - 1 - j := by
      rw [Nat.cast_sub (by omega), Nat.cast_sub (by omega)]; simp
    rw [this]; ring
  rw [Finset.prod_congr rfl h, Finset.prod_mul_distrib, Finset.prod_const, Finset.card_range,
    Finset.prod_range_reflect (fun j : ℕ => ((j : R) + 1)) k, ← Finset.prod_range_add_one_eq_factorial]
  push_cast; rfl

/-- Distance of `c - (m+1)`, `0 ≤ c < 1`, from the integers `0, -1, …, -m`: the product is at least
`(1 - c) m!`. -/
theorem one_sub_mul_factorial_le_prod_abs {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    {c : K} (hc1 : c < 1) (m : ℕ) :
    (1 - c) * m.factorial ≤ ∏ j ∈ Finset.range (m + 1), |c - (m + 1 : ℕ) + (j : K)| := by
  have h : ∀ j ∈ Finset.range (m + 1), |c - (m + 1 : ℕ) + (j : K)| = ((m + 1 - 1 - j : ℕ) : K) + 1 - c := by
    intro j hj
    have hj := Finset.mem_range.1 hj
    have h1 : ((m + 1 - 1 - j : ℕ) : K) = m - j := by
      rw [Nat.add_sub_cancel, Nat.cast_sub (by omega)]
    have h2 : (j : K) ≤ m := by exact_mod_cast Nat.lt_succ_iff.1 hj
    rw [h1, abs_of_neg (by push_cast; linarith)]; push_cast; ring
  rw [Finset.prod_congr rfl h, Finset.prod_range_reflect (fun j : ℕ => (j : K) + 1 - c) (m + 1),
    Finset.prod_range_succ', mul_comm, ← Finset.prod_range_add_one_eq_factorial]
  push_cast
  rw [zero_add]
  refine mul_le_mul_of_nonneg_right ?_ (by linarith)
  exact Finset.prod_le_prod₀ (fun _ _ => by positivity) fun j _ => by linarith

end Finset
