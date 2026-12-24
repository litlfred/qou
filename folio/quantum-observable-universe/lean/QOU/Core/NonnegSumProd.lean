/-
# Nonnegative products and sums over an ordered commutative ring

Algebraic content of the 4₁ Kashaev carrier thread, stated over a generic ordered commutative
ring (strangler: algebraic lemmas live in Core). No measured value enters.
-/
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Order.Interval.Finset.Nat

namespace QOU.Core

theorem prod_Icc_nonneg {R : Type*} [CommSemiring R] [PartialOrder R] [IsOrderedRing R]
    (f : ℕ → R) (hf : ∀ j, 0 ≤ f j) (k : ℕ) : 0 ≤ ∏ j ∈ Finset.Icc 1 k, f j :=
  Finset.prod_nonneg fun j _ => hf j

theorem one_le_sum_range_of_term_zero {R : Type*} [CommSemiring R] [PartialOrder R]
    [IsOrderedRing R] (t : ℕ → R) (h0 : t 0 = 1) (ht : ∀ k, 0 ≤ t k) {N : ℕ} (hN : 1 ≤ N) :
    1 ≤ ∑ k ∈ Finset.range N, t k := by
  obtain ⟨M, rfl⟩ : ∃ M, N = M + 1 := ⟨N - 1, by omega⟩
  rw [Finset.sum_range_succ']
  have : 0 ≤ ∑ k ∈ Finset.range M, t (k + 1) := Finset.sum_nonneg fun k _ => ht _
  rw [h0]
  exact le_add_of_nonneg_left this

theorem pow_ne_one_of_one_lt {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q : R} (hq : 1 < q) {n : ℕ} (hn : 0 < n) : q ^ n ≠ 1 :=
  (one_lt_pow₀ hq hn.ne').ne'

end QOU.Core
