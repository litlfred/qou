import QOU.Transcendental.QCalculus.ComplexDilogarithm.CLiTwoAnalyticOnNhd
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
# `ComplexDilogarithm`, step 8 of 23: `norm_lt_one_of_mem_ball_half`

Split from `QOU.Transcendental.QCalculus.ComplexDilogarithm` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 norm_lt_one_of_mem_ball_half
-/

set_option autoImplicit false


namespace QOU.MathlibExt

open Complex

/-- `ball(½,½) ⊆ ball(0,1)`, so `cLiTwo` is given by its series there. -/
theorem norm_lt_one_of_mem_ball_half {z : ℂ}
    (hz : z ∈ Metric.ball (1 / 2 : ℂ) (1 / 2)) : ‖z‖ < 1 := by
  rw [Metric.mem_ball, Complex.dist_eq] at hz
  have h : ‖z‖ ≤ ‖z - 1 / 2‖ + ‖(1 / 2 : ℂ)‖ := by
    simpa using norm_add_le (z - 1 / 2) (1 / 2 : ℂ)
  have h2 : ‖(1 / 2 : ℂ)‖ = 1 / 2 := by norm_num
  linarith


end QOU.MathlibExt
