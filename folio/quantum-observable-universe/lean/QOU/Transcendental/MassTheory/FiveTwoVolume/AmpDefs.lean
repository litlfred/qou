import QOU.Transcendental.MassTheory.FiveTwoVolume.Defs
import QOU.Transcendental.MassTheory.FiveTwoVolume.PhaseDefs

/-!
# The amplitude on the upper side of the contour

Archimedean step: none.
-/

set_option autoImplicit false

namespace QOU.Mass.FiveTwoVolume

open Complex

/-- The integrand of the upper side at `z = N τ` without its phase `e^{N Ψ τ}`. -/
noncomputable def amp (N : ℕ) (τ : ℂ) : ℂ := upper N (N * τ) * cexp (-(N * phase τ)) / (cexp (2 * Real.pi * I * (N * τ)) - 1)

end QOU.Mass.FiveTwoVolume
