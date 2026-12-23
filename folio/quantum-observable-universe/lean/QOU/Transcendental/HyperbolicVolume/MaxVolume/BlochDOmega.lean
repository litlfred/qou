import QOU.Transcendental.HyperbolicVolume.MaxVolume.AnglePairOmega

set_option autoImplicit false

/-!
# The maximal volume of an ideal tetrahedron: `blochD_ω`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.MaxVolume`.

Archimedean step: T3 `blochD_ω`
-/

open MeasureTheory Complex QOU.FluidDynamics QOU.Archimedean.FiveTermProof
open scoped Real

namespace QOU.HyperbolicVolume
open IdealTetrahedronConcavity BlochWignerLobachevsky ClausenFunctionMathlibFiller

/-- `D(ωReg) = Л(π/3) + Л(π/3) + Л(π/3)`, the value of the chart at the regular angles. -/
theorem blochD_ω : blochD ωReg = volChart (π / 3, π / 3) := by
  rw [blochD_eq_volChart ω_im, anglePair_ω]

end QOU.HyperbolicVolume
