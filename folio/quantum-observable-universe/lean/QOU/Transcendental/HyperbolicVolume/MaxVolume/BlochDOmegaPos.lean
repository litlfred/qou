import QOU.Transcendental.HyperbolicVolume.MaxVolume.BlochDOmega

set_option autoImplicit false

/-!
# The maximal volume of an ideal tetrahedron: `blochD_ω_pos`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.MaxVolume`.

Archimedean step: T3 `blochD_ω_pos`
-/

open MeasureTheory Complex QOU.FluidDynamics QOU.Archimedean.FiveTermProof
open scoped Real

namespace QOU.HyperbolicVolume
open IdealTetrahedronConcavity BlochWignerLobachevsky ClausenFunctionMathlibFiller

theorem blochD_ω_pos : 0 < blochD ωReg := blochD_pos' ω_im

end QOU.HyperbolicVolume
