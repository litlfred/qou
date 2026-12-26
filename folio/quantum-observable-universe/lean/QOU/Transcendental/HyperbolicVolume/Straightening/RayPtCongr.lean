import QOU.Transcendental.HyperbolicVolume.Straightening.RayPtSmul

set_option autoImplicit false

/-!
# Straightening of singular simplices: `rayPt_congr`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Straightening`.

Archimedean step: T3 `rayPt_congr`
-/

open MeasureTheory Set Complex QOU.FluidDynamics
open scoped NNReal

namespace QOU.HyperbolicVolume

theorem rayPt_congr {Y Y' : ℝ × ℂ × ℝ} (h : Y = Y') (hY : Causal Y) (hQ : 0 < Q Y)
    (hY' : Causal Y') (hQ' : 0 < Q Y') : rayPt Y hY hQ = rayPt Y' hY' hQ' := by
  subst h; rfl

end QOU.HyperbolicVolume
