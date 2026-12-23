import QOU.Transcendental.HyperbolicVolume.Straightening.ContinuousLiftH

set_option autoImplicit false

/-!
# Straightening of singular simplices: `continuous_hermAct`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Straightening`.

Archimedean step: T3 `continuous_hermAct`
-/

open MeasureTheory Set Complex QOU.FluidDynamics
open scoped NNReal

namespace QOU.HyperbolicVolume

theorem continuous_hermAct (g : Module.End ℂ C2) : Continuous (hermAct g) := by
  unfold hermAct A00 A01 A11
  have hc : Continuous fun z : ℂ => (starRingEnd ℂ) z := continuous_conj
  fun_prop

end QOU.HyperbolicVolume
