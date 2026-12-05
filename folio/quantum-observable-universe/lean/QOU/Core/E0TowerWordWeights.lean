/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import Mathlib.Tactic
import QOU.Core.RingInverse

set_option autoImplicit false

/-!
# The tower-summed `E₀`: the algebra

Algebraic half of `QOU.Transcendental.Nuclear.E0TowerWordWeights` (per-theorem transcendental
strangler). Over any commutative ring, with `1/x` read as `Ring.inverse x` and `x ≠ 0` as
`IsUnit x`; over a field `Ring.inverse = (·)⁻¹` (`Ring.inverse_eq_inv'`).

* `towerFactor_eq_q_sq_chi`: `1/(1 − ℏ_q²) = q²/(2q − 1) = q²·χ_q`, `ℏ_q = 1 − 1/q`.
* `towerE0_ratio_closed`: `1/(q(q−1)) · 1/(1 − ℏ_q²) = q/((q−1)(2q−1))`.
* `levelOne_coeff_neg`: the `n = 1` jet level `t²(1−t)²/(1−t) = t² − t³` has a negative
  coefficient, so it is not a positive word count.

The summed tower (`towerE0_ratio_eq_tsum`) is the transcendental half's one step.
-/

noncomputable section

namespace QOU.QBeta.E0TowerWords

open QOU.Core.RingInverse

variable {R : Type*} [CommRing R]

/-- `1/(1 - ℏ_q²) = q²/(2q - 1)`: the tower factor is `q²·χ_q`. -/
theorem towerFactor_eq_q_sq_chi (q : R) (hq0 : IsUnit q) (h2q : IsUnit (2 * q - 1)) :
    Ring.inverse (1 - (1 - Ring.inverse q) ^ 2) = q ^ 2 * Ring.inverse (2 * q - 1) := by
  apply inverse_eq_of_mul_eq_one
  have e1 := Ring.mul_inverse_cancel q hq0
  have e2 := Ring.mul_inverse_cancel _ h2q
  · linear_combination (-2*q^2*Ring.inverse q*Ring.inverse (2 * q - 1) + q*Ring.inverse q
      + 1) * e1 + (q^2*Ring.inverse q^2) * e2

/-- `E₀^tower/m_e = q·c_q·χ_q`, i.e. `1/(q(q-1)) · q²/(2q-1) = q/((q-1)(2q-1))`. -/
theorem towerE0_ratio_closed (q : R) (hq0 : IsUnit q) (hq1 : IsUnit (q - 1))
    (h2q : IsUnit (2 * q - 1)) :
    Ring.inverse (q * (q - 1)) * Ring.inverse (1 - (1 - Ring.inverse q) ^ 2)
      = q * Ring.inverse (q - 1) * Ring.inverse (2 * q - 1) := by
  rw [towerFactor_eq_q_sq_chi q hq0 h2q, inverse_mul_of_isUnit hq0 hq1]
  have e1 := Ring.mul_inverse_cancel q hq0
  have e2 := Ring.mul_inverse_cancel _ h2q
  have e3 := Ring.mul_inverse_cancel _ hq1
  · linear_combination (q*Ring.inverse (2 * q - 1)*Ring.inverse (q - 1)) * e1

/-- **The `n = 1` jet level is not a positive count.** Its generating function is
`t²(1 - t) = t² - t³`: the coefficient of `t³` is `-1`. -/
theorem levelOne_coeff_neg (t : R) (ht : IsUnit (1 - t)) :
    t ^ 2 * (1 - t) ^ 2 * Ring.inverse (1 - t) = t ^ 2 + (-1) * t ^ 3 := by
  have e := Ring.mul_inverse_cancel _ ht
  · linear_combination (-t^2*(t - 1)) * e

end QOU.QBeta.E0TowerWords

end
