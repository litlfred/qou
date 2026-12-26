import QOU.Transcendental.HyperbolicVolume.Straightening
import QOU.Transcendental.HyperbolicVolume.Generators
import QOU.Core.HyperbolicVolume.Cancel

set_option autoImplicit false

/-!
# The straight volume cocycle: `liftH_c`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Cocycle`.

Archimedean step: T3 `liftH_c`
-/

open MeasureTheory Set Complex QOU.FluidDynamics
open scoped NNReal
open QOU.Archimedean.FiveTermProof IdealTetrahedronConcavity BlochWignerLobachevsky
  ClausenFunctionMathlibFiller

namespace QOU.HyperbolicVolume

/-! ### The image of a straight simplex is the geodesic simplex -/

theorem liftH_c (p : H3) : (liftH p).2.2 = 1 := rfl

end QOU.HyperbolicVolume
