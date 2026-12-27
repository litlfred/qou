import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

set_option autoImplicit false

/-!
# The trace bound behind `Re tr U ≥ -3/2` on `SU(3)`, over any ordered ring

Let `x = (a, b)` and `y = (c, d)` lie on the unit circle, multiplied as complex numbers. The real
part of `x + y + (x y)⁻¹` is `a + c + (a c - b d)`, and

  `2 (a + c + (a c - b d)) + 3 = (1 + a + c)² + (b - d)²`,

the squared modulus of `1 + x + y⁻¹`. No division and no analysis is used.
-/

namespace CircleTraceBound

variable {R : Type*} [CommRing R]

theorem two_mul_re_trace_add_three {a b c d : R} (hx : a * a + b * b = 1)
    (hy : c * c + d * d = 1) :
    2 * (a + c + (a * c - b * d)) + 3 = (1 + a + c) ^ 2 + (b - d) ^ 2 := by
  have h : (1 + a + c) ^ 2 + (b - d) ^ 2 =
      1 + (a * a + b * b) + (c * c + d * d) + 2 * (a + c + (a * c - b * d)) := by ring
  rw [h, hx, hy]; ring

theorem neg_three_le_two_mul_re_trace [LinearOrder R] [IsStrictOrderedRing R] {a b c d : R}
    (hx : a * a + b * b = 1) (hy : c * c + d * d = 1) :
    -3 ≤ 2 * (a + c + (a * c - b * d)) := by
  have h := two_mul_re_trace_add_three hx hy
  linarith [sq_nonneg (1 + a + c), sq_nonneg (b - d)]

end CircleTraceBound
