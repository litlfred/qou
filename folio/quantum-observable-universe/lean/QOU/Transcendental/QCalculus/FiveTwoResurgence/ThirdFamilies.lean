import QOU.Transcendental.QCalculus.FiveTwoResurgence.ThirdDefs
import QCalculus.FiveTwoJumpSeries

/-!
# The three functions in the jumps of the third function: definitions

One step towards the Borel transform of the state integral of the knot `5₂`.

Archimedean step: none.
-/

set_option autoImplicit false

namespace QOU.QCalculus.FiveTwoResurgence

open Complex
open QCalculus.FiveTwoStokesQSeries (realSelf realOne realTwo realSelf' realOne' realTwo')

noncomputable section

/-- The functions in the jump of the third function for the knot `5₂`: that of the third saddle point itself, and those of the two
complex saddle points. -/
def fnR (G G' : ℂ → ℂ → ℂ) (z : ℂ) (c : ℝ) : Fin 3 → ℂ → ℂ :=
  ![lf G' 1 (-(I * thirdExpo c)), lf G 0 ((starRingEnd ℂ) (expo z)), lf G' 0 (expo z)]

/-- The first singular points, for the third saddle point of the knot `5₂`. -/
def cenR (z : ℂ) (c : ℝ) : Fin 3 → ℂ :=
  ![2 * Real.pi * I, (starRingEnd ℂ) (expo z) - I * thirdExpo c, -expo z - I * thirdExpo c]

/-- The Stokes constants, for the third saddle point of the knot `5₂`. -/
def facR : Fin 3 → ℕ → ℤ :=
  ![fun n => PowerSeries.coeff (n + 1) (realSelf ℤ), fun n => PowerSeries.coeff n (realOne ℤ),
    fun n => PowerSeries.coeff n (realTwo ℤ)]

/-- The functions in the jump of the third function for the mirror image. -/
def fnR' (G G' : ℂ → ℂ → ℂ) (z : ℂ) (c : ℝ) : Fin 3 → ℂ → ℂ :=
  ![lf G (-1) (I * thirdExpo c), lf G' 0 (expo z), lf G 0 ((starRingEnd ℂ) (expo z))]

/-- The first singular points, for the third saddle point of the mirror image. -/
def cenR' (z : ℂ) (c : ℝ) : Fin 3 → ℂ :=
  ![2 * Real.pi * I, expo z + I * thirdExpo c + 2 * Real.pi * I,
    -(starRingEnd ℂ) (expo z) + I * thirdExpo c + 2 * Real.pi * I]

/-- The Stokes constants, for the third saddle point of the mirror image. -/
def facR' : Fin 3 → ℕ → ℤ :=
  ![fun n => PowerSeries.coeff (n + 1) (realSelf' ℤ), fun n => PowerSeries.coeff (n + 1) (realOne' ℤ),
    fun n => PowerSeries.coeff (n + 1) (realTwo' ℤ)]

/-- The signs for the third saddle point. -/
def sgnR : Fin 3 → ℤˣ := ![-1, 1, -1]

end

end QOU.QCalculus.FiveTwoResurgence
