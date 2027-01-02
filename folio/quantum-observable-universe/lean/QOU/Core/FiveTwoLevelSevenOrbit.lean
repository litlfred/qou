/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import Mathlib.Tactic
import QOU.Core.FiveTwoLevelSevenBridge

set_option autoImplicit false

/-!
# The level-7 orbit with its signs, over an ordered commutative ring

`levelSeven_orbit_data`: over an ordered commutative ring, for a root `x` of
`x³ − 2x² − x + 1` with `1 < 2x` and `x < 1` and inverse witnesses `x·u = 1`, `(1−x)·w = 1`,
the three negated orbit members `(1−x)u`, `−w`, `−x` are level-7 roots with the signs the
transcendental half needs. Over `ℝ` take `u = 1/x`, `w = 1/(1−x)`.

Moved out of `QOU.Transcendental.Nuclear.FiveTwoLevelSevenBridge` (strangler ratchet
`transcendental-per-theorem`). It sits beside the algebra of the cubic in
`QOU.Core.FiveTwoLevelSevenBridge` (`levelSeven_of_neg`), in the same namespace.
-/

namespace QOU.QBeta.FiveTwoDeformedSaddle

section Ordered

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **The orbit, packaged with the signs `corr_sum_eq_neg_pi_sq` needs.**

For a root `x` of `x³ − 2x² − x + 1` with `1/2 < x < 1` (written `1 < 2x`), and inverse
witnesses `x·u = 1`, `(1−x)·w = 1`, the three negated orbit members are level-7 roots:
`(1−x)/x = (1−x)u` lies in `(0,1)`, and `−1/(1−x) = −w`, `−x` are negative with `1 + y ≠ 0`.
Over `ℝ` with `u = 1/x`, `w = 1/(1−x)` this is the statement formerly proved over `ℝ` in
`QOU.Transcendental.Nuclear.FiveTwoLevelSevenBridge`. -/
theorem levelSeven_orbit_data {x u w : R} (hx : x ^ 3 - 2 * x ^ 2 - x + 1 = 0)
    (hlo : 1 < 2 * x) (hhi : x < 1) (hu : x * u = 1) (hw : (1 - x) * w = 1) :
    ((1 - x) * u) ^ 3 + 2 * ((1 - x) * u) ^ 2 - ((1 - x) * u) - 1 = 0 ∧
    (-w) ^ 3 + 2 * (-w) ^ 2 - (-w) - 1 = 0 ∧
    (-x) ^ 3 + 2 * (-x) ^ 2 - (-x) - 1 = 0 ∧
    0 < (1 - x) * u ∧ (1 - x) * u < 1 ∧
    -w < 0 ∧ -x < 0 ∧
    1 + -w ≠ 0 ∧ 1 + -x ≠ 0 := by
  have hx0 : 0 < x := by linarith
  have h1x : 0 < 1 - x := by linarith
  have hu0 : 0 < u := pos_of_mul_pos_right (by rw [hu]; exact one_pos) hx0.le
  have hw0 : 0 < w := pos_of_mul_pos_right (by rw [hw]; exact one_pos) h1x.le
  refine ⟨?_, ?_, levelSeven_of_neg hx, mul_pos h1x hu0, ?_, by linarith, by linarith, ?_,
    by linarith⟩
  · linear_combination u ^ 3 * hx + (-2 * x ^ 2 * u ^ 2 + 5 * x * u ^ 2 - 2 * u ^ 2 + u + 1) * hu
  · linear_combination w ^ 3 * hx
      + (x ^ 2 * w ^ 2 - x * w ^ 2 - x * w - 2 * w ^ 2 + 1) * hw
  · have : (1 - x) * u < x * u := mul_lt_mul_of_pos_right (by linarith) hu0
    linarith
  · intro h
    have hw1 : w = 1 := by linarith
    rw [hw1, mul_one] at hw
    linarith

end Ordered

end QOU.QBeta.FiveTwoDeformedSaddle
