import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.CuspAtRational.NormEpsD

/-!
# A half-integral weight cusp form at a cusp `-d/c`: `HalfIntegralCuspForm.norm_nu`

A step of `CuspAtRational`.

Archimedean step: T2 HalfIntegralCuspForm.norm_nu
-/

set_option autoImplicit false

namespace QOU.MassTheory.McSpiritRolenModularResurgence

open Complex Filter Topology Set MathlibExt.MedianSum
open scoped Real

variable {N m : ℕ} (F : HalfIntegralCuspForm N m)

theorem HalfIntegralCuspForm.norm_nu {γ : SL2Z} (hd : 0 < γ.d) : ‖F.ν γ‖ = 1 := by
  have h : ‖(jacobiSym γ.c γ.d.toNat : ℂ)‖ ^ 2 = 1 := by
    have h1 : Int.gcd γ.c γ.d.toNat = 1 := by
      rw [Int.toNat_of_nonneg hd.le]
      exact Int.isCoprime_iff_gcd_eq_one.1 (MathlibExt.SLTwoEntries.isCoprime_row γ)
    have h2 : (jacobiSym γ.c γ.d.toNat : ℂ) ^ 2 = 1 := by exact_mod_cast jacobiSym.sq_one h1
    rw [← norm_pow, h2, norm_one]
  rw [F.ν_formula γ hd, norm_mul, norm_pow, norm_epsD, one_pow, one_mul]
  exact (pow_eq_one_iff_of_nonneg (norm_nonneg _) two_ne_zero).1 h

end QOU.MassTheory.McSpiritRolenModularResurgence
