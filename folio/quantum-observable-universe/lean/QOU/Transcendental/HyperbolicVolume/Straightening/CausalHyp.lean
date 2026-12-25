import QOU.Transcendental.HyperbolicVolume.Straightening.QHyp

set_option autoImplicit false

/-!
# Straightening of singular simplices: `causal_hyp`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Straightening`.

Archimedean step: T3 `causal_hyp`
-/

open MeasureTheory Set Complex QOU.FluidDynamics
open scoped NNReal

namespace QOU.HyperbolicVolume

theorem causal_hyp (p : H3) : Causal (hypVec p) :=
  (causal_liftH p).smul (inv_pos.2 p.pos).le

end QOU.HyperbolicVolume
