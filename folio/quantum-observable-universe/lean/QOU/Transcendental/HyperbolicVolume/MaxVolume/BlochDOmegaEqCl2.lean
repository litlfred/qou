import QOU.Transcendental.HyperbolicVolume.MaxVolume.VolIdealTetLe

set_option autoImplicit false

/-!
# The maximal volume of an ideal tetrahedron: `blochD_ω_eq_Cl_2`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.MaxVolume`.

Archimedean step: T3 `blochD_ω_eq_Cl_2`
-/

open MeasureTheory Complex QOU.FluidDynamics QOU.Archimedean.FiveTermProof
open scoped Real

namespace QOU.HyperbolicVolume
open IdealTetrahedronConcavity BlochWignerLobachevsky ClausenFunctionMathlibFiller

theorem blochD_ω_eq_Cl_2 : blochD ωReg = Cl_2 (π / 3) :=
  QOU.Archimedean.Cl2PentagonFromBlochWigner.blochD_exp _

end QOU.HyperbolicVolume
