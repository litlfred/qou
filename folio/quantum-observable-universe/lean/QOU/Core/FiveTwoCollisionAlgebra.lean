import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination

/-!
# The exact 5₂ saddle-pair collision: the algebra, over any ordered commutative ring

Generic part of `QOU.Transcendental.Nuclear.FiveTwoCollisionExact` (bean qou-sdx2). Take `s` standing for
`√2` (`s ^ 2 = 2`) and `r` for `√(8√2 − 11)` (`r ^ 2 = 8 s − 11`). The collision quartic
`E t = t⁴ − 2t³ + 7t² − 6t + 1` has the root `t* = (1 + r)/2` (stated as `2 t = 1 + r`), with `t*(t* − 1) = 2s − 3`, and the unit
cubic solved for `c` at `t*` gives `c* = 3/4 − (5 + 4 s) r / 4` (stated as `4 c = 3 − (5 + 4 s) r`, no division). Nothing numeric is used, and no
square root is taken here: the real instance is in the Transcendental module.
-/

namespace QOU.QBeta.FiveTwoDeformedSaddle

section Algebra
variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- The collision quartic, over any commutative ring. -/
def collQuarticG {K : Type*} [CommRing K] (t : K) : K :=
  t ^ 4 - 2 * t ^ 3 + 7 * t ^ 2 - 6 * t + 1

theorem eleven_le_eight_sqrt_two_of {s : K} (hs0 : 0 ≤ s) (hs : s ^ 2 = 2) : (11 : K) ≤ 8 * s := by
  nlinarith

/-- `t* ≥ 1/2`, i.e. `1 ≤ 2 t*`, where `2 t* = 1 + r`. -/
theorem one_le_two_mul_collT {t r : K} (ht : 2 * t = 1 + r) (hr0 : 0 ≤ r) : 1 ≤ 2 * t := by
  linarith

/-- `t*` is a root of the collision quartic (`2 t = 1 + r`). -/
theorem collQuarticG_of {s r t : K} (hs : s ^ 2 = 2) (hr : r ^ 2 = 8 * s - 11)
    (ht : 2 * t = 1 + r) : collQuarticG t = 0 := by
  unfold collQuarticG
  have h : 16 * (t ^ 4 - 2 * t ^ 3 + 7 * t ^ 2 - 6 * t + 1) = 0 := by
    linear_combination (r ^ 2 + 8 * s + 11) * hr + 64 * hs +
      (r ^ 3 + 2 * r ^ 2 * t - r ^ 2 + 4 * r * t ^ 2 - 4 * r * t + 23 * r + 8 * t ^ 3
        - 12 * t ^ 2 + 50 * t - 23) * ht
  linarith

/-- `t*(t* − 1) = 2s − 3`. -/
theorem collT_w {s r t : K} (hr : r ^ 2 = 8 * s - 11) (ht : 2 * t = 1 + r) :
    t ^ 2 - t = 2 * s - 3 := by
  have h : 4 * (t ^ 2 - t - (2 * s - 3)) = 0 := by
    linear_combination (2 * t - 1 + r) * ht + hr
  linarith

/-- The cubic, solved for `c` at `t*` (`2 t = 1 + r`, `4 c = 3 − (5 + 4 s) r`). -/
theorem collCos_relation {s r t c : K} (hs : s ^ 2 = 2) (hr : r ^ 2 = 8 * s - 11)
    (ht : 2 * t = 1 + r) (hc : 4 * c = 3 - (5 + 4 * s) * r) :
    2 * c * t * (t - 1) = t ^ 3 + t - 1 := by
  have h : 16 * (2 * c * t * (t - 1) - (t ^ 3 + t - 1)) = 0 := by
    linear_combination (8 * t * (t - 1)) * hc +
      (-8 * r ^ 2 * s - 12 * r ^ 2 - 16 * r * s * t + 8 * r * s - 24 * r * t + 12 * r
        - 8 * t ^ 2 + 8 * t - 16) * ht + (r * (-8 * s - 12)) * hr + (-64 * r) * hs
  linarith

theorem two_s_sub_three_ne_zero {s : K} (hs0 : 0 ≤ s) (hs : s ^ 2 = 2) : 2 * s - 3 ≠ 0 := by
  intro h
  nlinarith

end Algebra

end QOU.QBeta.FiveTwoDeformedSaddle
