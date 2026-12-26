import QOU.Transcendental.HyperbolicVolume.Triangle.MeasurableSetOpenTriangle

set_option autoImplicit false

/-!
# The volume over a triangle: `measurable_heightDensity`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Triangle`.

Archimedean step: T3 `measurable_heightDensity`
-/

open MeasureTheory Set Complex
open scoped Real

namespace QOU.HyperbolicVolume

theorem measurable_heightDensity (o : ℂ) (R : ℝ) : Measurable (heightDensity o R) := by
  unfold heightDensity; fun_prop

end QOU.HyperbolicVolume
