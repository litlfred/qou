import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.Type6Median.AnalyticAtDkBall

/-!
# The median sum of the Type-6 series: `coeff_borel_type6`

A step of `Type6Median`.

Archimedean step: T2 coeff_borel_type6
-/

set_option autoImplicit false

open Complex Set Filter Topology MeasureTheory Asymptotics

namespace QOU.MassTheory.McSpiritRolenModularResurgence

open MathlibExt.MedianSum MathlibExt.EisensteinHalf
open scoped Real

theorem coeff_borel_type6 (n : ℕ) :
    PowerSeries.coeff n (borel 1 type6Series) = 4 * I / π * cc n := by
  have : (n.factorial : ℂ) ≠ 0 := by exact_mod_cast n.factorial_ne_zero
  simp only [borel, type6Series, PowerSeries.coeff_mk, Gamma_nat_eq_factorial]
  field_simp

end QOU.MassTheory.McSpiritRolenModularResurgence
