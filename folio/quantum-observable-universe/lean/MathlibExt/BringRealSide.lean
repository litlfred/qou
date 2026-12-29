/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith

/-!
# Points of Bring's curve that are fixed by a reflection

Let `(p + iq, 1, r + is, p - iq, r - is)` be a point of Bring's curve `Σ xᵢ = Σ xᵢ² = Σ xᵢ³ = 0`,
with `p, q, r, s` in an ordered commutative ring. The three equations are polynomial equations with
integral coefficients in `p, q, r, s`. They exclude `4 p = -1` and `q = s`. -/

set_option autoImplicit false

namespace BringRealSide

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] {p q r s : R}

/-- The equations of the curve for the real and imaginary parts. -/
structure IsReal (p q r s : R) : Prop where
  one : 1 + 2 * p + 2 * r = 0
  two : 1 + 2 * (p ^ 2 - q ^ 2) + 2 * (r ^ 2 - s ^ 2) = 0
  three : 1 + 2 * (p ^ 3 - 3 * p * q ^ 2) + 2 * (r ^ 3 - 3 * r * s ^ 2) = 0

theorem IsReal.ne_quarter (h : IsReal p q r s) : 4 * p + 1 ≠ 0 := fun h0 => by
  have h1 := h.one
  have h2 := h.two
  have h3 := h.three
  have hr : 4 * r + 1 = 0 := by linear_combination 2 * h1 - h0
  have h4 : (30 : R) = 0 := by
    linear_combination 16 * h3 + 12 * h2 - (8 * p ^ 2 + 4 * p - 24 * q ^ 2 - 1) * h0 -
      (8 * r ^ 2 + 4 * r - 24 * s ^ 2 - 1) * hr
  linarith [zero_lt_one (α := R)]

theorem IsReal.ne (h : IsReal p q r s) : q - s ≠ 0 := fun h0 => by
  have h1 := h.one
  have h2 := h.two
  have h3 := h.three
  obtain rfl : q = s := by linear_combination h0
  have h4 : (15 : R) = 0 := by
    linear_combination 8 * h3 + 6 * h2 -
      (8 * p ^ 2 - 8 * p * r + 2 * p - 24 * q ^ 2 + 8 * r ^ 2 + 2 * r - 1) * h1
  linarith [zero_lt_one (α := R)]

end BringRealSide
