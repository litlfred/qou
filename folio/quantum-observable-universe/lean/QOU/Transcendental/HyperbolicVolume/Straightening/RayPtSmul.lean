import QOU.Transcendental.HyperbolicVolume.Straightening.SmulHRayPt

set_option autoImplicit false

/-!
# Straightening of singular simplices: `rayPt_smul`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Straightening`.

Archimedean step: T3 `rayPt_smul`
-/

open MeasureTheory Set Complex QOU.FluidDynamics
open scoped NNReal

namespace QOU.HyperbolicVolume

/-- `rayPt` depends only on the ray. -/
theorem rayPt_smul (Y : ℝ × ℂ × ℝ) (hY : Causal Y) (hQ : 0 < Q Y) {r : ℝ}
    (hY' : Causal (r • Y)) (hQ' : 0 < Q (r • Y)) : rayPt (r • Y) hY' hQ' = rayPt Y hY hQ := by
  have h1 := liftH_rayPt _ hY' hQ'
  rw [smul_smul] at h1
  exact eq_of_liftH_ray h1 (liftH_rayPt Y hY hQ)

end QOU.HyperbolicVolume
