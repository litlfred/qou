import QOU.Transcendental.QCalculus.ComplexDilogarithm.IntervalIntegrableLogOneSubDiv
import Mathlib.Analysis.SpecificLimits.Normed
import Mathlib.Analysis.SpecialFunctions.Complex.Log
import Mathlib.Analysis.SpecialFunctions.Complex.Analytic
import Mathlib.Analysis.Analytic.OfScalars
import Mathlib.Analysis.Analytic.Basic
import Mathlib.Analysis.Analytic.ChangeOrigin
import Mathlib.MeasureTheory.Integral.DominatedConvergence
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.Analysis.SpecialFunctions.Complex.LogBounds

/-!
# `ComplexDilogarithm`, step 21 of 23: `intervalIntegral_conj`

Split from `QOU.Transcendental.QCalculus.ComplexDilogarithm` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 intervalIntegral_conj
-/

set_option autoImplicit false


namespace QOU.MathlibExt

open Complex

/-- Conjugation passes through an interval integral, with **no integrability
hypothesis**: `conj` is a linear isometry, so where `f` fails to be integrable
so does `conj ∘ f`, and both sides are Bochner's junk value `0`. -/
theorem intervalIntegral_conj {a b : ℝ} {f : ℝ → ℂ} :
    (∫ z in a..b, (starRingEnd ℂ) (f z)) = (starRingEnd ℂ) (∫ z in a..b, f z) := by
  simp only [intervalIntegral, _root_.integral_conj, map_sub]


end QOU.MathlibExt
