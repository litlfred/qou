import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.Type6Median.EeRe

/-!
# The median sum of the Type-6 series: `ee_mul`

A step of `Type6Median`.

Archimedean step: T2 ee_mul
-/

set_option autoImplicit false

open Complex Set Filter Topology MeasureTheory Asymptotics

namespace QOU.MassTheory.McSpiritRolenModularResurgence

open MathlibExt.MedianSum MathlibExt.EisensteinHalf
open scoped Real

theorem ee_mul (θ : ℝ) : exp (θ * I) = ee θ * I := by rw [ee, div_mul_cancel₀ _ I_ne_zero]

end QOU.MassTheory.McSpiritRolenModularResurgence
