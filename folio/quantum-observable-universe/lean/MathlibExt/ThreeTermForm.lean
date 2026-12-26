/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
import Mathlib.Algebra.Order.Ring.Abs

set_option autoImplicit false

/-!
# The quadratic form of the recurrence `x_{n+1} + x_{n-1} = 2 a x_n`
-/

namespace MathlibExt.ThreeTerm

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] {a κ x y : R}

/-- the quadratic form of the recurrence -/
def form (a x y : R) : R := x ^ 2 - 2 * a * x * y + y ^ 2

theorem le_form (h : |a| ≤ κ) : (1 - κ) * (x ^ 2 + y ^ 2) ≤ form a x y := by
  have h1 := abs_le.1 h
  unfold form
  nlinarith [sq_nonneg (x - y), sq_nonneg (x + y)]

theorem form_nonneg (h : |a| ≤ κ) (hκ : κ ≤ 1) : 0 ≤ form a x y :=
  (mul_nonneg (by linarith) (by positivity)).trans (le_form h)

/-- one step without the inhomogeneous term -/
theorem form_step (a x y : R) : form a (2 * a * x - y) x = form a x y := by unfold form; ring

end MathlibExt.ThreeTerm
