import QOU.Transcendental.QCalculus.ComplexDilogarithm

/-!
# The phase of the single sum of `5₂`

Archimedean step: none.
-/

set_option autoImplicit false

namespace QOU.Mass.FiveTwoVolume

open Complex QOU.MathlibExt

/-- The phase `Ψ τ = πi τ - πi τ² - (3/2πi) Li₂(e^{2πiτ})`. -/
noncomputable def phase (τ : ℂ) : ℂ := Real.pi * I * τ - Real.pi * I * τ ^ 2 - 3 / (2 * Real.pi * I) * cLiTwo (cexp (2 * Real.pi * I * τ))

end QOU.Mass.FiveTwoVolume
