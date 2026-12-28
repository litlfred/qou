import Mathlib.Algebra.Order.Ring.Abs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# The boundaries of nested flat pillows do not meet

The flat pillow with half widths `a`, `b` is the set of the points `(a p, b r, a m)` with `|p| + |m| ≤ 1` and `|r| + |m| ≤ 1`. A point is on its boundary if
one of the two is an equality. The boundaries of a pillow and of a pillow that is larger in both directions have no common point.

* `pillow_boundary_disjoint`.
-/

set_option autoImplicit false

namespace QOU.Core

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **The boundaries of nested pillows are disjoint.** -/
theorem pillow_boundary_disjoint {a b a' b' p r m p' r' m' : R} (a0 : 0 ≤ a) (b0 : 0 < b) (ha : a < a') (hb : b < b')
    (h1 : |p| + |m| ≤ 1) (h2 : |r| + |m| ≤ 1) (h : |p'| + |m'| = 1 ∨ |r'| + |m'| = 1)
    (e1 : a * p = a' * p') (e2 : b * r = b' * r') (e3 : a * m = a' * m') : False := by
  have a1 := a0.trans_lt ha
  have b1 := b0.trans hb
  have k1 : a * |p| = a' * |p'| := by rw [← abs_of_nonneg a0, ← abs_mul, e1, abs_mul, abs_of_pos a1]
  have k2 : b * |r| = b' * |r'| := by rw [← abs_of_pos b0, ← abs_mul, e2, abs_mul, abs_of_pos b1]
  have k3 : a * |m| = a' * |m'| := by rw [← abs_of_nonneg a0, ← abs_mul, e3, abs_mul, abs_of_pos a1]
  have hm := abs_nonneg m'
  have hr := abs_nonneg r'
  rcases h with h | h
  · have : a' * (|p'| + |m'|) ≤ a * 1 := by rw [mul_add, ← k1, ← k3, ← mul_add]; exact mul_le_mul_of_nonneg_left h1 a0
    rw [h] at this
    linarith
  · have h3 : b * (a' * |m'|) + a * (b' * |r'|) ≤ a * b := by
      rw [← k2, ← k3]
      calc b * (a * |m|) + a * (b * |r|) = a * b * (|r| + |m|) := by ring
        _ ≤ a * b * 1 := mul_le_mul_of_nonneg_left h2 (mul_nonneg a0 b0.le)
        _ = a * b := mul_one _
    have h4 : (a' - a) * b * |m'| + a * (b' - b) * |r'| ≤ 0 := by
      have : a * b * (|r'| + |m'|) = a * b := by rw [h, mul_one]
      linarith
    have h5 : 0 ≤ a * (b' - b) * |r'| := mul_nonneg (mul_nonneg a0 (sub_pos.2 hb).le) hr
    have h6 : 0 < (a' - a) * b := mul_pos (sub_pos.2 ha) b0
    have h7 : |m'| = 0 := by
      rcases hm.eq_or_lt with h | h'
      · exact h.symm
      · linarith [mul_pos h6 h']
    have h8 : |r'| = 1 := by linarith
    rw [h8, mul_one] at k2
    have : b * |r| ≤ b * 1 := mul_le_mul_of_nonneg_left (by linarith [abs_nonneg m]) b0.le
    linarith

end QOU.Core
