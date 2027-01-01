import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.DivisorLaplace
import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.Type6QMF

/-!
# The median sum of the Type-6 series: `aa_ne`

A step of `Type6Median`.

Archimedean step: T2 aa_ne
-/

set_option autoImplicit false

open Complex Set Filter Topology MeasureTheory Asymptotics

namespace QOU.MassTheory.McSpiritRolenModularResurgence

open MathlibExt.MedianSum MathlibExt.EisensteinHalf
open scoped Real

/-- The divisor function. -/
noncomputable def dd (m : ℕ) : ℂ := (ArithmeticFunction.sigma 0 m : ℂ)

/-- The coefficients of `2x / (1 - x²)`. -/
def kk (n : ℕ) : ℂ := 1 - (-1) ^ n

/-- The spacing of the poles. -/
noncomputable def aa : ℂ := I * ((2 * π : ℝ) : ℂ)

theorem aa_ne : aa ≠ 0 := mul_ne_zero I_ne_zero (by exact_mod_cast Real.two_pi_pos.ne')

end QOU.MassTheory.McSpiritRolenModularResurgence
