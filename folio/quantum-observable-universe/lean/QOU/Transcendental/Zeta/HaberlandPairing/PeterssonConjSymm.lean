import QOU.Transcendental.Zeta.HaberlandPairing
import MathlibExt.PeriodPolynomialPairing
import QOU.Core.ConjPoly
import Mathlib.MeasureTheory.Integral.Bochner.ContinuousLinearMap
import Mathlib.MeasureTheory.Measure.Lebesgue.Complex
import Mathlib.Analysis.SpecialFunctions.Exp
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.Calculus.FDeriv.Basic

/-!
# `HaberlandPairing`, step 2 of 4: `petersson_conj_symm`

Split from `QOU.Transcendental.Zeta.HaberlandPairing` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `HaberlandPairing.lean`, which holds step 1.

Archimedean step: T3 petersson_conj_symm
-/

namespace QOU.Transcendental.Zeta.Haberland
open Complex ComplexConjugate MeasureTheory Polynomial PeriodPolynomial

/-- **The Petersson product is Hermitian:** `(g, f) = conj (f, g)`. -/
theorem petersson_conj_symm (k : ℕ) (f g : ℂ → ℂ) :
    petersson k g f = conj (petersson k f g) := by
  rw [petersson, petersson, ← integral_conj]
  congr 1; ext z
  simp only [map_mul, conj_conj, conj_ofReal]
  ring

end QOU.Transcendental.Zeta.Haberland
