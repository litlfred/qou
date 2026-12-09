import Mathlib.Algebra.Ring.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

set_option autoImplicit false

/-!
# `QOU.QBeta.PhibSaddleA1CommRing` — Division-Free `[CommRing R]` Saddle 2-Loop Arithmetic

Stage-`T2` (`[CommRing R]`, zero `[Field]`, zero `field_simp`, zero fractions, zero `ℝ`/`ℂ`)
algebraic core extracted from `QOU.Transcendental.Nuclear.PhibSaddleA1Exact` (`qou-dk7p` / `qou-tnz0`).

Given ring symbols `s, i : R` satisfying `s ^ 2 = 3` and `i ^ 2 = -1`, define the denominator-cleared
derivative and 2-loop elements:
* `v2Cleared2 = 3 - s * i` (representing `2 * V₂`),
* `v3Cleared1 = 2 + 3 * s * i` (representing `V₃`),
* `v4Cleared2 = -39 + 3 * s * i` (representing `2 * V₄`),
* `a1Cleared108 = 36 + 17 * s * i` (representing `108 * A₁`).

Over any commutative ring `R`, `9 * (3 * v4Cleared2 * v2Cleared2 - 20 * v3Cleared1 ^ 2) =
v2Cleared2 ^ 3 * a1Cleared108`, with norms `v2Cleared2 * (3 + s * i) = 12` and
`v3Cleared1 * (2 - 3 * s * i) = 31`.
-/

namespace QOU.QBeta.PhibSaddleA1CommRing

/-- Cleared second derivative `2 * V₂ = 3 - s * i`. -/
def v2Cleared2 {R : Type*} [CommRing R] (s i : R) : R :=
  3 - s * i

/-- Cleared third derivative `V₃ = 2 + 3 * s * i`. -/
def v3Cleared1 {R : Type*} [CommRing R] (s i : R) : R :=
  2 + 3 * s * i

/-- Cleared fourth derivative `2 * V₄ = -39 + 3 * s * i`. -/
def v4Cleared2 {R : Type*} [CommRing R] (s i : R) : R :=
  -39 + 3 * s * i

/-- Cleared 2-loop coefficient `108 * A₁ = 36 + 17 * s * i`. -/
def a1Cleared108 {R : Type*} [CommRing R] (s i : R) : R :=
  36 + 17 * s * i

/-- Exact norm identity `(3 - s * i)(3 + s * i) = 12` whenever `s ^ 2 = 3` and `i ^ 2 = -1`. -/
theorem v2Cleared2_norm_twelve {R : Type*} [CommRing R] {s i : R}
    (hs : s ^ 2 = 3) (hi : i ^ 2 = -1) :
    v2Cleared2 s i * (3 + s * i) = 12 := by
  unfold v2Cleared2
  linear_combination (-i ^ 2) * hs - 3 * hi

/-- Exact norm identity `(2 + 3 * s * i)(2 - 3 * s * i) = 31` whenever `s ^ 2 = 3` and `i ^ 2 = -1`. -/
theorem v3Cleared1_norm_thirty_one {R : Type*} [CommRing R] {s i : R}
    (hs : s ^ 2 = 3) (hi : i ^ 2 = -1) :
    v3Cleared1 s i * (2 - 3 * s * i) = 31 := by
  unfold v3Cleared1
  linear_combination (-9 * i ^ 2) * hs - 27 * hi

/-- Cube simplification `(3 - s * i) ^ 3 = -24 * s * i` whenever `s ^ 2 = 3` and `i ^ 2 = -1`. -/
theorem v2Cleared2_cube {R : Type*} [CommRing R] {s i : R}
    (hs : s ^ 2 = 3) (hi : i ^ 2 = -1) :
    v2Cleared2 s i ^ 3 = -24 * s * i := by
  unfold v2Cleared2
  linear_combination (-s * i ^ 3 + 9 * i ^ 2) * hs + (-3 * s * i + 27) * hi

/-- Division-free `[CommRing R]` 2-loop identity
`9 * (3 * v4Cleared2 * v2Cleared2 - 20 * v3Cleared1 ^ 2) = v2Cleared2 ^ 3 * a1Cleared108`. -/
theorem phib_a1_cleared_core_identity {R : Type*} [CommRing R] {s i : R}
    (hs : s ^ 2 = 3) (hi : i ^ 2 = -1) :
    9 * (3 * v4Cleared2 s i * v2Cleared2 s i - 20 * v3Cleared1 s i ^ 2) =
      v2Cleared2 s i ^ 3 * a1Cleared108 s i := by
  unfold v2Cleared2 v3Cleared1 v4Cleared2 a1Cleared108
  linear_combination
    (17 * i ^ 4 * s ^ 2 + 51 * i ^ 4 - 117 * i ^ 3 * s - 1566 * i ^ 2) * hs +
      (153 * i ^ 2 - 351 * i * s - 4851) * hi

end QOU.QBeta.PhibSaddleA1CommRing
