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

/-- **Zero periods give zero Petersson norm** under Haberland's formula. -/
theorem petersson_eq_zero_of_periods_zero {k : ℕ} [h : HaberlandFormula k] {f : ℂ → ℂ}
    (hf : IsLevelOneCuspForm k f) (h0 : periodPolynomial k f = 0) : petersson k f f = 0 := by
  obtain ⟨c, hc0, hc⟩ := h.identity
  have := hc f f hf hf
  rw [h0, haberlandForm, slashT, slashTinv] at this
  simp only [zero_comp, sub_zero] at this
  have hz : pairing (k - 2) (0 : ℂ[X]) (conjPoly 0) = 0 := by simp [pairing]
  rw [hz] at this
  exact (mul_eq_zero.mp this).resolve_left hc0

end QOU.Transcendental.Zeta.Haberland
