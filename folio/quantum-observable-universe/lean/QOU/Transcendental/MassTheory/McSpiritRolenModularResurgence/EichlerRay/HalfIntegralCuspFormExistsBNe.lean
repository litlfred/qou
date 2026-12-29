import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.EichlerRay.HalfIntegralCuspFormAEqZeroOfNu

/-!
# The Eichler integral near a cusp, as a mean of ray integrals: `HalfIntegralCuspForm.exists_b_ne`

A step of `EichlerRay`.

Archimedean step: T2 HalfIntegralCuspForm.exists_b_ne
-/

set_option autoImplicit false

namespace QOU.MassTheory.McSpiritRolenModularResurgence

open Complex Filter Topology Set MathlibExt.MedianSum Asymptotics
open scoped Real

variable {N m : ℕ} (F : HalfIntegralCuspForm N m)

theorem HalfIntegralCuspForm.exists_b_ne {γ : SL2Z} (hγ : γ ∈ Gamma0 N) : ∃ n, F.b γ n ≠ 0 := by
  obtain ⟨n, hn⟩ := F.nontrivial
  refine ⟨n, mul_ne_zero (mul_ne_zero (fun h => hn (F.a_eq_zero_of_nu γ hγ h n)) (exp_ne_zero _))
    (mul_ne_zero hn (exp_ne_zero _))⟩

end QOU.MassTheory.McSpiritRolenModularResurgence
