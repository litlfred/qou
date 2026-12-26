import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Algebra.GroupWithZero.Units.Basic
import Mathlib.Tactic.Ring

/-!
# The inverse of a positive unit is positive

In a linearly ordered commutative ring, `Ring.inverse a > 0` for every unit `a > 0`, and
`Ring.inverse` reverses strict inequalities between positive units.
-/

namespace MathlibExt.RingInversePos

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- The inverse of a positive unit is positive. -/
theorem ringInverse_pos {a : R} (ha : 0 < a) (hu : IsUnit a) : 0 < Ring.inverse a := by
  by_contra h
  have h1 := mul_nonpos_of_nonneg_of_nonpos ha.le (not_lt.mp h)
  rw [Ring.mul_inverse_cancel _ hu] at h1
  exact absurd h1 (not_le.mpr one_pos)

/-- `Ring.inverse` of a nonnegative element is nonnegative (it is `0` off the units). -/
theorem ringInverse_nonneg {a : R} (ha : 0 ≤ a) : 0 ≤ Ring.inverse a := by
  by_cases hu : IsUnit a
  · exact (ringInverse_pos (lt_of_le_of_ne ha hu.ne_zero.symm) hu).le
  · rw [Ring.inverse_non_unit _ hu]

/-- `Ring.inverse` reverses strict inequalities between positive units. -/
theorem ringInverse_lt_ringInverse {a b : R} (ha : 0 < a) (hab : a < b) (hua : IsUnit a)
    (hub : IsUnit b) : Ring.inverse b < Ring.inverse a := by
  have h := mul_pos (sub_pos.mpr hab)
    (mul_pos (ringInverse_pos ha hua) (ringInverse_pos (ha.trans hab) hub))
  have ea := Ring.mul_inverse_cancel _ hua
  have eb := Ring.mul_inverse_cancel _ hub
  have e : (b - a) * (Ring.inverse a * Ring.inverse b) = Ring.inverse a - Ring.inverse b := by
    calc (b - a) * (Ring.inverse a * Ring.inverse b)
        = Ring.inverse a * (b * Ring.inverse b) - (a * Ring.inverse a) * Ring.inverse b := by ring
      _ = _ := by rw [ea, eb, mul_one, one_mul]
  rw [e] at h
  exact sub_pos.mp h

/-- Multiplying a strict inequality by a positive unit clears its inverse. -/
theorem lt_mul_ringInverse_iff {a b d : R} (hd : 0 < d) (hu : IsUnit d) :
    a < b * Ring.inverse d ↔ a * d < b := by
  rw [← mul_lt_mul_iff_left₀ hd, mul_assoc, Ring.inverse_mul_cancel _ hu, mul_one]

end MathlibExt.RingInversePos
