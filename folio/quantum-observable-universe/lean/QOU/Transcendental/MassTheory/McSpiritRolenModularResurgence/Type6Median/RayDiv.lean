import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.Type6Median.EeMul

/-!
# The median sum of the Type-6 series: `ray_div`

A step of `Type6Median`.

Archimedean step: T2 ray_div
-/

set_option autoImplicit false

open Complex Set Filter Topology MeasureTheory Asymptotics

namespace QOU.MassTheory.McSpiritRolenModularResurgence

open MathlibExt.MedianSum MathlibExt.EisensteinHalf
open scoped Real

theorem ray_div (θ t : ℝ) {m : ℕ} (hm : 0 < m) :
    (t : ℂ) * exp (θ * I) / (aa * m) = ((t / (2 * π * m) : ℝ) : ℂ) * ee θ := by
  have h1 : (m : ℂ) ≠ 0 := by exact_mod_cast hm.ne'
  have h2 : (π : ℂ) ≠ 0 := by exact_mod_cast Real.pi_ne_zero
  rw [ee_mul, aa]; push_cast
  have := I_ne_zero
  field_simp

end QOU.MassTheory.McSpiritRolenModularResurgence
