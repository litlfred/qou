import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.CuspGrowth.AutNormPos

/-!
# Growth of a function which vanishes at the cusps: `autNorm_one`

A step of `CuspGrowth`.

Archimedean step: T2 autNorm_one
-/

set_option autoImplicit false

namespace QOU.MassTheory.McSpiritRolenModularResurgence

open Complex Filter Topology Set UpperHalfPlane
open scoped Real

theorem autNorm_one (z : ℍ) : autNorm 1 z = 1 := by simp [autNorm, SL2Z.c, SL2Z.d]

end QOU.MassTheory.McSpiritRolenModularResurgence
