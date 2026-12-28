import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.CuspGrowth
import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.ModularRay
import QOU.Transcendental.MathlibExt.MedianSum.CoeffBound
import QOU.Transcendental.MathlibExt.MedianSum.CuspDecay
import MathlibExt.SLTwoEntries

/-!
# A half-integral weight cusp form at a cusp `-d/c`: `HalfIntegralCuspForm.d_odd`

A step of `CuspAtRational`.

Archimedean step: T2 HalfIntegralCuspForm.d_odd
-/

set_option autoImplicit false

namespace QOU.MassTheory.McSpiritRolenModularResurgence

open Complex Filter Topology Set MathlibExt.MedianSum
open scoped Real

-- Erratum (g)
/-- `f` vanishes at every cusp: `(cz + d)^{-k} f(σz) → 0` as `Im z → ∞`, for every
`σ ∈ SL₂(ℤ)`. -/
def HalfIntegralCuspForm.VanishesAtCusps {N m : ℕ} (F : HalfIntegralCuspForm N m) : Prop :=
  ∀ σ : SL2Z, ∀ ε : ℝ, 0 < ε → ∃ A : ℝ, ∀ z : ℂ, A ≤ z.im → 0 < z.im →
    slashNorm F.f ((m : ℝ) + 1 / 2) σ z ≤ ε

end QOU.MassTheory.McSpiritRolenModularResurgence

namespace QOU.MassTheory.McSpiritRolenModularResurgence

open Complex Filter Topology Set MathlibExt.MedianSum
open scoped Real

variable {N m : ℕ} (F : HalfIntegralCuspForm N m)

include F in
theorem HalfIntegralCuspForm.d_odd {γ : SL2Z} (hγ : γ ∈ Gamma0 N) : γ.d % 2 = 1 := by
  have h4 : (4 : ℤ) ∣ γ.c := (by exact_mod_cast F.four_dvd : (4 : ℤ) ∣ N).trans hγ
  have hg : Int.gcd γ.c γ.d = 1 :=
    Int.isCoprime_iff_gcd_eq_one.1 (MathlibExt.SLTwoEntries.isCoprime_row γ)
  rcases Int.emod_two_eq_zero_or_one γ.d with h | h
  · have h2 : (2 : ℤ) ∣ Int.gcd γ.c γ.d :=
      Int.dvd_coe_gcd ((by norm_num : (2 : ℤ) ∣ 4).trans h4) (Int.dvd_of_emod_eq_zero h)
    rw [hg] at h2
    norm_num at h2
  · exact h

end QOU.MassTheory.McSpiritRolenModularResurgence
