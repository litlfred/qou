import QOU.Transcendental.HyperbolicVolume.Straightening.ContinuousCoordsPtOf

set_option autoImplicit false

/-!
# Straightening of singular simplices: `continuous_H3_z`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Straightening`.

Archimedean step: T3 `continuous_H3_z`
-/

open MeasureTheory Set Complex QOU.FluidDynamics
open scoped NNReal

namespace QOU.HyperbolicVolume

theorem continuous_H3_z : Continuous fun p : H3 => p.z :=
  continuous_fst.comp H3.isOpenEmbedding_coords.continuous

end QOU.HyperbolicVolume
