import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.CuspGrowth.AutNormCoe

/-!
# Growth of a function which vanishes at the cusps: `autNorm_mul`

A step of `CuspGrowth`.

Archimedean step: T2 autNorm_mul
-/

set_option autoImplicit false

namespace QOU.MassTheory.McSpiritRolenModularResurgence

open Complex Filter Topology Set UpperHalfPlane
open scoped Real

theorem autNorm_mul (σ τ : SL2Z) (z : ℍ) :
    autNorm (σ * τ) z = autNorm σ (τ • z : ℍ) * autNorm τ z := by
  rw [autNorm_coe, autNorm_coe, autNorm_coe, map_mul, map_mul, denom_cocycle', norm_mul, norm_σ]
  rfl

end QOU.MassTheory.McSpiritRolenModularResurgence
