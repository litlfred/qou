import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Mathlib.Algebra.Order.Ring.Defs

/-!
# QOU.Core.ConeQuadratic — the squared length on a segment between two unit vectors

If `c² + s² = 1`, then `ρ² + (1-ρ)² - 2ρ(1-ρ)c`, the squared length of `ρ A - (1-ρ) B` for unit vectors with inner product `c`, is
`(ρ - (1-ρ)c)² + ((1-ρ)s)²`, over every commutative ring. Over an ordered ring it is positive if `s > 0`.
-/

set_option autoImplicit false

namespace QOU.Core.ConeQuadratic

/-- The quadratic form as a sum of two squares. -/
theorem quad_eq {R : Type*} [CommRing R] {c s : R} (hcs : c ^ 2 + s ^ 2 = 1) (ρ : R) :
    ρ ^ 2 + (1 - ρ) ^ 2 - 2 * ρ * (1 - ρ) * c = (ρ - (1 - ρ) * c) ^ 2 + ((1 - ρ) * s) ^ 2 := by
  linear_combination -(1 - ρ) ^ 2 * hcs

/-- The quadratic form is positive. -/
theorem quad_pos {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] {c s : R} (hs : 0 < s) (hcs : c ^ 2 + s ^ 2 = 1)
    (ρ : R) : 0 < ρ ^ 2 + (1 - ρ) ^ 2 - 2 * ρ * (1 - ρ) * c := by
  rw [quad_eq hcs]
  rcases eq_or_ne ρ 1 with h | h
  · rw [h]; simp
  · have : 0 < ((1 - ρ) * s) ^ 2 := by
      have := mul_ne_zero (sub_ne_zero.2 h.symm) hs.ne'
      positivity
    positivity

end QOU.Core.ConeQuadratic
