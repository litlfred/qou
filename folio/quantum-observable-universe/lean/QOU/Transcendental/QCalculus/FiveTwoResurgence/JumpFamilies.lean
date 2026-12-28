import QOU.Transcendental.QCalculus.FiveTwoResurgence.CritDefs
import QCalculus.FiveTwoJumpSeries

/-!
# The three functions in the jumps

One step towards the Borel transform of the state integral of the knot `5₂`.

Archimedean step: T3 shift_series
-/

set_option autoImplicit false

namespace QOU.QCalculus.FiveTwoResurgence

open Complex Set Filter Topology MeasureTheory
open Complex.Faddeev
open FigureEightResurgence (nrm)

open QCalculus.FiveTwoStokesQSeries (selfPlus thirdPlus conjPlus selfMinus thirdMinus conjMinus)

noncomputable section

/-- The functions of the three saddle points in the jump for the mirror image: its own, the third one, the conjugate one. -/
def fnP (G G' : ℂ → ℂ → ℂ) (z : ℂ) (c : ℝ) : Fin 3 → ℂ → ℂ :=
  ![lf G' 0 (expo z), lf G (-1) (I * thirdExpo c), lf G 0 ((starRingEnd ℂ) (expo z))]

/-- The first singular points of the three functions, for the mirror image. -/
def cenP (z : ℂ) (c : ℝ) : Fin 3 → ℂ :=
  ![2 * Real.pi * I, -expo z - I * thirdExpo c, (-(2 * (expo z).re) : ℝ) + 2 * Real.pi * I]

/-- The Stokes constants of the three functions, for the mirror image: entries of `S⁺` divided by `S⁺₀₀`. -/
def facP : Fin 3 → ℕ → ℤ :=
  ![fun n => PowerSeries.coeff (n + 1) (selfPlus ℤ), fun n => PowerSeries.coeff n (thirdPlus ℤ),
    fun n => PowerSeries.coeff (n + 1) (conjPlus ℤ)]

/-- The functions of the three saddle points in the jump for the knot `5₂`. -/
def fnM (G G' : ℂ → ℂ → ℂ) (z : ℂ) (c : ℝ) : Fin 3 → ℂ → ℂ :=
  ![lf G 0 ((starRingEnd ℂ) (expo z)), lf G' 1 (-(I * thirdExpo c)), lf G' 0 (expo z)]

/-- The first singular points of the three functions, for the knot `5₂`. -/
def cenM (z : ℂ) (c : ℝ) : Fin 3 → ℂ :=
  ![2 * Real.pi * I, -(starRingEnd ℂ) (expo z) + I * thirdExpo c + 2 * Real.pi * I,
    (-(2 * (expo z).re) : ℝ) + 2 * Real.pi * I]

/-- The Stokes constants of the three functions, for the knot `5₂`: entries of `S⁻` divided by `S⁻₁₁`. -/
def facM : Fin 3 → ℕ → ℤ :=
  ![fun n => PowerSeries.coeff (n + 1) (selfMinus ℤ), fun n => PowerSeries.coeff (n + 1) (thirdMinus ℤ),
    fun n => PowerSeries.coeff (n + 1) (conjMinus ℤ)]

/-- The signs: `+1` for the function itself, `−1` for the others. -/
def sgn : Fin 3 → ℤˣ := ![1, -1, -1]

end

/-- A power series without constant term, divided by the variable. -/
theorem shift_series {a : ℕ → ℤ} (h0 : a 0 = 0) {x v : ℂ} (hx : x ≠ 0) (h : HasSum (fun n => (a n : ℂ) * x ^ n) v) :
    HasSum (fun n => (a (n + 1) : ℂ) * x ^ n) (v / x) := by
  have := ((hasSum_nat_add_iff' 1).2 h).div_const x
  rw [Finset.sum_range_one, h0, Int.cast_zero, zero_mul, sub_zero] at this
  refine this.congr_fun fun n => ?_
  rw [pow_succ]; field_simp

end QOU.QCalculus.FiveTwoResurgence
