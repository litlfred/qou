import QOU.Transcendental.QCalculus.ComplexDilogarithm.CLiTwoAnalyticAt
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
# `ComplexDilogarithm`, step 13 of 23: `cLiTwo_analyticOnNhd_ball_half`

Split from `QOU.Transcendental.QCalculus.ComplexDilogarithm` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 cLiTwo_analyticOnNhd_ball_half
-/

set_option autoImplicit false


namespace QOU.MathlibExt

open Complex

theorem cLiTwo_analyticOnNhd_ball_half :
    AnalyticOnNhd ℂ cLiTwo (Metric.ball (1 / 2 : ℂ) (1 / 2)) :=
  fun _ hz => cLiTwo_analyticAt (norm_lt_one_of_mem_ball_half hz)


end QOU.MathlibExt
