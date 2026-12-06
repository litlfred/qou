import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination

/-!
# The exact 5₂ saddle-pair collision: the algebra, over any ordered field

Generic part of `QOU.Transcendental.Nuclear.FiveTwoCollisionExact` (bean qou-sdx2). Take `s` standing for
`√2` (`s ^ 2 = 2`) and `r` for `√(8√2 − 11)` (`r ^ 2 = 8 s − 11`). The collision quartic
`E t = t⁴ − 2t³ + 7t² − 6t + 1` has the root `t* = (1 + r)/2`, with `t*(t* − 1) = 2s − 3`, and the unit
cubic solved for `c` at `t*` gives `c* = 3/4 − (5 + 4 s) r / 4`. Nothing numeric is used, and no
square root is taken here: the real instance is in the Transcendental module.
-/

namespace QOU.QBeta.FiveTwoDeformedSaddle

section Algebra
variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]

/-- The collision quartic, over any commutative ring. -/
def collQuarticG {K : Type*} [Field K] (t : K) : K := t ^ 4 - 2 * t ^ 3 + 7 * t ^ 2 - 6 * t + 1

/-- The root of the unit cubic at the collision, given the radical `r`. -/
def collTG (r : K) : K := (1 + r) / 2

/-- `cos φ₀`, given `s` and `r`. -/
def collCosG (s r : K) : K := 3 / 4 - (5 + 4 * s) * r / 4

theorem eleven_le_eight_sqrt_two_of {s : K} (hs0 : 0 ≤ s) (hs : s ^ 2 = 2) : (11 : K) ≤ 8 * s := by
  nlinarith

theorem half_le_collTG {r : K} (hr0 : 0 ≤ r) : (1 / 2 : K) ≤ collTG r := by
  unfold collTG; linarith

/-- `t*` is a root of the collision quartic. -/
theorem collQuarticG_collTG {s r : K} (hs : s ^ 2 = 2) (hr : r ^ 2 = 8 * s - 11) :
    collQuarticG (collTG r) = 0 := by
  unfold collQuarticG collTG
  linear_combination 4 * hs + (r ^ 2 / 16 + s / 2 + 11 / 16) * hr

/-- `t*(t* − 1) = 2s − 3`. -/
theorem collTG_w {s r : K} (hr : r ^ 2 = 8 * s - 11) :
    collTG r ^ 2 - collTG r = 2 * s - 3 := by
  unfold collTG; linear_combination (1 / 4 : K) * hr

/-- The cubic, solved for `c` at `t*`. -/
theorem collCosG_relation {s r : K} (hs : s ^ 2 = 2) (hr : r ^ 2 = 8 * s - 11) :
    2 * collCosG s r * collTG r * (collTG r - 1) = collTG r ^ 3 + collTG r - 1 := by
  unfold collCosG collTG
  linear_combination (-4 * r) * hs + (-(r * s) / 2 - 3 * r / 4) * hr

theorem two_s_sub_three_ne_zero {s : K} (hs0 : 0 ≤ s) (hs : s ^ 2 = 2) : 2 * s - 3 ≠ 0 := by
  intro h
  nlinarith

end Algebra

end QOU.QBeta.FiveTwoDeformedSaddle
