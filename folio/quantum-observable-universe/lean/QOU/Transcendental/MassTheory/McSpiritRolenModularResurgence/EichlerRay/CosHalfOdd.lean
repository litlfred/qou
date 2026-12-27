import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.CuspSetup
import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.Asymptotic

/-!
# The Eichler integral near a cusp, as a mean of ray integrals: `cos_half_odd`

A step of `EichlerRay`.

Archimedean step: T2 cos_half_odd
-/

set_option autoImplicit false

namespace QOU.MassTheory.McSpiritRolenModularResurgence

open Complex Filter Topology Set MathlibExt.MedianSum Asymptotics
open scoped Real

variable {N m : ℕ} (F : HalfIntegralCuspForm N m)

theorem cos_half_odd (m : ℕ) : Real.cos (π * ((m : ℝ) - 3 / 2)) = 0 := by
  rw [Real.cos_eq_zero_iff]
  exact ⟨(m : ℤ) - 2, by push_cast; ring⟩

end QOU.MassTheory.McSpiritRolenModularResurgence
