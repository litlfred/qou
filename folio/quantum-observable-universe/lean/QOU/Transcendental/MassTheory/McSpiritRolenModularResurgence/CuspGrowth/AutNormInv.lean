import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.CuspGrowth.AutNormOne

/-!
# Growth of a function which vanishes at the cusps: `autNorm_inv`

A step of `CuspGrowth`.

Archimedean step: T2 autNorm_inv
-/

set_option autoImplicit false

namespace QOU.MassTheory.McSpiritRolenModularResurgence

open Complex Filter Topology Set UpperHalfPlane
open scoped Real

theorem autNorm_inv (σ : SL2Z) (z : ℍ) : autNorm σ⁻¹ (σ • z : ℍ) * autNorm σ z = 1 := by
  rw [← autNorm_mul, inv_mul_cancel, autNorm_one]

end QOU.MassTheory.McSpiritRolenModularResurgence
