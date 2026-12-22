import QOU.Transcendental.QCalculus.ComplexDilogarithm.MemSlitPlaneOfMemBallHalf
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
# `ComplexDilogarithm`, step 12 of 23: `cLiTwo_analyticAt`

Split from `QOU.Transcendental.QCalculus.ComplexDilogarithm` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 cLiTwo_analyticAt
-/

set_option autoImplicit false


namespace QOU.MathlibExt

open Complex

/-- `cLiTwo` is analytic at each point of the open unit disc. -/
theorem cLiTwo_analyticAt {z : ℂ} (hz : ‖z‖ < 1) : AnalyticAt ℂ cLiTwo z := by
  refine cLiTwo_analyticOnNhd z ?_
  rw [mem_emetric_ball_zero_iff,
    show (1 : ENNReal) = ((1 : NNReal) : ENNReal) by simp, enorm_lt_coe]
  exact_mod_cast hz


end QOU.MathlibExt
