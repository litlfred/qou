import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.Type6Median.AnalyticAtKerSumType6

/-!
# The median sum of the Type-6 series: `ee_eq`

A step of `Type6Median`.

Archimedean step: T2 ee_eq
-/

set_option autoImplicit false

open Complex Set Filter Topology MeasureTheory Asymptotics

namespace QOU.MassTheory.McSpiritRolenModularResurgence

open MathlibExt.MedianSum MathlibExt.EisensteinHalf
open scoped Real

/-- The direction, turned back by a right angle. -/
noncomputable def ee (θ : ℝ) : ℂ := exp (θ * I) / I

theorem ee_eq (θ : ℝ) : ee θ = exp ((θ - π / 2 : ℝ) * I) := by
  rw [ee, ofReal_sub, sub_mul, exp_sub]; push_cast; rw [exp_pi_div_two_mul_I]

end QOU.MassTheory.McSpiritRolenModularResurgence
