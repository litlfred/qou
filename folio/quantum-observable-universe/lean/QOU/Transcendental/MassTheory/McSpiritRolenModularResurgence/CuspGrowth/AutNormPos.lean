import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.CuspGrowth.AutNormMul

/-!
# Growth of a function which vanishes at the cusps: `autNorm_pos`

A step of `CuspGrowth`.

Archimedean step: T2 autNorm_pos
-/

set_option autoImplicit false

namespace QOU.MassTheory.McSpiritRolenModularResurgence

open Complex Filter Topology Set UpperHalfPlane
open scoped Real

theorem autNorm_pos (σ : SL2Z) (z : ℍ) : 0 < autNorm σ z := by
  rw [autNorm_coe]; exact norm_pos_iff.2 (denom_ne_zero _ z)

end QOU.MassTheory.McSpiritRolenModularResurgence
