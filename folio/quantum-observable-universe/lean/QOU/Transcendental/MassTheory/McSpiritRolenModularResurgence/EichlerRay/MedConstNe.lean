import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.EichlerRay.CosHalfOdd

/-!
# The Eichler integral near a cusp, as a mean of ray integrals: `medConst_ne`

A step of `EichlerRay`.

Archimedean step: T2 medConst_ne
-/

set_option autoImplicit false

namespace QOU.MassTheory.McSpiritRolenModularResurgence

open Complex Filter Topology Set MathlibExt.MedianSum Asymptotics
open scoped Real

variable {N m : ℕ} (F : HalfIntegralCuspForm N m)

theorem medConst_ne (m : ℕ) : medConst ((m : ℝ) - 3 / 2) ≠ 0 := by
  refine mul_ne_zero (mul_ne_zero two_ne_zero (Gamma_ne_zero fun n h => ?_)) (exp_ne_zero _)
  have h1 : ((m : ℝ) - 3 / 2 : ℝ) + 1 = -(n : ℝ) := by exact_mod_cast h
  have h2 : (2 * m - 1 : ℤ) = -(2 * n) := by
    have : (2 * m - 1 : ℝ) = -(2 * n) := by linarith
    exact_mod_cast this
  omega

end QOU.MassTheory.McSpiritRolenModularResurgence
