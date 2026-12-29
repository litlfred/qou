import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.CuspAtRational.HalfIntegralCuspFormNormNu

/-!
# A half-integral weight cusp form at a cusp `-d/c`: `HalfIntegralCuspForm.mu_eq_nu`

A step of `CuspAtRational`.

Archimedean step: T2 HalfIntegralCuspForm.mu_eq_nu
-/

set_option autoImplicit false

namespace QOU.MassTheory.McSpiritRolenModularResurgence

open Complex Filter Topology Set MathlibExt.MedianSum
open scoped Real

variable {N m : ℕ} (F : HalfIntegralCuspForm N m)

/-- The multipliers of `f` and of the Eichler integral agree. -/
theorem HalfIntegralCuspForm.mu_eq_nu {γ : SL2Z} (hγ : γ ∈ Gamma0 N) (hd : 0 < γ.d) :
    F.μ γ = F.ν γ := by
  rw [F.ν_formula γ hd, F.μ_formula γ hd]
  congr 1
  have hodd := F.d_odd hγ
  have h4 : γ.d % 4 = 1 ∨ γ.d % 4 = 3 := by omega
  rcases h4 with h | h
  · have h1 : ZMod.χ₄ (γ.d : ZMod 4) = 1 := ZMod.χ₄_int_one_mod_four h
    simp [epsD, h, h1]
  · have h1 : ZMod.χ₄ (γ.d : ZMod 4) = -1 := ZMod.χ₄_int_three_mod_four h
    have h2 : epsD γ.d = I := by simp [epsD, h]
    rw [h1, h2, zpow_sub₀ I_ne_zero, zpow_mul, show (3 : ℤ) = (3 : ℕ) from rfl, zpow_natCast,
      show (I : ℂ) ^ (2 : ℤ) = -1 by rw [show (2 : ℤ) = (2 : ℕ) from rfl, zpow_natCast, I_sq],
      zpow_natCast, pow_succ I (2 * m), pow_mul, I_sq, pow_succ I 2, I_sq]
    rcases neg_one_pow_eq_or ℂ m with h3 | h3 <;> rw [h3] <;> simp

end QOU.MassTheory.McSpiritRolenModularResurgence
