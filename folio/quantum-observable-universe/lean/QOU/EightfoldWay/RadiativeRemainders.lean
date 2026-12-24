import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# The remainders of the square-root and Padé radiative factors

Consequences of the two cleared identities of `cleared_order2_em_resummation_jets`, over a
commutative ring: the remainder after the cubic jet, for a square root `s` of `1 + 2h` and for a
value `r` of the Padé factor `(2 + 3h)/(2 + h)`.
-/

namespace QOU.EightfoldWay.RadiativeRemainders

variable {R : Type*} [CommRing R]

/-- If `s² = 1 + 2h`, then `(c - 2s)(c + 2s) = h⁴ (5 - 2h + h²)` for `c = 2 + 2h - h² + h³`. -/
theorem sqrt_remainder (h s : R) (hs : s ^ 2 = 1 + 2 * h) :
    (2 + 2 * h - h ^ 2 + h ^ 3 - 2 * s) * (2 + 2 * h - h ^ 2 + h ^ 3 + 2 * s)
      = h ^ 4 * (5 - 2 * h + h ^ 2) := by
  linear_combination -4 * hs

/-- If `(2 + h) r = 2 + 3h`, then `(2 + h)(4 + 4h - 2h² + h³ - 4r) = h⁴`. -/
theorem pade_remainder (h r : R) (hr : (2 + h) * r = 2 + 3 * h) :
    (2 + h) * (4 + 4 * h - 2 * h ^ 2 + h ^ 3 - 4 * r) = h ^ 4 := by
  linear_combination -4 * hr

end QOU.EightfoldWay.RadiativeRemainders
