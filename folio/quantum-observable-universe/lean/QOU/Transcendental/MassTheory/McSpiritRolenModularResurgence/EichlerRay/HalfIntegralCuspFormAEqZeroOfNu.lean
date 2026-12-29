import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.EichlerRay.HalfIntegralCuspFormSummableB

/-!
# `HalfIntegralCuspForm.a_eq_zero_of_nu`

A step of `EichlerRay`.

Archimedean step: T2 HalfIntegralCuspForm.a_eq_zero_of_nu
-/

set_option autoImplicit false

namespace QOU.MassTheory.McSpiritRolenModularResurgence

open Complex Filter Topology Set MathlibExt.MedianSum Asymptotics
open scoped Real

variable {N m : ℕ} (F : HalfIntegralCuspForm N m)

theorem HalfIntegralCuspForm.a_eq_zero_of_nu (γ : SL2Z) (hγ : γ ∈ Gamma0 N) (h : F.ν γ = 0) (n : ℕ)
    :
    F.a n = 0 := by
  have h1 : ∀ z : ℂ, 0 < z.im → F.f z = 0 := fun z hz => by rw [F.modular γ hγ z hz, h]; ring
  have h2 := norm_coeff_le F.qCoeff (fun z hz => F.hasSum_exp hz) one_pos (M := 0)
    (fun z hz => by rw [h1 z (by rw [hz]; exact one_pos), norm_zero]) n
  rw [zero_mul] at h2
  exact norm_le_zero_iff.1 h2

end QOU.MassTheory.McSpiritRolenModularResurgence
