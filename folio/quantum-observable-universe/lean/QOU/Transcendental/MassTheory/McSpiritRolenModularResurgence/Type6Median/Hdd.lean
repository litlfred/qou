import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.Type6Median.CcEq

/-!
# The median sum of the Type-6 series: `hdd`

A step of `Type6Median`.

Archimedean step: T2 hdd
-/

set_option autoImplicit false

open Complex Set Filter Topology MeasureTheory Asymptotics

namespace QOU.MassTheory.McSpiritRolenModularResurgence

open MathlibExt.MedianSum MathlibExt.EisensteinHalf
open scoped Real

/-- **The asymptotic series** of the Type-6 function without its singular part. -/
noncomputable def type6Series : PowerSeries ℂ :=
  PowerSeries.mk fun n => 4 * I / π * (n.factorial * cc n)

theorem hdd : Summable fun m : ℕ => ‖dd m‖ / (m : ℝ) ^ (1 + 1) := summable_sigma_sq

end QOU.MassTheory.McSpiritRolenModularResurgence
