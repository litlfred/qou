/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.Group.Units.Defs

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

/-- **Equal traces, basis-free.** Let `τ : A → B` be any cyclic functional
(`τ (a * b) = τ (b * a)`: a matrix trace, `LinearMap.trace R M` on `Module.End R M`, a
categorical trace). If a unit `p` intertwines `X, Y` with `X', Y'` then every braid word has
the same `τ` for both pairs. Only associativity and cyclicity are used, so this is a
monoid statement (T0); the `Module.End` and `Matrix` cases are instances. -/
theorem trace_wordM_eq {B : Type*} (τ : A → B) (hτ : ∀ a b, τ (a * b) = τ (b * a))
    {p : A} (hp : IsUnit p) {X Y X' Y' : A} (hX : p * X = X' * p) (hY : p * Y = Y' * p)
    (w : List Bool) : τ (wordM X Y w) = τ (wordM X' Y' w) := by
  obtain ⟨u, rfl⟩ := hp
  have key : wordM X' Y' w = (u : A) * wordM X Y w * ↑u⁻¹ := by
    have h := intertwine_wordM hX hY w
    calc wordM X' Y' w = wordM X' Y' w * ↑u * ↑u⁻¹ := by
          rw [mul_assoc, Units.mul_inv, mul_one]
      _ = _ := by rw [← h]
  rw [key, hτ, ← mul_assoc, Units.inv_mul, one_mul]

end QOU.Core.BraidWordIntertwine
