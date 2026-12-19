import QOU.Transcendental.Zeta.GammaGaussSpectralDual
import Mathlib.Analysis.SpecialFunctions.Gamma.Beta
import Mathlib.RingTheory.Algebraic.Integral
import Mathlib.NumberTheory.JacobiSum.Basic
import MathlibExt.BetaSystem
import MathlibExt.HasseDavenportTwo
import QOU.Core.HasseDavenportProduct

/-!
# `GammaGaussSpectralDual`, step 2 of 6: `isAlgebraic_exp_pi_rat`

Split from `QOU.Transcendental.Zeta.GammaGaussSpectralDual` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `GammaGaussSpectralDual.lean`, which holds step 1.

Archimedean step: T2 isAlgebraic_exp_pi_rat
-/

namespace QOU.Transcendental.Zeta.GammaGaussSpectralDual
open BetaSystem Complex

/-! ## The proved instance: reflection -/

/-- `e^{iπq}` is a root of unity for rational `q`, hence algebraic. -/
theorem isAlgebraic_exp_pi_rat (q : ℚ) :
    IsAlgebraic ℚ (Complex.exp (Real.pi * q * Complex.I)) := by
  set z := Complex.exp (Real.pi * q * Complex.I)
  have hd : 0 < 2 * q.den := by positivity
  have hz : z ^ (2 * q.den) = 1 := by
    rw [← Complex.exp_nat_mul]
    have : ((2 * q.den : ℕ) : ℂ) * (Real.pi * q * Complex.I) =
        (q.num : ℂ) * (2 * Real.pi * Complex.I) := by
      have hq : (q : ℂ) = (q.num : ℂ) / (q.den : ℂ) := by
        rw [← Rat.cast_intCast, ← Rat.cast_natCast, ← Rat.cast_div, Rat.num_div_den]
      have hden : (q.den : ℂ) ≠ 0 := by exact_mod_cast q.den_ne_zero
      rw [hq]; push_cast; field_simp
    rw [this, Complex.exp_int_mul_two_pi_mul_I]
  exact ⟨Polynomial.X ^ (2 * q.den) - Polynomial.C 1, Polynomial.X_pow_sub_C_ne_zero hd 1,
    by simp [hz]⟩

end QOU.Transcendental.Zeta.GammaGaussSpectralDual
