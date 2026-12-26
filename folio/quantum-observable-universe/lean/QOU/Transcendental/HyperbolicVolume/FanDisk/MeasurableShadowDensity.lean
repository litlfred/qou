import QOU.Transcendental.HyperbolicVolume.FanDisk.PolarMemFanTri

set_option autoImplicit false

/-!
# Fans over a disk: `measurable_shadowDensity`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.FanDisk`.

Archimedean step: T3 `measurable_shadowDensity`
-/

open Real MeasureTheory Set

namespace QOU.HyperbolicVolume

/-- The hyperbolic density after integrating out the height: `1 / (2(1 − |w|²))`. -/
noncomputable def shadowDensity (w : ℂ) : ENNReal := ENNReal.ofReal (1 / (2 * (1 - ‖w‖ ^ 2)))

theorem measurable_shadowDensity : Measurable shadowDensity := by
  unfold shadowDensity; fun_prop

end QOU.HyperbolicVolume
