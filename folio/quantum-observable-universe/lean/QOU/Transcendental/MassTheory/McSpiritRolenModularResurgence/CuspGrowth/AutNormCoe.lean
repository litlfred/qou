import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence
import Mathlib.NumberTheory.Modular
import Mathlib.NumberTheory.ModularForms.CongruenceSubgroups

/-!
# Growth of a function which vanishes at the cusps: `autNorm_coe`

A step of `CuspGrowth`.

Archimedean step: T2 autNorm_coe
-/

set_option autoImplicit false

namespace QOU.MassTheory.McSpiritRolenModularResurgence

open Complex Filter Topology Set UpperHalfPlane
open scoped Real

/-- `|cz + d|`. -/
noncomputable def autNorm (σ : SL2Z) (z : ℂ) : ℝ := ‖(σ.c : ℂ) * z + σ.d‖

theorem autNorm_coe (σ : SL2Z) (z : ℍ) : autNorm σ z = ‖denom σ z‖ := rfl

end QOU.MassTheory.McSpiritRolenModularResurgence
