import Mathlib.Algebra.Group.Units.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-!
# The `q`-walk mass `[2]_q − 2`, over a commutative ring

The algebraic half of `QOU.Transcendental.MassTheory.QWalkBesselAlgebra` (per-theorem
strangler, issue #12834). Same namespace, so the old names still resolve.

* `qTwo q = q + q⁻¹ = [2]_q`, with `q⁻¹` read as `Ring.inverse q`;
* `qTwo_sub_two`: the mass `[2]_q − 2 = (q − 1)²·q⁻¹` for `q` a unit, which vanishes at `q = 1`.

Over `ℝ` with `q ≠ 0`, `Ring.inverse q = q⁻¹` and `IsUnit q`, so this is the identity
`[2]_q − 2 = (q − 1)²/q` of the transcendental file read at `R := ℝ`. No `ℝ`, no limit, no
measured value.
-/

set_option autoImplicit false

namespace QOU.Transcendental.MassTheory.QWalkHeatKernel

variable {R : Type*} [CommRing R]

/-- `[2]_q = q + q⁻¹`, with `q⁻¹ = Ring.inverse q`. -/
noncomputable def qTwo (q : R) : R := q + Ring.inverse q

/-- The mass is `[2]_q − 2 = (q − 1)²·q⁻¹`, and vanishes at `q = 1`. -/
theorem qTwo_sub_two (q : R) (hq : IsUnit q) : qTwo q - 2 = (q - 1) ^ 2 * Ring.inverse q := by
  unfold qTwo
  have e1 := Ring.mul_inverse_cancel q hq
  linear_combination (2 - q) * e1

end QOU.Transcendental.MassTheory.QWalkHeatKernel
