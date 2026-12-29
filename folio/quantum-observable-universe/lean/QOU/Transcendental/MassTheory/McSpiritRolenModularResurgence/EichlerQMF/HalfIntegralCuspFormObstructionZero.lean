import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.EichlerQMF.HalfIntegralCuspFormEichlerAddInt

/-!
# `HalfIntegralCuspForm.obstruction_zero`

A step of `EichlerQMF`.

Archimedean step: T2 HalfIntegralCuspForm.obstruction_zero
-/

set_option autoImplicit false

namespace QOU.MassTheory.McSpiritRolenModularResurgence

open Complex Filter Topology Set MathlibExt.MedianSum
open scoped Real

variable {N m : ℕ} (F : HalfIntegralCuspForm N m)

/-- The obstruction for a translation. -/
theorem HalfIntegralCuspForm.obstruction_zero {γ : SL2Z} (hc : γ.c = 0) (hd : 0 < γ.d) (z : ℂ) :
    F.eichler z - F.μ γ * ((γ.c : ℂ) * z + γ.d) ^ (-(2 - ((m : ℂ) + 1 / 2))) *
      F.eichler (moebius γ z) = 0 := by
  have h1 : γ.a * γ.d - γ.b * γ.c = 1 := MathlibExt.SLTwoEntries.det_eq γ
  rw [hc, mul_zero, sub_zero] at h1
  have hd1 : γ.d = 1 := by
    rcases Int.eq_one_or_neg_one_of_mul_eq_one' h1 with h | h <;> omega
  have ha1 : γ.a = 1 := by rw [hd1, mul_one] at h1; exact h1
  have hμ : F.μ γ = 1 := by
    rw [F.μ_formula γ hd, hc, hd1]
    simp [epsD, jacobiSym]
  rw [hμ, moebius, hc, hd1, ha1]
  simp [F.eichler_add_int]

end QOU.MassTheory.McSpiritRolenModularResurgence
