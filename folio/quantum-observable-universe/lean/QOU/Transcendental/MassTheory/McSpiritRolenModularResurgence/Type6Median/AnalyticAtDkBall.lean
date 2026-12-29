import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.Type6Median.AnalyticAtDk

/-!
# The median sum of the Type-6 series: `analyticAt_dk_ball`

A step of `Type6Median`.

Archimedean step: T2 analyticAt_dk_ball
-/

set_option autoImplicit false

open Complex Set Filter Topology MeasureTheory Asymptotics

namespace QOU.MassTheory.McSpiritRolenModularResurgence

open MathlibExt.MedianSum MathlibExt.EisensteinHalf
open scoped Real

theorem analyticAt_dk_ball (N : ℕ) (x : ℂ) (hx : ‖x‖ < 1) : AnalyticAt ℂ (dk N) x :=
  analyticAt_dk N (fun h => by simp [h] at hx) (fun h => by simp [h] at hx)

end QOU.MassTheory.McSpiritRolenModularResurgence
