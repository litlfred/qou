import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Order.Monotone.Basic
import Mathlib.Tactic

/-!
# Partial products of factors on one side of `1` are strictly monotone

Over an ordered commutative ring, let `a j > 0`. If every `a j > 1` then `∏_{j<K} a j` increases
strictly in `K`, and if every `a j < 1` it decreases strictly.
-/

namespace QOU.MassTheory.PartialProductMonotone

open Finset

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] {a : ℕ → R}

theorem strictMono_prod (h : ∀ j, 1 < a j) : StrictMono fun K => ∏ j ∈ range K, a j := by
  refine strictMono_nat_of_lt_succ fun K => ?_
  rw [prod_range_succ]
  exact lt_mul_of_one_lt_right (prod_pos fun j _ => zero_lt_one.trans (h j)) (h K)

theorem strictAnti_prod (h0 : ∀ j, 0 < a j) (h : ∀ j, a j < 1) :
    StrictAnti fun K => ∏ j ∈ range K, a j := by
  refine strictAnti_nat_of_succ_lt fun K => ?_
  rw [prod_range_succ]
  exact mul_lt_of_lt_one_right (prod_pos fun j _ => h0 j) (h K)

end QOU.MassTheory.PartialProductMonotone
