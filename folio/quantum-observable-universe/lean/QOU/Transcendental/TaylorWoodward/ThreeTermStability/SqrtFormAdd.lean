/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import MathlibExt.ThreeTermForm
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic.LinearCombination

set_option autoImplicit false

/-!
# Stability of an oscillating three-term recurrence

Let `e (n+2) = 2 a (n+1) e (n+1) - e n + g n` with `|a n| ≤ κ < 1` and `a` slowly varying,
`|a (n+1) - a n| ≤ η`. The quadratic form `x² - 2 a x y + y²` is positive, and up to the change of `a` it
is preserved by the recurrence. So `e` stays of the size of its first two values and of the sum of the
`g n`, over `1/η` steps (`ThreeTerm.bound`).

This compares a solution of a recurrence with an approximate solution, such as the one read off from the
geometry of a tetrahedron.
-/

namespace MathlibExt.ThreeTerm

variable {a κ x y : ℝ}

/-- the triangle inequality for the form, in one direction -/
theorem sqrt_form_add (h : |a| ≤ κ) (hκ : κ ≤ 1) (x y g : ℝ) :
    √(form a (x + g) y) ≤ √(form a x y) + |g| := by
  have h0 := form_nonneg (x := x) (y := y) h hκ
  have ha : a ^ 2 ≤ 1 := by
    rw [← sq_abs]; exact pow_le_one₀ (abs_nonneg a) (h.trans hκ)
  have h1 : |x - a * y| ≤ √(form a x y) := by
    refine Real.le_sqrt_of_sq_le ?_
    rw [sq_abs]
    unfold form
    nlinarith [mul_nonneg (sub_nonneg.2 ha) (sq_nonneg y)]
  rw [Real.sqrt_le_left (by positivity)]
  have h2 : (x - a * y) * g ≤ √(form a x y) * |g| :=
    (le_abs_self _).trans (by rw [abs_mul]; exact mul_le_mul_of_nonneg_right h1 (abs_nonneg g))
  have h3 := Real.sq_sqrt h0
  have h4 := sq_abs g
  have h5 : form a (x + g) y = form a x y + 2 * ((x - a * y) * g) + g ^ 2 := by unfold form; ring
  rw [h5]
  nlinarith

end MathlibExt.ThreeTerm
