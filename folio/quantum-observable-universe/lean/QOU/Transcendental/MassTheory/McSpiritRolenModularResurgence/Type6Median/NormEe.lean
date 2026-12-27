import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.Type6Median.EeEq

/-!
# The median sum of the Type-6 series: `norm_ee`

A step of `Type6Median`.

Archimedean step: T2 norm_ee
-/

set_option autoImplicit false

open Complex Set Filter Topology MeasureTheory Asymptotics

namespace QOU.MassTheory.McSpiritRolenModularResurgence

open MathlibExt.MedianSum MathlibExt.EisensteinHalf
open scoped Real

theorem norm_ee (θ : ℝ) : ‖ee θ‖ = 1 := by rw [ee_eq, norm_exp_ofReal_mul_I]

end QOU.MassTheory.McSpiritRolenModularResurgence
