import QOU.Transcendental.QCalculus.ComplexDilogarithm.CLiTwoAnalyticOnNhdBallHalf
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
# `ComplexDilogarithm`, step 14 of 23: `cLiTwo_one_sub_analyticOnNhd_ball_half`

Split from `QOU.Transcendental.QCalculus.ComplexDilogarithm` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 cLiTwo_one_sub_analyticOnNhd_ball_half
-/

set_option autoImplicit false


namespace QOU.MathlibExt

open Complex

/-- The reflected summand. Uses `one_sub_mem_ball_half` — this is where the
self-mapping of the ball under `z ↦ 1−z` earns its keep. -/
theorem cLiTwo_one_sub_analyticOnNhd_ball_half :
    AnalyticOnNhd ℂ (fun z => cLiTwo (1 - z)) (Metric.ball (1 / 2 : ℂ) (1 / 2)) :=
  fun _ hz =>
    AnalyticAt.comp
      (cLiTwo_analyticAt (norm_lt_one_of_mem_ball_half (one_sub_mem_ball_half hz)))
      (analyticAt_const.sub analyticAt_id)


end QOU.MathlibExt
