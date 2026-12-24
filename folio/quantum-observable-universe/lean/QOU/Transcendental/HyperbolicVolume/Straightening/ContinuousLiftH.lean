import QOU.Transcendental.HyperbolicVolume.Straightening.ContinuousH3T

set_option autoImplicit false

/-!
# Straightening of singular simplices: `continuous_liftH`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Straightening`.

Archimedean step: T3 `continuous_liftH`
-/

open MeasureTheory Set Complex QOU.FluidDynamics
open scoped NNReal

namespace QOU.HyperbolicVolume

theorem continuous_liftH : Continuous liftH := by
  have hz := continuous_H3_z; have ht := continuous_H3_t
  unfold liftH; fun_prop

end QOU.HyperbolicVolume
