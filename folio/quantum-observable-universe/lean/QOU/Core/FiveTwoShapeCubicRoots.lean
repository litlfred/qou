import QOU.Core.FiveTwoSaddleCubic
import Mathlib.Tactic.LinearCombination

/-!
# Three different roots of the `5₂` shape cubic add up to one

`z³ − z² + 1` is the shape cubic of the `5₂` knot complement. In an integral domain, any three
different roots of it have sum `1` (Vieta's formula, here without splitting the polynomial).
So a root is determined by two others, and the cubic has at most three roots.
-/

namespace QOU.Core.FiveTwoShapeCubicRoots

open QOU.Core.FiveTwoSaddleCubic

variable {R : Type*} [CommRing R] [IsDomain R]

/-- Two different roots `x`, `y` satisfy `x² + x y + y² = x + y`. -/
theorem sq_add_mul_add_sq {x y : R} (hx : fiveTwoShapeCubic x = 0) (hy : fiveTwoShapeCubic y = 0)
    (h : x ≠ y) : x ^ 2 + x * y + y ^ 2 = x + y := by
  unfold fiveTwoShapeCubic at hx hy
  refine sub_eq_zero.mp ((mul_eq_zero.mp ?_).resolve_left (sub_ne_zero.mpr h))
  linear_combination hx - hy

/-- **Three different roots have sum `1`.** -/
theorem add_add_eq_one {x y z : R} (hx : fiveTwoShapeCubic x = 0) (hy : fiveTwoShapeCubic y = 0)
    (hz : fiveTwoShapeCubic z = 0) (hxy : x ≠ y) (hxz : x ≠ z) (hyz : y ≠ z) :
    x + y + z = 1 := by
  have h₁ := sq_add_mul_add_sq hx hy hxy
  have h₂ := sq_add_mul_add_sq hx hz hxz
  refine sub_eq_zero.mp ((mul_eq_zero.mp ?_).resolve_left (sub_ne_zero.mpr hyz))
  linear_combination h₁ - h₂

end QOU.Core.FiveTwoShapeCubicRoots
