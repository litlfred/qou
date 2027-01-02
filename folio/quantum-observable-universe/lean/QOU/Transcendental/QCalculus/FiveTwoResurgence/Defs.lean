import QOU.Transcendental.QCalculus.FigureEightResurgence.Defs
import QOU.Transcendental.QCalculus.FigureEightResurgence.SectorDefs

/-!
# The normalised state integrals of `5₂`: definitions

One step towards the Borel transform of the state integral of the knot `5₂`.

Archimedean step: none.
-/

set_option autoImplicit false

namespace QOU.QCalculus.FiveTwoResurgence

open Complex

noncomputable section

/-- A square root of the cube of the normalising factor. -/
def half (b : ℂ) : ℂ := exp (-(Real.pi * I * ((b ^ 2 + b⁻¹ ^ 2 + 3) / 4)))

/-- The normalised state integral at `ζ = m/b`. -/
def st (G : ℂ → ℂ → ℂ) (m : ℤ) (b : ℂ) : ℂ := half b * G (m * b⁻¹) b

end

end QOU.QCalculus.FiveTwoResurgence
