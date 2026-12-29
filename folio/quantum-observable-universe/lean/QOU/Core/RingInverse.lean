import Mathlib.Tactic

/-!
# Unit bookkeeping for `Ring.inverse`

Small lemmas used when a field statement is restated over a commutative ring, with `x⁻¹`
read as `Ring.inverse x` and `x ≠ 0` as `IsUnit x` (base-ring rule §7c; per-theorem
transcendental strangler). Over a field `Ring.inverse = (·)⁻¹` (`Ring.inverse_eq_inv'`).
-/

namespace QOU.Core.RingInverse

variable {R : Type*} [CommRing R]

/-- A right inverse is `Ring.inverse`. -/
theorem inverse_eq_of_mul_eq_one {a b : R} (h : a * b = 1) : Ring.inverse a = b := by
  have hu : IsUnit a := IsUnit.of_mul_eq_one (a := a) b h
  calc Ring.inverse a = Ring.inverse a * (a * b) := by rw [h, mul_one]
    _ = (Ring.inverse a * a) * b := by ring
    _ = b := by rw [Ring.inverse_mul_cancel a hu, one_mul]

/-- `(ab)⁻¹ = a⁻¹ b⁻¹` for units. -/
theorem inverse_mul_of_isUnit {a b : R} (ha : IsUnit a) (hb : IsUnit b) :
    Ring.inverse (a * b) = Ring.inverse a * Ring.inverse b := by
  apply inverse_eq_of_mul_eq_one
  have e1 := Ring.mul_inverse_cancel a ha
  have e2 := Ring.mul_inverse_cancel b hb
  linear_combination (b * Ring.inverse b) * e1 + e2

/-- `(a⁻¹)⁻¹ = a` for a unit. -/
theorem inverse_inverse_of_isUnit {a : R} (ha : IsUnit a) :
    Ring.inverse (Ring.inverse a) = a := by
  apply inverse_eq_of_mul_eq_one
  rw [mul_comm]; exact Ring.mul_inverse_cancel a ha

/-- `q⁻¹ > 0` for a positive unit `q` of an ordered commutative ring. -/
theorem inverse_pos_of_pos {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    {q : K} (hq : 0 < q) (hu : IsUnit q) : 0 < Ring.inverse q := by
  have e1 := Ring.mul_inverse_cancel q hu
  by_contra h
  push_neg at h
  have : q * Ring.inverse q ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hq.le h
  linarith

end QOU.Core.RingInverse
