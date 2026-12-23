import QOU.Transcendental.HyperbolicVolume.MaxVolume.OmegaEq

set_option autoImplicit false

/-!
# The maximal volume of an ideal tetrahedron: `ω_im`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.MaxVolume`.

Archimedean step: T3 `ω_im`
-/

open MeasureTheory Complex QOU.FluidDynamics QOU.Archimedean.FiveTermProof
open scoped Real

namespace QOU.HyperbolicVolume
open IdealTetrahedronConcavity BlochWignerLobachevsky ClausenFunctionMathlibFiller

theorem ω_im : 0 < ωReg.im := by
  rw [ω_eq]; simp

end QOU.HyperbolicVolume
