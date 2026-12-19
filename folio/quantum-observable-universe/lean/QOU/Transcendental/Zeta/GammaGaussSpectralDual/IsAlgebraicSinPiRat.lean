import QOU.Transcendental.Zeta.GammaGaussSpectralDual.IsAlgebraicExpPiRat
import QOU.Transcendental.Zeta.GammaGaussSpectralDual
import Mathlib.Analysis.SpecialFunctions.Gamma.Beta
import Mathlib.RingTheory.Algebraic.Integral
import Mathlib.NumberTheory.JacobiSum.Basic
import MathlibExt.BetaSystem
import MathlibExt.HasseDavenportTwo
import QOU.Core.HasseDavenportProduct

/-!
# `GammaGaussSpectralDual`, step 3 of 6: `isAlgebraic_sin_pi_rat`

Split from `QOU.Transcendental.Zeta.GammaGaussSpectralDual` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `GammaGaussSpectralDual.lean`, which holds step 1.

Archimedean step: T2 isAlgebraic_sin_pi_rat
-/

namespace QOU.Transcendental.Zeta.GammaGaussSpectralDual
open BetaSystem Complex

/-- `sin(π q)` is algebraic for rational `q`. -/
theorem isAlgebraic_sin_pi_rat (q : ℚ) : IsAlgebraic ℚ ((Real.sin (Real.pi * q) : ℝ) : ℂ) := by
  have hI : IsAlgebraic ℚ Complex.I :=
    ⟨Polynomial.X ^ 2 + Polynomial.C 1,
      (Polynomial.monic_X_pow_add_C (1 : ℚ) two_ne_zero).ne_zero, by simp⟩
  have hz := isAlgebraic_exp_pi_rat q
  have hzi : IsAlgebraic ℚ (Complex.exp (Real.pi * q * Complex.I))⁻¹ :=
    (IsAlgebraic.inv_iff).mpr hz
  have h2 : IsAlgebraic ℚ (2 : ℂ) := by
    simpa using isAlgebraic_algebraMap (R := ℚ) (A := ℂ) 2
  have hsin : ((Real.sin (Real.pi * q) : ℝ) : ℂ) =
      ((Complex.exp (Real.pi * q * Complex.I))⁻¹ - Complex.exp (Real.pi * q * Complex.I)) *
        Complex.I * (2 : ℂ)⁻¹ := by
    rw [Complex.ofReal_sin, Complex.sin, ← Complex.exp_neg]; push_cast; ring_nf
  rw [hsin]
  exact ((hzi.sub hz).mul hI).mul ((IsAlgebraic.inv_iff).mpr h2)

end QOU.Transcendental.Zeta.GammaGaussSpectralDual
