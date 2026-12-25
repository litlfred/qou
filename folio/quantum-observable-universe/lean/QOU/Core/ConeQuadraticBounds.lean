import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# QOU.Core.ConeQuadraticBounds — bounds for the squared length on a segment

For unit vectors with inner product `c`, the squared length of `ρ A - (1-ρ) B` is `ρ² + (1-ρ)² - 2ρ(1-ρ)c`. For `0 ≤ ρ ≤ 1` it lies between
`(1 - max c 0)/2` and `1`, over every ordered commutative ring.
-/

set_option autoImplicit false

namespace QOU.Core.ConeQuadraticBounds

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- The lower bound, uniform for `c ≤ m`. -/
theorem lower {c m ρ : R} (hm : c ≤ m) (h0 : 0 ≤ ρ) (h1 : ρ ≤ 1) :
    1 - max m 0 ≤ 2 * (ρ ^ 2 + (1 - ρ) ^ 2 - 2 * ρ * (1 - ρ) * c) := by
  have h2 : 0 ≤ ρ * (1 - ρ) := mul_nonneg h0 (sub_nonneg.2 h1)
  have h3 : 4 * (ρ * (1 - ρ)) ≤ 1 := by nlinarith [sq_nonneg (2 * ρ - 1)]
  have h4 : 4 * (ρ * (1 - ρ)) * c ≤ 1 * max m 0 :=
    (mul_le_mul_of_nonneg_left (hm.trans (le_max_left _ _)) (by positivity)).trans (mul_le_mul_of_nonneg_right h3 (le_max_right _ _))
  nlinarith

/-- The quadratic form is positive for `c < 1`. -/
theorem pos {c ρ : R} (hc : c < 1) (h0 : 0 ≤ ρ) (h1 : ρ ≤ 1) : 0 < ρ ^ 2 + (1 - ρ) ^ 2 - 2 * ρ * (1 - ρ) * c :=
  pos_of_mul_pos_right ((sub_pos.2 (max_lt hc one_pos)).trans_le (lower le_rfl h0 h1)) zero_le_two

/-- The upper bound for `-1 ≤ c`. -/
theorem le_one {c ρ : R} (hc : -1 ≤ c) (h0 : 0 ≤ ρ) (h1 : ρ ≤ 1) : ρ ^ 2 + (1 - ρ) ^ 2 - 2 * ρ * (1 - ρ) * c ≤ 1 := by
  nlinarith [mul_nonneg (mul_nonneg h0 (sub_nonneg.2 h1)) (neg_le_iff_add_nonneg.1 hc)]

end QOU.Core.ConeQuadraticBounds
