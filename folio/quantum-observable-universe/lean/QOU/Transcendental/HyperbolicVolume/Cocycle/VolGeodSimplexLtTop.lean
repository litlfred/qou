import QOU.Transcendental.HyperbolicVolume.Cocycle.VolCochainEq
import QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Volume

set_option autoImplicit false

/-!
# The straight volume cocycle: `vol_geodSimplex_lt_top`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Cocycle`.

Archimedean step: T3 `vol_geodSimplex_lt_top`
-/

open MeasureTheory Set Complex QOU.FluidDynamics
open scoped NNReal
open QOU.Archimedean.FiveTermProof IdealTetrahedronConcavity BlochWignerLobachevsky
  ClausenFunctionMathlibFiller

namespace QOU.HyperbolicVolume

theorem vol_geodSimplex_lt_top (P : Fin 4 → H3 ⊕ Option ℂ) : H3.vol (geodSimplex P) < ⊤ :=
  lt_of_le_of_lt (vol_geodSimplex_le P) ENNReal.ofReal_lt_top

end QOU.HyperbolicVolume
