import Mathlib.Data.Complex.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
# Algebraic Palindromic Reduction of the GGM `5₂` Deformed Discriminant

Bean `qou-trns`. Pure `[CommRing R]` / `[Field K]` polynomial core of `QOU.QBeta.FiveTwoDiscriminant`:

1. `discRing` / `disc` is the standard cubic discriminant `18abcd − 4b³d + b²c² − 4ac³ − 27a²d²`
   of the GGM deformed `5₂` curve `x y³ − (x² + 1) y² + (x² + x + 1) y − x`.
2. Palindromic reduction (`disc_eq_Q`): `disc x = x⁴ · Qc (x + 1 / x)` where
   `Qpoly u = u⁴ − 6u³ + 7u² + 6u − 31`.
3. Sign-change evaluations `Q (-2) = 49` and `Q (-1) = -23`.

The archimedean IVT and `Real.sqrt` unit-circle parameterization (`exists_root_Q`, `onCircle`,
`exists_unit_circle_disc_zero`) live in `QOU.Transcendental.Nuclear.FiveTwoDiscriminantReal`
in the same namespace `QOU.QBeta.FiveTwoDiscriminant` (`epic qou-dk7p`).
-/

set_option autoImplicit false

namespace QOU.QBeta.FiveTwoDiscriminant

section GenericRing

variable {R : Type*} [CommRing R]

/-- The GGM deformed `5₂` curve over any commutative ring `R`. -/
def ggmRing (x y : R) : R := x * y ^ 3 - (x ^ 2 + 1) * y ^ 2 + (x ^ 2 + x + 1) * y - x

/-- Palindromic `y`-discriminant of `ggmRing` over any commutative ring `R`. -/
def discRing (x : R) : R :=
  x ^ 8 - 6 * x ^ 7 + 11 * x ^ 6 - 12 * x ^ 5 - 11 * x ^ 4 - 12 * x ^ 3 + 11 * x ^ 2 - 6 * x + 1

/-- Palindromic quartic `Q(u) = u⁴ − 6u³ + 7u² + 6u − 31` over any commutative ring `R`. -/
def Qpoly (u : R) : R := u ^ 4 - 6 * u ^ 3 + 7 * u ^ 2 + 6 * u - 31

theorem discRing_eq_cubic_formula (x : R) :
    18 * x * (-(x ^ 2 + 1)) * (x ^ 2 + x + 1) * (-x)
        - 4 * (-(x ^ 2 + 1)) ^ 3 * (-x)
        + (-(x ^ 2 + 1)) ^ 2 * (x ^ 2 + x + 1) ^ 2
        - 4 * x * (x ^ 2 + x + 1) ^ 3
        - 27 * x ^ 2 * (-x) ^ 2 = discRing x := by
  unfold discRing; ring

end GenericRing

/-- The GGM deformed `5₂` curve as a cubic in `y` over `ℂ`. -/
noncomputable def ggm (x y : ℂ) : ℂ := x * y ^ 3 - (x ^ 2 + 1) * y ^ 2 + (x ^ 2 + x + 1) * y - x

/-- `disc_y` of `ggm`, expanded over `ℂ`. -/
noncomputable def disc (x : ℂ) : ℂ :=
  x ^ 8 - 6 * x ^ 7 + 11 * x ^ 6 - 12 * x ^ 5 - 11 * x ^ 4 - 12 * x ^ 3 + 11 * x ^ 2 - 6 * x + 1

/-- `disc` equals the standard cubic discriminant of `ggm`. -/
theorem disc_eq_cubic_formula (x : ℂ) :
    18 * x * (-(x ^ 2 + 1)) * (x ^ 2 + x + 1) * (-x)
        - 4 * (-(x ^ 2 + 1)) ^ 3 * (-x)
        + (-(x ^ 2 + 1)) ^ 2 * (x ^ 2 + x + 1) ^ 2
        - 4 * x * (x ^ 2 + x + 1) ^ 3
        - 27 * x ^ 2 * (-x) ^ 2 = disc x := by
  unfold disc; ring

/-- At `x = 1` the curve is the `5₂` polynomial and the discriminant is `−23`. -/
theorem disc_one : disc 1 = -23 := by unfold disc; norm_num

theorem ggm_one (y : ℂ) : ggm 1 y = y ^ 3 - 2 * y ^ 2 + 3 * y - 1 := by unfold ggm; ring

/-- The palindromic reduction, over `ℂ`. -/
noncomputable def Qc (u : ℂ) : ℂ := u ^ 4 - 6 * u ^ 3 + 7 * u ^ 2 + 6 * u - 31

/-- The palindromic reduction, over `ℝ`. -/
noncomputable def Q (u : ℝ) : ℝ := u ^ 4 - 6 * u ^ 3 + 7 * u ^ 2 + 6 * u - 31

/-- **The palindromic reduction:** `disc x = x⁴ · Q(x + 1/x)`. -/
theorem disc_eq_Q {x : ℂ} (hx : x ≠ 0) : disc x = x ^ 4 * Qc (x + 1 / x) := by
  have hmul : (x + 1 / x) * x = x ^ 2 + 1 := by rw [add_mul, one_div_mul_cancel hx, sq]
  unfold disc Qc
  calc x ^ 8 - 6 * x ^ 7 + 11 * x ^ 6 - 12 * x ^ 5 - 11 * x ^ 4 - 12 * x ^ 3 + 11 * x ^ 2 - 6 * x + 1
      = (x ^ 2 + 1) ^ 4 - 6 * x * (x ^ 2 + 1) ^ 3 + 7 * x ^ 2 * (x ^ 2 + 1) ^ 2
        + 6 * x ^ 3 * (x ^ 2 + 1) - 31 * x ^ 4 := by ring
    _ = ((x + 1 / x) * x) ^ 4 - 6 * x * ((x + 1 / x) * x) ^ 3 + 7 * x ^ 2 * ((x + 1 / x) * x) ^ 2
        + 6 * x ^ 3 * ((x + 1 / x) * x) - 31 * x ^ 4 := by rw [hmul]
    _ = x ^ 4 * ((x + 1 / x) ^ 4 - 6 * (x + 1 / x) ^ 3 + 7 * (x + 1 / x) ^ 2
        + 6 * (x + 1 / x) - 31) := by ring

theorem Qc_ofReal (u : ℝ) : Qc (u : ℂ) = (Q u : ℂ) := by
  unfold Qc Q; push_cast; ring

theorem Q_neg_two : Q (-2) = 49 := by unfold Q; norm_num

theorem Q_neg_one : Q (-1) = -23 := by unfold Q; norm_num

end QOU.QBeta.FiveTwoDiscriminant
