import QOU.Transcendental.HyperbolicVolume.Straightening.StrSmulH

set_option autoImplicit false

/-!
# Straightening of singular simplices: `continuous_hyp`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Straightening`.

Archimedean step: T3 `continuous_hyp`
-/

open MeasureTheory Set Complex QOU.FluidDynamics
open scoped NNReal

namespace QOU.HyperbolicVolume

/-! ### The geodesic homotopy from a simplex to its straightening -/

theorem continuous_hyp : Continuous hypVec := by
  unfold hypVec
  exact (continuous_H3_t.inv₀ fun p => p.pos.ne').smul continuous_liftH

end QOU.HyperbolicVolume
