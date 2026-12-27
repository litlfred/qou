import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.Type6Median.EeIm

/-!
# The median sum of the Type-6 series: `ee_re`

A step of `Type6Median`.

Archimedean step: T2 ee_re
-/

set_option autoImplicit false

open Complex Set Filter Topology MeasureTheory Asymptotics

namespace QOU.MassTheory.McSpiritRolenModularResurgence

open MathlibExt.MedianSum MathlibExt.EisensteinHalf
open scoped Real

theorem ee_re (θ : ℝ) : (ee θ).re = Real.sin θ := by
  rw [ee_eq, exp_ofReal_mul_I_re, Real.cos_sub_pi_div_two]

end QOU.MassTheory.McSpiritRolenModularResurgence
