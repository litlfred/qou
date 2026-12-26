import QOU.Transcendental.HyperbolicVolume.Straightening.ContinuousHermAct

set_option autoImplicit false

/-!
# Straightening of singular simplices: `continuous_smulH`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Straightening`.

Archimedean step: T3 `continuous_smulH`
-/

open MeasureTheory Set Complex QOU.FluidDynamics
open scoped NNReal

namespace QOU.HyperbolicVolume

theorem continuous_smulH (g : SL2) : Continuous (smulH g) :=
  continuous_coords_ptOf ((continuous_hermAct _).comp continuous_liftH) _ _

end QOU.HyperbolicVolume
