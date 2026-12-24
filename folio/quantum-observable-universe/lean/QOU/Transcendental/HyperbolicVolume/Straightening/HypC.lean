import QOU.Transcendental.HyperbolicVolume.Straightening.CausalHyp

set_option autoImplicit false

/-!
# Straightening of singular simplices: `hyp_c`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Straightening`.

Archimedean step: T3 `hyp_c`
-/

open MeasureTheory Set Complex QOU.FluidDynamics
open scoped NNReal

namespace QOU.HyperbolicVolume

theorem hyp_c (p : H3) : (hypVec p).2.2 = p.t⁻¹ := by simp [hypVec, liftH]

end QOU.HyperbolicVolume
