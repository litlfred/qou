import Mathlib.Algebra.GroupWithZero.Units.Basic
import Mathlib.Algebra.Ring.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# The Eisenstein shape: a regular ideal tetrahedron over a commutative ring

The figure-eight knot's two ideal tetrahedra both have the shape of a primitive sixth
root of unity `w`, a root of `w² − w + 1`. This file states, over any commutative ring
`R`, what that one polynomial relation gives:

* `w · (1 − w) = 1`, so `w` and `1 − w` are units, with `(1 − w)⁻¹ = w` and `w⁻¹ = 1 − w`;
* `w³ = −1` and `w⁶ = 1`;
* the figure-eight edge gluing equations `w⁴ · ((1 − w)⁻¹)² = 1` and
  `((1 − w)⁻¹ · (1 − w⁻¹)²)² = 1` (SnapPy exponents `[2,1,0, 2,1,0]` and `[0,1,2, 0,1,2]`),
  with inverses by `Ring.inverse`;
* conversely, with no zero divisors, `w³ = −1` and `w ≠ −1` give `w² − w + 1 = 0`.

Nothing here mentions an exponential, an argument or a volume: the shape is a ring
element with one relation. The complex shape `e^{iπ/3}`, and the volume of the
triangulation, are in `QOU/Transcendental/BraidKnotOctonion/FigureEightTriangulation.lean`
(per-theorem transcendental strangler, bean `qou-tnz6`).

-- Ref: [thurston1978] Ch. 4
-- Ref: [neumann-zagier1985]
-/

namespace QOU.Core.EisensteinShape

variable {R : Type*} [CommRing R] {w : R}

/-- `w · (1 − w) = 1` when `w² − w + 1 = 0`. -/
theorem mul_one_sub (h : w ^ 2 - w + 1 = 0) : w * (1 - w) = 1 := by
  linear_combination -h

/-- `w³ = −1` when `w² − w + 1 = 0`: `w³ + 1 = (w + 1)(w² − w + 1)`. -/
theorem cube (h : w ^ 2 - w + 1 = 0) : w ^ 3 = -1 := by
  linear_combination (w + 1) * h

/-- `w⁶ = 1` when `w² − w + 1 = 0`. -/
theorem pow_six (h : w ^ 2 - w + 1 = 0) : w ^ 6 = 1 := by
  linear_combination (w ^ 4 + w ^ 3 - w - 1) * h

theorem isUnit (h : w ^ 2 - w + 1 = 0) : IsUnit w :=
  isUnit_of_mul_eq_one _ _ (mul_one_sub h)

theorem isUnit_one_sub (h : w ^ 2 - w + 1 = 0) : IsUnit (1 - w) :=
  isUnit_of_mul_eq_one _ w (by rw [mul_comm]; exact mul_one_sub h)

/-- `(1 − w)⁻¹ = w`. -/
theorem inverse_one_sub (h : w ^ 2 - w + 1 = 0) : Ring.inverse (1 - w) = w :=
  Ring.inverse_unit ⟨1 - w, w, by rw [mul_comm]; exact mul_one_sub h, mul_one_sub h⟩

/-- `w⁻¹ = 1 − w`. -/
theorem inverse (h : w ^ 2 - w + 1 = 0) : Ring.inverse w = 1 - w :=
  Ring.inverse_unit ⟨w, 1 - w, mul_one_sub h, by rw [mul_comm]; exact mul_one_sub h⟩

/-- **First figure-eight edge equation**: `w⁴ · ((1 − w)⁻¹)² = 1`. -/
theorem edge_zero (h : w ^ 2 - w + 1 = 0) : w ^ 4 * Ring.inverse (1 - w) ^ 2 = 1 := by
  rw [inverse_one_sub h]
  linear_combination pow_six h

/-- **Second figure-eight edge equation**: `((1 − w)⁻¹ · (1 − w⁻¹)²)² = 1`. -/
theorem edge_one (h : w ^ 2 - w + 1 = 0) :
    (Ring.inverse (1 - w) * (1 - Ring.inverse w) ^ 2) ^ 2 = 1 := by
  rw [inverse_one_sub h, inverse h]
  linear_combination pow_six h

/-- **The minimal polynomial from the cube**: with no zero divisors, `w³ = −1` and
`w + 1 ≠ 0` give `w² − w + 1 = 0`. (`w = −1` also cubes to `−1`; it is excluded.) -/
theorem sq_sub_of_cube [NoZeroDivisors R] (h3 : w ^ 3 = -1) (h1 : w + 1 ≠ 0) :
    w ^ 2 - w + 1 = 0 := by
  have hfac : (w + 1) * (w ^ 2 - w + 1) = 0 := by linear_combination h3
  exact (mul_eq_zero.mp hfac).resolve_left h1

end QOU.Core.EisensteinShape
