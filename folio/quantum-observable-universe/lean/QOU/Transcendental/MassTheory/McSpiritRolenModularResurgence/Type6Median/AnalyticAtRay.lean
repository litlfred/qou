import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.Type6Median.RayNePole

/-!
# The median sum of the Type-6 series: `analyticAt_ray`

A step of `Type6Median`.

Archimedean step: T2 analyticAt_ray
-/

set_option autoImplicit false

open Complex Set Filter Topology MeasureTheory Asymptotics

namespace QOU.MassTheory.McSpiritRolenModularResurgence

open MathlibExt.MedianSum MathlibExt.EisensteinHalf
open scoped Real

theorem analyticAt_ray {θ : ℝ} (hθ : Real.cos θ ≠ 0) (t : ℝ) :
    AnalyticAt ℂ (kerSum dd aa (dk 1)) (t * exp (θ * I)) :=
  analyticAt_kerSum_type6 (ray_ne_pole hθ t)

end QOU.MassTheory.McSpiritRolenModularResurgence
