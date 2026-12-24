/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.Order.Ring.Abs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The two-loop cubic has one root in the window `T α ≤ 1`

The two-loop fixed-point equation `1/α = T + H α (1 − k α) + c α²` has the cubic
`(c − k H) α³ + H α² + T α − 1`. Its leading coefficient may be negative, and then the cubic has
further positive roots. In the window `0 ≤ α`, `T α ≤ 1` it has at most one, for every `c ≥ 0`.

The statement is over an ordered commutative ring: no division and no real number is used.
-/

set_option autoImplicit false

namespace QOU.Core.TwoLoopCubicWindow

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- The cubic of the two-loop fixed-point equation. -/
def cubic (T H k c x : R) : R := (c - k * H) * x ^ 3 + H * x ^ 2 + T * x - 1

/-- The divided difference of the cubic is positive on the window. -/
theorem slope_pos {T H k c x y : R} (hT : 0 < T) (hH : 0 ≤ H) (hkT : k ≤ T)
    (hHT : H < T ^ 2) (hc : 0 ≤ c) (hx : 0 ≤ x) (hy : 0 ≤ y) (hxT : T * x ≤ 1)
    (hyT : T * y ≤ 1) :
    0 < (c - k * H) * (x ^ 2 + x * y + y ^ 2) + H * (x + y) + T := by
  have hkx : k * x ≤ 1 := (mul_le_mul_of_nonneg_right hkT hx).trans hxT
  have hky : k * y ≤ 1 := (mul_le_mul_of_nonneg_right hkT hy).trans hyT
  have h1 : H * (k * x) * x ≤ H * x := by
    have := mul_le_mul_of_nonneg_left hkx (mul_nonneg hH hx); linarith
  have h2 : H * (k * x) * y ≤ H * y := by
    have := mul_le_mul_of_nonneg_left hkx (mul_nonneg hH hy); linarith
  have h3 : H * (k * y) * y ≤ H * y := by
    have := mul_le_mul_of_nonneg_left hky (mul_nonneg hH hy); linarith
  have h4 : 0 < T - H * y := by
    have : 0 < T * (T - H * y) := by
      have := mul_le_mul_of_nonneg_left hyT hH
      nlinarith
    exact (mul_pos_iff_of_pos_left hT).mp this
  have h5 : 0 ≤ c * (x ^ 2 + x * y + y ^ 2) := by positivity
  nlinarith

/-- **At most one root in the window.** -/
theorem root_unique {T H k c x y : R} (hT : 0 < T) (hH : 0 ≤ H) (hkT : k ≤ T)
    (hHT : H < T ^ 2) (hc : 0 ≤ c) (hx : 0 ≤ x) (hy : 0 ≤ y) (hxT : T * x ≤ 1)
    (hyT : T * y ≤ 1) (hxr : cubic T H k c x = 0) (hyr : cubic T H k c y = 0) : x = y := by
  unfold cubic at hxr hyr
  have h : (x - y) *
      ((c - k * H) * (x ^ 2 + x * y + y ^ 2) + H * (x + y) + T) = 0 := by
    linear_combination hxr - hyr
  rcases mul_eq_zero.mp h with h | h
  · exact sub_eq_zero.mp h
  · exact absurd h (slope_pos hT hH hkT hHT hc hx hy hxT hyT).ne'

end QOU.Core.TwoLoopCubicWindow
