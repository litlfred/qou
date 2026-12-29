import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# QOU.Core.FiveTwoShapeRoot — the 5₂ shape from its cubic and a formal discriminant root

The 5₂ knot's geometric shape is `y₁ = (2 − t)/2 + (s/2)·i`, where `t` is the real root
of the cubic `t³ − 2t² + 3t − 1 = 0` and `s` is a non-negative square root of the
discriminant-type quantity `3t² − 4t + 8`. The third tetrahedral parameter
`z = 1 − y₁⁻¹` has `Re z = (t² − 2t + 2)/2` and `Im z = t·s/2`.

This file works over a linearly ordered commutative ring `R` (`CommRing`, `LinearOrder`,
`IsStrictOrderedRing`). The root `t` and the square root `s` are formal: `RootData R`
carries `t`, `s`, the cubic, `0 < t < 1`, `0 ≤ s` and `s ^ 2 = 3t² − 4t + 8`. All
denominators are cleared, so no division is needed. Proved here:

* the rational bracket `2/5 < t < 9/20` (as `2 < 5t`, `20t < 9`);
* `Im z < Re z`, as `t·s < t² − 2t + 2`;
* `Re y₁ < Im y₁`, as `2 − t < s`;
* `13/10 < Im y₁ < 33/25`, as `13 < 5s` and `25s < 66`;
* with `x = t² − 2t + 2` and `y = t·s`, so `2z = x + y·i`: `0 < x`, `0 < y`, `y < x`,
  `x² < 3y²` (the argument of `z` lies between `π/6` and `π/4`) and `3x < 4`
  (that is `Re z < 2/3`, which rests on `3/7 < t`).

Over any commutative ring, with no order:

* `z³ = z − 1` for `z = 1 − y₁⁻¹`, and `z⁹ = −3z² + 4z − 2`;
* with a formal `i`, `i² = −1`: `y₁` times `t(2 − t − s·i)/2` is `1` (`shape_mul_inv`), and
  `4z⁹ = (−3(x² − y²) + 8x − 8) + y(8 − 6x)·i` (`four_mul_pow_nine`), so the sign of
  `Im z⁹` is the sign of `4 − 3x`.

Extracted from `QOU.Transcendental.BraidKnotOctonion.FiveTwoNinthPower` and
`...FiveTwoShapeBounds`, where `fiveTwoShape` is built with `Real.sqrt`. The one bridge
is `QOU.Knot.FiveTwoShapeBounds.fiveTwoRootData : RootData ℝ`, with `t := realRoot` and
`s := Real.sqrt (3t² − 4t + 8)`; its `s ^ 2` field is `Real.sq_sqrt`.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.Core.FiveTwoShapeRoot

section Ring

variable {A : Type*} [CommRing A]

/-- `z³ = z − 1` for `z = 1 − y⁻¹`, where `y³ − 2y² + 3y − 1 = 0`. The inverse is stated as
`y (1 − z) = 1`; the claim is the cubic of `y` times `(1 − z)³`. -/
theorem landen_cubic {y z : A} (hyz : y * (1 - z) = 1)
    (hy : y ^ 3 - 2 * y ^ 2 + 3 * y - 1 = 0) : z ^ 3 - z + 1 = 0 := by
  have h2 : y ^ 2 * (1 - z) ^ 2 = 1 := by rw [← mul_pow, hyz, one_pow]
  have h3 : y ^ 3 * (1 - z) ^ 3 = 1 := by rw [← mul_pow, hyz, one_pow]
  linear_combination (1 - z) ^ 3 * hy - h3 + 2 * (1 - z) * h2 - 3 * (1 - z) ^ 2 * hyz

/-- `z⁹ = −3z² + 4z − 2` when `z³ = z − 1`: cube the relation and reduce once more. -/
theorem pow_nine {z : A} (h : z ^ 3 - z + 1 = 0) : z ^ 9 = -3 * z ^ 2 + 4 * z - 2 := by
  linear_combination (z ^ 6 + z ^ 4 - z ^ 3 + z ^ 2 - 2 * z + 2) * h

/-- The inverse of the shape, denominators cleared. If `2y = (2 − t) + s·i` and
`2w = t((2 − t) − s·i)` with `i² = −1`, `s² = 3t² − 4t + 8` and `t` a root of the cubic, then
`4(y w) = 4`: the product is `t((2 − t)² + s²) = 4(t³ − 2t² + 3t)`. -/
theorem shape_mul_inv {i t s y w : A} (hi : i ^ 2 = -1)
    (ht : t ^ 3 - 2 * t ^ 2 + 3 * t - 1 = 0) (hs : s ^ 2 = 3 * t ^ 2 - 4 * t + 8)
    (hy : 2 * y = (2 - t) + s * i) (hw : 2 * w = t * ((2 - t) - s * i)) :
    4 * (y * w) = 4 := by
  linear_combination 2 * w * hy + (2 - t + s * i) * hw - t * s ^ 2 * hi + t * hs + 4 * ht

/-- The real and imaginary parts of `4z⁹` when `2z = x + y·i`, `i² = −1` and `z³ = z − 1`. -/
theorem four_mul_pow_nine {i x y z : A} (hi : i ^ 2 = -1) (hz : z ^ 3 - z + 1 = 0)
    (h : 2 * z = x + y * i) :
    4 * z ^ 9 = (-3 * (x ^ 2 - y ^ 2) + 8 * x - 8) + y * (8 - 6 * x) * i := by
  linear_combination 4 * pow_nine hz + (-3 * (2 * z + x + y * i) + 8) * h - 3 * y ^ 2 * hi

end Ring

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- The 5₂ root data over an ordered commutative ring: the real root `t` of
`t³ − 2t² + 3t − 1`, in `(0, 1)`, and a non-negative formal square root `s` of
`3t² − 4t + 8`. -/
structure RootData (R : Type*) [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] where
  t : R
  s : R
  cubic : t ^ 3 - 2 * t ^ 2 + 3 * t - 1 = 0
  t_pos : 0 < t
  t_lt_one : t < 1
  s_nonneg : 0 ≤ s
  s_sq : s ^ 2 = 3 * t ^ 2 - 4 * t + 8

namespace RootData

variable (d : RootData R)

/-- `2/5 < t`: the cubic is increasing and negative at `2/5`. -/
theorem two_lt_five_t : 2 < 5 * d.t := by
  have hc := d.cubic
  have h0 := d.t_pos
  by_contra h
  push_neg at h
  nlinarith [sq_nonneg d.t, sq_nonneg (5 * d.t - 2), sq_nonneg (5 * d.t + 2),
    mul_nonneg h0.le (sub_nonneg.2 h)]

/-- `t < 9/20`: the cubic is increasing and positive at `9/20`. -/
theorem twenty_t_lt_nine : 20 * d.t < 9 := by
  have hc := d.cubic
  have h1 := d.t_lt_one
  have h0 := d.t_pos
  by_contra h
  push_neg at h
  nlinarith [sq_nonneg d.t, sq_nonneg (20 * d.t - 9), sq_nonneg (20 * d.t + 9),
    mul_nonneg h0.le (sub_nonneg.2 h)]

/-- `0 < s`: the radicand `3t² − 4t + 8 = 3(t − 2/3)² + 20/3` is positive. -/
theorem s_pos : 0 < d.s := by
  rcases d.s_nonneg.lt_or_eq with h | h
  · exact h
  · have := d.s_sq
    rw [← h] at this
    nlinarith [sq_nonneg (3 * d.t - 2)]

/-- **`Im z < Re z`**, cleared: `t·s < t² − 2t + 2`. The difference of squares is
`(−2t² + 2t) + (−2t − 4)·(cubic)`, positive on `(0, 1)`. -/
theorem t_mul_s_lt : d.t * d.s < d.t ^ 2 - 2 * d.t + 2 := by
  have hc := d.cubic
  have hs := d.s_sq
  have h0 := d.t_pos
  have h1 := d.t_lt_one
  have hb : 0 < d.t ^ 2 - 2 * d.t + 2 := by nlinarith [sq_nonneg (d.t - 1)]
  have hsq : (d.t * d.s) ^ 2 < (d.t ^ 2 - 2 * d.t + 2) ^ 2 := by
    have e : (d.t ^ 2 - 2 * d.t + 2) ^ 2 - (d.t * d.s) ^ 2
        = (-2 * d.t ^ 2 + 2 * d.t) + (-2 * d.t - 4) *
          (d.t ^ 3 - 2 * d.t ^ 2 + 3 * d.t - 1) := by
      rw [mul_pow, hs]; ring
    rw [hc, mul_zero, add_zero] at e
    nlinarith [mul_pos h0 (sub_pos.2 h1)]
  exact lt_of_pow_lt_pow_left₀ 2 hb.le hsq

/-- **`Re y₁ < Im y₁`**, cleared: `2 − t < s`, since `s² − (2 − t)² = 2t² + 4`. -/
theorem two_sub_t_lt_s : 2 - d.t < d.s := by
  have hs := d.s_sq
  have hsq : (2 - d.t) ^ 2 < d.s ^ 2 := by rw [hs]; nlinarith [sq_nonneg d.t]
  exact lt_of_pow_lt_pow_left₀ 2 d.s_nonneg hsq

/-- **`13/10 < Im y₁ < 33/25`**, cleared: `13 < 5s` and `25s < 66`. From the bracket on
`t`, `170 < 25·(3t² − 4t + 8)` and `10·(3t² − 4t + 8) < 69`. -/
theorem s_bounds : 13 < 5 * d.s ∧ 25 * d.s < 66 := by
  have hs := d.s_sq
  have hlo := d.two_lt_five_t
  have hhi := d.twenty_t_lt_nine
  have hsp := d.s_pos
  have r1 : 170 < 25 * (3 * d.t ^ 2 - 4 * d.t + 8) := by
    nlinarith [sq_nonneg (20 * d.t - 9)]
  have r2 : 10 * (3 * d.t ^ 2 - 4 * d.t + 8) < 69 := by
    nlinarith [mul_pos (sub_pos.2 hlo) (sub_pos.2 hhi)]
  constructor
  · have hsq : (13 : R) ^ 2 < (5 * d.s) ^ 2 := by rw [mul_pow, hs]; linarith
    exact lt_of_pow_lt_pow_left₀ 2 (by positivity) hsq
  · have hsq : (25 * d.s) ^ 2 < (66 : R) ^ 2 := by rw [mul_pow, hs]; linarith
    exact lt_of_pow_lt_pow_left₀ 2 (by norm_num) hsq

/-- `3/7 < t`. The bracket `2/5 < t` is not enough for `three_x_lt_four`. -/
theorem three_lt_seven_t : 3 < 7 * d.t := by
  have hc := d.cubic
  have h0 := d.t_pos
  by_contra h
  push_neg at h
  nlinarith [sq_nonneg d.t, sq_nonneg (7 * d.t - 3), sq_nonneg (7 * d.t + 3),
    mul_nonneg h0.le (sub_nonneg.2 h)]

/-- `x = 2 Re z = t² − 2t + 2`, for `z = 1 − y₁⁻¹`. -/
def x : R := d.t ^ 2 - 2 * d.t + 2

/-- `y = 2 Im z = t·s`, for `z = 1 − y₁⁻¹`. -/
def y : R := d.t * d.s

theorem x_pos : 0 < d.x := by
  unfold x; nlinarith [sq_nonneg (d.t - 1)]

theorem y_pos : 0 < d.y := mul_pos d.t_pos d.s_pos

/-- `Im z < Re z`. -/
theorem y_lt_x : d.y < d.x := d.t_mul_s_lt

/-- `Re z < √3·Im z`, squared: `3y² − x² = (8t² − 8t + 4) + (8t + 8)·(cubic)`, and
`8t² − 8t + 4 = 2(2t − 1)² + 2`. -/
theorem x_sq_lt : d.x ^ 2 < 3 * d.y ^ 2 := by
  have e : 3 * d.y ^ 2 - d.x ^ 2 = 2 * (2 * d.t - 1) ^ 2 + 2 := by
    unfold x y
    linear_combination 3 * d.t ^ 2 * d.s_sq + (8 * d.t + 8) * d.cubic
  nlinarith [sq_nonneg (2 * d.t - 1)]

/-- `Re z < 2/3`: `4 − 3x = −3t² + 6t − 2`, positive for `3/7 < t < 9/20`. -/
theorem three_x_lt_four : 3 * d.x < 4 := by
  have hlo := d.three_lt_seven_t
  have hhi := d.twenty_t_lt_nine
  unfold x
  nlinarith [mul_pos (sub_pos.2 hlo) (sub_pos.2 hhi)]

end RootData

end QOU.Core.FiveTwoShapeRoot
