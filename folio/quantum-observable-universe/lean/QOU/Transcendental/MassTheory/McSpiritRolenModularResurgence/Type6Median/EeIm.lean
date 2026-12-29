import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.Type6Median.NormEe

/-!
# The median sum of the Type-6 series: `ee_im`

A step of `Type6Median`.

Archimedean step: T2 ee_im
-/

set_option autoImplicit false

open Complex Set Filter Topology MeasureTheory Asymptotics

namespace QOU.MassTheory.McSpiritRolenModularResurgence

open MathlibExt.MedianSum MathlibExt.EisensteinHalf
open scoped Real

theorem ee_im (θ : ℝ) : (ee θ).im = -Real.cos θ := by
  rw [ee_eq, exp_ofReal_mul_I_im, Real.sin_sub_pi_div_two]

end QOU.MassTheory.McSpiritRolenModularResurgence
