/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic

set_option autoImplicit false

/-!
# Six numbers between one and three with the sum fourteen

The numbers of values `1, 2, 3` are `(0, 4, 2)`, `(1, 2, 3)` or `(2, 0, 4)`. This gives the branch points of a cover of degree four with
total ramification `14` and six branch points.
-/

namespace MathlibExt.SixBranchPoints

/-- Six numbers between `1` and `3` with the sum `14`. -/
theorem six_branch_points {α : Type*} (B : Finset α) (R : α → ℕ) (h1 : ∀ y ∈ B, 1 ≤ R y ∧ R y ≤ 3)
    (h2 : ∑ y ∈ B, R y = 14) (h3 : B.card = 6) :
    ((B.filter fun y => R y = 1).card, (B.filter fun y => R y = 2).card, (B.filter fun y => R y = 3).card) ∈
      ({(0, 4, 2), (1, 2, 3), (2, 0, 4)} : Finset (ℕ × ℕ × ℕ)) := by
  have e1 : (B.filter fun y => R y = 1).card + (B.filter fun y => R y = 2).card + (B.filter fun y => R y = 3).card = B.card := by
    simp only [Finset.card_filter, ← Finset.sum_add_distrib, Finset.card_eq_sum_ones B]
    exact Finset.sum_congr rfl fun y hy => by have := h1 y hy; split_ifs <;> omega
  have e2 : (B.filter fun y => R y = 1).card + 2 * (B.filter fun y => R y = 2).card + 3 * (B.filter fun y => R y = 3).card =
      ∑ y ∈ B, R y := by
    simp only [Finset.card_filter, Finset.mul_sum, ← Finset.sum_add_distrib]
    exact Finset.sum_congr rfl fun y hy => by have := h1 y hy; split_ifs <;> omega
  rw [h3] at e1
  rw [h2] at e2
  simp only [Finset.mem_insert, Finset.mem_singleton, Prod.mk.injEq]
  omega

end MathlibExt.SixBranchPoints
