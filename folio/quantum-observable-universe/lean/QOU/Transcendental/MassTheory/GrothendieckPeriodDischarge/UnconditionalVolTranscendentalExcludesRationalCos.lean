import QOU.Transcendental.MassTheory.GrothendieckPeriodDischarge.FourOneTorsionLogNonzeroAndPrimeTripleIndependent
import Mathlib.Analysis.SpecialFunctions.Complex.Log
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Data.Complex.Basic
import Mathlib.Data.Nat.Prime.Basic
import Mathlib.RingTheory.AlgebraicIndependent.TranscendenceBasis
import QOU.Core.GrothendieckPeriodConjecture
import QOU.Core.GrothendieckPeriodDischargeAlgebra

/-!
# `GrothendieckPeriodDischarge`, step 3 of 4: `unconditional_vol_transcendental_excludes_rational_cos`

Split from `QOU.Transcendental.MassTheory.GrothendieckPeriodDischarge` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 unconditional_vol_transcendental_excludes_rational_cos
-/

set_option autoImplicit false

namespace QOU.Transcendental.MassTheory.GrothendieckPeriodDischarge

open Polynomial QOU.Core.GrothendieckPeriod

/-- **`(SC2f)` Unconditional Exclusion of All Rational-Angle Cosines from `Transcendental ℚ V` (`0 sorry`):** -/
theorem unconditional_vol_transcendental_excludes_rational_cos
    {r_p : ℚ} {P Q : Polynomial ℚ} {q₀_proton vol41 : ℝ}
    (hq0_ne0 : q₀_proton ≠ 0) (hq0_ne1 : q₀_proton ≠ 1)
    (hP : Polynomial.aeval q₀_proton P ≠ 0) (hQ : Polynomial.aeval q₀_proton Q ≠ 0)
    (hpin : algebraMap ℚ ℝ r_p =
      2 * (vol41 / (1 - q₀_proton⁻¹) ^ 2) *
        (Polynomial.aeval q₀_proton P / Polynomial.aeval q₀_proton Q) - 12)
    (hvol_tr : Transcendental ℚ vol41)
    (k : ℤ) {N : ℕ} (hN : N ≠ 0) :
    q₀_proton ≠ Real.cos (2 * Real.pi * (k : ℝ) / (N : ℝ)) := by
  /- **`(SC2e)` Every Rational Cosine `Real.cos (2 * π * k / N)` (`N ≠ 0`) is Algebraic over `ℚ` (`0 sorry`):** -/
  have isAlgebraic_real_cos_rat_pi (k : ℤ) {N : ℕ} (hN : N ≠ 0) :
      IsAlgebraic ℚ (Real.cos (2 * Real.pi * (k : ℝ) / (N : ℝ))) := by
    apply isAlgebraic_real_of_complex
    set θ : ℝ := 2 * Real.pi * (k : ℝ) / (N : ℝ)
    let ζ : ℂ := Complex.exp ((θ : ℂ) * Complex.I)
    have hN1 : 1 ≤ N := Nat.one_le_iff_ne_zero.mpr hN
    have hζ_pow : ζ ^ N = 1 := by
      dsimp [ζ, θ]
      rw [← Complex.exp_nat_mul]
      have hN_ne : (N : ℂ) ≠ 0 := Nat.cast_ne_zero.mpr hN
      have hexp : (N : ℂ) * (((2 * Real.pi * (k : ℝ) / (N : ℝ) : ℝ) : ℂ) * Complex.I) =
          (k : ℂ) * (2 * (Real.pi : ℂ) * Complex.I) := by
        push_cast
        field_simp [hN_ne]
      rw [hexp, Complex.exp_int_mul, Complex.exp_two_pi_mul_I, one_zpow]
    have hζ_inv : ζ⁻¹ = Complex.exp (-(θ : ℂ) * Complex.I) := by
      rw [neg_mul, Complex.exp_neg]
    have hcos_eq : (Real.cos θ : ℂ) = algebraMap ℚ ℂ (1 / 2) * (ζ + ζ⁻¹) := by
      rw [Complex.ofReal_cos, Complex.cos, hζ_inv]
      have hhalf : algebraMap ℚ ℂ (1 / 2) = (2 : ℂ)⁻¹ := by norm_num
      rw [hhalf]
      ring
    rw [hcos_eq]
    have hζ_alg : IsAlgebraic ℚ ζ := isAlgebraic_of_pow_eq_one hN1 hζ_pow
    exact (isAlgebraic_algebraMap (1 / 2)).mul (hζ_alg.add hζ_alg.inv)
  have hq0_tr := transcendental_q0_of_transcendental_vol hq0_ne0 hq0_ne1 hP hQ hpin hvol_tr
  intro heq
  rw [heq] at hq0_tr
  exact hq0_tr (isAlgebraic_real_cos_rat_pi k hN)

/-! ## §3 — Master Conditional `ℝ`/`ℂ` Discharge of `q₀^{(p)}` Transcendence & `cds1` under GPC -/



end QOU.Transcendental.MassTheory.GrothendieckPeriodDischarge
