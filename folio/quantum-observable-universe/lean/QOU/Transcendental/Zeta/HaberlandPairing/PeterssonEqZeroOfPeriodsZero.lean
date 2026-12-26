import QOU.Transcendental.Zeta.HaberlandPairing.HaberlandFormula
import QOU.Transcendental.Zeta.HaberlandPairing.HaberlandConstantReEqZero
import QOU.Transcendental.Zeta.HaberlandPairing
import MathlibExt.PeriodPolynomialPairing
import QOU.Core.ConjPoly
import Mathlib.MeasureTheory.Integral.Bochner.ContinuousLinearMap
import Mathlib.MeasureTheory.Measure.Lebesgue.Complex
import Mathlib.Analysis.SpecialFunctions.Exp
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.Calculus.FDeriv.Basic

/-!
# `HaberlandPairing`, step 4 of 4: `petersson_eq_zero_of_periods_zero`

Split from `QOU.Transcendental.Zeta.HaberlandPairing` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `HaberlandPairing.lean`, which holds step 1.

Archimedean step: T3 petersson_eq_zero_of_periods_zero
-/

namespace QOU.Transcendental.Zeta.Haberland
open Complex ComplexConjugate MeasureTheory Polynomial PeriodPolynomial

/-- **Zero periods give zero Petersson norm**, by Haberland's formula. -/
theorem petersson_eq_zero_of_periods_zero {k : ℕ} (hk : k ≠ 0) {f : ℂ → ℂ}
    (hf : IsLevelOneCuspForm k f) (h0 : periodPolynomial k f = 0) : petersson k f f = 0 := by
  have h1 := haberland_formula hk hf hf
  rw [h0] at h1
  have h2 : haberlandForm (k - 2) (0 : ℂ[X]) (conjPoly 0) = 0 := by
    simp [haberlandForm, slashT, slashTinv, pairing]
  rw [h2] at h1
  exact (mul_eq_zero.mp h1).resolve_left
    (mul_ne_zero (by norm_num) (pow_ne_zero _ (mul_ne_zero (by norm_num) I_ne_zero)))

end QOU.Transcendental.Zeta.Haberland
