/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import Mathlib.Tactic
import QOU.Core.RingInverse

set_option autoImplicit false

/-!
# The level-7 bridge: the algebra of the cubic and its orbit

Algebraic half of `QOU.Transcendental.Nuclear.FiveTwoLevelSevenBridge` (per-theorem
transcendental strangler). Over any commutative ring, with `1/x` read as `Ring.inverse x` and
`x ≠ 0` as `IsUnit x`; over `ℝ`, `Ring.inverse = (·)⁻¹` (`Ring.inverse_eq_inv'`).

* `sq_eq_of_root`: `y² = (1+y)²(1−y)` is the level-7 cubic `y³ + 2y² − y − 1 = 0`.
* `levelSeven_of_neg`, `levelSeven_of_orbit_third`, `levelSeven_of_orbit_first`: if `x` is a
  root of `x³ − 2x² − x + 1`, then `−x`, `(1−x)/x` and `−1/(1−x)` are level-7 roots.

The logarithms and the `−π²` from one argument are in the transcendental half.
-/

namespace QOU.QBeta.FiveTwoDeformedSaddle

variable {R : Type*} [CommRing R]

/-- **`y² = (1+y)²(1−y)` is the level-7 cubic**, on the nose. -/
theorem sq_eq_of_root {y : R} (hy : y ^ 3 + 2 * y ^ 2 - y - 1 = 0) :
    y ^ 2 = (1 + y) ^ 2 * (1 - y) := by linear_combination hy

/-- `−x` is a level-7 root. Immediate: the substitution `y = −x` negates the
whole cubic. -/
theorem levelSeven_of_neg {x : R} (hx : x ^ 3 - 2 * x ^ 2 - x + 1 = 0) :
    (-x) ^ 3 + 2 * (-x) ^ 2 - (-x) - 1 = 0 := by linear_combination -hx

/-- `(1−x)/x = −((x−1)/x)` is a level-7 root. -/
theorem levelSeven_of_orbit_third {x : R} (hx : x ^ 3 - 2 * x ^ 2 - x + 1 = 0)
    (hx0 : IsUnit x) :
    ((1 - x) * Ring.inverse x) ^ 3 + 2 * ((1 - x) * Ring.inverse x) ^ 2
      - ((1 - x) * Ring.inverse x) - 1 = 0 := by
  have e := Ring.mul_inverse_cancel x hx0
  · linear_combination (Ring.inverse x^3) * hx + (-2*x^2*Ring.inverse x^2
      + 5*x*Ring.inverse x^2 - 2*Ring.inverse x^2 + Ring.inverse x + 1) * e

/-- `−1/(1−x)` is a level-7 root. -/
theorem levelSeven_of_orbit_first {x : R} (hx : x ^ 3 - 2 * x ^ 2 - x + 1 = 0)
    (hx1 : IsUnit (1 - x)) :
    (-Ring.inverse (1 - x)) ^ 3 + 2 * (-Ring.inverse (1 - x)) ^ 2
      - (-Ring.inverse (1 - x)) - 1 = 0 := by
  have e := Ring.mul_inverse_cancel _ hx1
  · linear_combination (Ring.inverse (1 - x)^3) * hx
      + (x^2*Ring.inverse (1 - x)^2 - x*Ring.inverse (1 - x)^2 - x*Ring.inverse (1 - x)
      - 2*Ring.inverse (1 - x)^2 + 1) * e

end QOU.QBeta.FiveTwoDeformedSaddle
