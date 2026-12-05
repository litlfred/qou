import Mathlib.Algebra.Order.Ring.Abs
import Mathlib.Algebra.GroupWithZero.NonZeroDivisors
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Linarith

/-!
# QOU.Core.CrossingDiscriminant — the crossing discriminant of two moduli, over a ring

Algebraic part of `QOU.Transcendental.Observations.CrossingDiscriminantThetaFree` (bean
`qou-hjs8`; per-theorem transcendental strangler, owner 2026-12-04). The discriminant
`(a − b)/(a + b)` of two moduli is a rational function; over a commutative ring division is
`Ring.inverse` (the field inverse over a field). Its three facts need no analysis:

* `crossingDisc_self`: equal moduli give `0`;
* `crossingDisc_scale_inv`: moduli `c·r` and `c·r⁻¹` give `(r² − 1)(r² + 1)⁻¹`
  (the `c` cancels);
* `crossingDisc_pos_of_one_lt`: that value is positive for `r > 1` (ordered ring).

The phase-blindness statement (a unit complex phase has modulus one) and the closed form
`tanh(log r)` stay in the Transcendental file.

-- Ref: [leitner2026] `conj:complex-chirality-rotation`, `prop:antiparticle-crossing-reversal`

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.Core.CrossingDiscriminant

variable {R : Type*} [CommRing R]

/-- The discriminant of two moduli, `(a − b)·(a + b)⁻¹`. -/
noncomputable def crossingDisc (a b : R) : R := (a - b) * Ring.inverse (a + b)

/-- Equal moduli: the discriminant is identically `0`. -/
theorem crossingDisc_self (a : R) : crossingDisc a a = 0 := by
  simp [crossingDisc]

/-- Moduli `c·r` and `c·r⁻¹`: the discriminant is `(r² − 1)(r² + 1)⁻¹`, independent of `c`. -/
theorem crossingDisc_scale_inv {c r : R} (hc : IsUnit c) (hr : IsUnit r)
    (hs : IsUnit (r ^ 2 + 1)) :
    crossingDisc (c * r) (c * Ring.inverse r) = (r ^ 2 - 1) * Ring.inverse (r ^ 2 + 1) := by
  have h1 : c * Ring.inverse c = 1 := Ring.mul_inverse_cancel _ hc
  have h2 : r * Ring.inverse r = 1 := Ring.mul_inverse_cancel _ hr
  have h3 : (r ^ 2 + 1) * Ring.inverse (r ^ 2 + 1) = 1 := Ring.mul_inverse_cancel _ hs
  have hprod : (c * r + c * Ring.inverse r) * (Ring.inverse c * r * Ring.inverse (r ^ 2 + 1))
      = 1 := by
    linear_combination (r * Ring.inverse (r ^ 2 + 1) * (r + Ring.inverse r)) * h1
      + (Ring.inverse (r ^ 2 + 1)) * h2 + h3
  have hinv : Ring.inverse (c * r + c * Ring.inverse r)
      = Ring.inverse c * r * Ring.inverse (r ^ 2 + 1) := by
    have hu : IsUnit (c * r + c * Ring.inverse r) := isUnit_of_mul_eq_one _ _ hprod
    calc Ring.inverse (c * r + c * Ring.inverse r)
        = Ring.inverse (c * r + c * Ring.inverse r) *
            ((c * r + c * Ring.inverse r) * (Ring.inverse c * r * Ring.inverse (r ^ 2 + 1))) := by
          rw [hprod, mul_one]
      _ = Ring.inverse c * r * Ring.inverse (r ^ 2 + 1) := by
          rw [← mul_assoc, Ring.inverse_mul_cancel _ hu, one_mul]
  unfold crossingDisc
  rw [hinv]
  linear_combination (r * Ring.inverse (r ^ 2 + 1) * (r - Ring.inverse r)) * h1
    - (Ring.inverse (r ^ 2 + 1)) * h2

/-- For `r > 1` the value `(r² − 1)(r² + 1)⁻¹` is strictly positive. -/
theorem crossingDisc_pos_of_one_lt [LinearOrder R] [IsStrictOrderedRing R] {r : R}
    (hr : 1 < r) (hs : IsUnit (r ^ 2 + 1)) :
    0 < (r ^ 2 - 1) * Ring.inverse (r ^ 2 + 1) := by
  have h1 : (0 : R) < r ^ 2 - 1 := by nlinarith
  have h2 : (0 : R) < r ^ 2 + 1 := by positivity
  have h3 : (r ^ 2 + 1) * Ring.inverse (r ^ 2 + 1) = 1 := Ring.mul_inverse_cancel _ hs
  have hi : 0 < Ring.inverse (r ^ 2 + 1) := by
    by_contra hle
    have : (r ^ 2 + 1) * Ring.inverse (r ^ 2 + 1) ≤ 0 :=
      mul_nonpos_of_nonneg_of_nonpos h2.le (not_lt.mp hle)
    rw [h3] at this
    exact absurd this (not_le.mpr one_pos)
  exact mul_pos h1 hi

end QOU.Core.CrossingDiscriminant
