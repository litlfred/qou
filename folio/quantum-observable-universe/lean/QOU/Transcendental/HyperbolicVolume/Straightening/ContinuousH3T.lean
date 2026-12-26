import QOU.Transcendental.HyperbolicVolume.Straightening.ContinuousH3Z

set_option autoImplicit false

/-!
# Straightening of singular simplices: `continuous_H3_t`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Straightening`.

Archimedean step: T3 `continuous_H3_t`
-/

open MeasureTheory Set Complex QOU.FluidDynamics
open scoped NNReal

namespace QOU.HyperbolicVolume

theorem continuous_H3_t : Continuous fun p : H3 => p.t :=
  continuous_snd.comp H3.isOpenEmbedding_coords.continuous

end QOU.HyperbolicVolume
