/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.Group.Defs

set_option autoImplicit false

/-!
# Braid words in any monoid, and intertwiners

A braid word in two generators `X, Y` (`true` is `X`) evaluated in a monoid `A`. If `p`
intertwines `X` with `X'` and `Y` with `Y'` (`p * X = X' * p`, `p * Y = Y' * p`) then it
intertwines every word. The statement uses only associativity, so it holds in every monoid:
matrices, `Module.End R M` over any commutative ring, or an abstract ring such as the vacuum
ring. (Matrix-to-End strangler, `skills/local/matrix-to-end.md`.)
-/

namespace QOU.Core.BraidWordIntertwine

variable {A : Type*} [Monoid A]

/-- A braid word in `X, Y` (`true` = `X`), evaluated in the monoid `A`. -/
def wordM (X Y : A) : List Bool → A
  | [] => 1
  | b :: w => (if b then X else Y) * wordM X Y w

theorem intertwine_wordM {p X Y X' Y' : A} (hX : p * X = X' * p) (hY : p * Y = Y' * p)
    (w : List Bool) : p * wordM X Y w = wordM X' Y' w * p := by
  induction w with
  | nil => simp [wordM]
  | cons b w ih =>
    cases b
    · simp only [wordM, Bool.false_eq_true, if_false]
      rw [← mul_assoc, hY, mul_assoc, ih, mul_assoc]
    · simp only [wordM, if_true]
      rw [← mul_assoc, hX, mul_assoc, ih, mul_assoc]

end QOU.Core.BraidWordIntertwine
