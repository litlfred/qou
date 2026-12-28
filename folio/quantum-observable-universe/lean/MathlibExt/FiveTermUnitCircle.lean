import Mathlib.Algebra.Group.Units.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# When two chords from `1` have the same length

For units `x`, `y` of a commutative ring, `(1 - x)(1 - x⁻¹) = (1 - y)(1 - y⁻¹)` holds exactly when
`(x - y)(x y - 1) = 0`. For points of the unit circle the left side is `|1 - x|²`. This is the
algebra behind the five-term relation of the dilogarithm on the unit circle: its last two
arguments `(1 - x⁻¹)/(1 - y⁻¹)` and `(1 - x)/(1 - y)` lie on the circle only if `x = y` or `x y = 1`.

## References
- [zagier1986] the five-term relation
- [leitner2026] prop:cl2-pentagon-unit-circle
-/

set_option autoImplicit false

namespace FiveTermUnitCircle

/-- `(1 - x)(1 - x⁻¹) = (1 - y)(1 - y⁻¹)` iff `(x - y)(x y - 1) = 0`. -/
-- Ref: [leitner2026] prop:cl2-pentagon-unit-circle
theorem chord_eq_iff {R : Type*} [CommRing R] (x y : Rˣ) :
    (1 - (x : R)) * (1 - ↑x⁻¹) = (1 - (y : R)) * (1 - ↑y⁻¹) ↔
      ((x : R) - y) * (x * y - 1) = 0 := by
  have hx : (x : R) * ↑x⁻¹ = 1 := x.mul_inv
  have hy : (y : R) * ↑y⁻¹ = 1 := y.mul_inv
  constructor <;> intro h
  · linear_combination -(x : R) * y * h - y * hx * (1 - (x : R)) + (x : R) * hy * (1 - (y : R))
  · refine (x * y).isUnit.mul_left_cancel ?_
    rw [Units.val_mul]
    linear_combination -h - y * hx * (1 - (x : R)) + (x : R) * hy * (1 - (y : R))

end FiveTermUnitCircle
