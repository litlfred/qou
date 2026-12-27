import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.Type6Median.IsBorelLaplaceSumType6

/-!
# The median sum of the Type-6 series: `eulerGamma_eq`

A step of `Type6Median`.

Archimedean step: T2 eulerGamma_eq
-/

set_option autoImplicit false

open Complex Set Filter Topology MeasureTheory Asymptotics

namespace QOU.MassTheory.McSpiritRolenModularResurgence

open MathlibExt.MedianSum MathlibExt.EisensteinHalf
open scoped Real

theorem eulerGamma_eq : eulerGamma = Real.eulerMascheroniConstant := by
  refine Tendsto.limUnder_eq ?_
  refine Real.tendsto_harmonic_sub_log.congr fun n => ?_
  simp [harmonic]

end QOU.MassTheory.McSpiritRolenModularResurgence
