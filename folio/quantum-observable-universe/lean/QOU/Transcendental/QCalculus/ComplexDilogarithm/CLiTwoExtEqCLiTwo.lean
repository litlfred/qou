import QOU.Transcendental.QCalculus.ComplexDilogarithm.CLiTwoEqIntervalIntegral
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
# `ComplexDilogarithm`, step 17 of 23: `cLiTwoExt_eq_cLiTwo`

Split from `QOU.Transcendental.QCalculus.ComplexDilogarithm` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 cLiTwoExt_eq_cLiTwo
-/

set_option autoImplicit false


namespace QOU.MathlibExt

open Complex

/-- On the open unit disc the integral definition and the series agree. -/
theorem cLiTwoExt_eq_cLiTwo {y : ℂ} (hy : ‖y‖ < 1) : cLiTwoExt y = cLiTwo y :=
  (cLiTwo_eq_intervalIntegral hy).symm


end QOU.MathlibExt
