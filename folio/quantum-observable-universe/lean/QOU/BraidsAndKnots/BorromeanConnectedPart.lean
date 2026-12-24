import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

/-!
# The Borromean connected part in the variable `u = t + t⁻¹ - 2`

`V_Bor/δ² = 1 - y` with `δ² = u + 4` and `y (u + 4) = u² (u + 3)`. The part of `y` past `3u²/4` is
`u³/(4(u + 4))`. Over a commutative ring, with `t s = 1`.
-/

namespace QOU.BraidsAndKnots.BorromeanConnectedPart

variable {R : Type*} [CommRing R]

/-- `V_Bor(t) = -t³ + 3t² - 2t + 4 - 2t⁻¹ + 3t⁻² - t⁻³` equals `(u + 4) - u² (u + 3)`. -/
theorem jones_borromean_eq (t s u : R) (h : t * s = 1) (hu : u = t + s - 2) :
    -t ^ 3 + 3 * t ^ 2 - 2 * t + 4 - 2 * s + 3 * s ^ 2 - s ^ 3 = (u + 4) - u ^ 2 * (u + 3) := by
  subst hu
  linear_combination (3 * t + 3 * s - 6) * h

/-- `(t - 1)⁴ (t² + t + 1) = t³ u² (u + 3)` and `t (u + 4) = (t + 1)²`. -/
theorem numerator_eq (t s u : R) (h : t * s = 1) (hu : u = t + s - 2) :
    (t - 1) ^ 4 * (t ^ 2 + t + 1) = t ^ 3 * (u ^ 2 * (u + 3)) ∧ t * (u + 4) = (t + 1) ^ 2 := by
  have h1 : t * u = (t - 1) ^ 2 := by rw [hu]; linear_combination h
  constructor
  · linear_combination (-(t * u + (t - 1) ^ 2) * (t * u + 3 * t) - (t - 1) ^ 4) * h1
  · linear_combination h1

/-- If `y (u + 4) = u² (u + 3)`, then `4 (u + 4) y = 3 u² (u + 4) + u³`: the remainder of `y`
after `3u²/4` is `u³ / (4 (u + 4))`. -/
theorem connected_remainder (u y : R) (hy : y * (u + 4) = u ^ 2 * (u + 3)) :
    4 * (u + 4) * y = 3 * u ^ 2 * (u + 4) + u ^ 3 := by
  linear_combination 4 * hy

end QOU.BraidsAndKnots.BorromeanConnectedPart
