import QOU.Transcendental.QCalculus.ComplexDilogarithm.OneSubMemBallHalf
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
# `ComplexDilogarithm`, step 10 of 23: `re_pos_of_mem_ball_half`

Split from `QOU.Transcendental.QCalculus.ComplexDilogarithm` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 re_pos_of_mem_ball_half
-/

set_option autoImplicit false


namespace QOU.MathlibExt

open Complex

/-- `Re z > 0` on `ball(½,½)`, so `log z` and `log (1−z)` avoid the branch cut. -/
theorem re_pos_of_mem_ball_half {z : ℂ}
    (hz : z ∈ Metric.ball (1 / 2 : ℂ) (1 / 2)) : 0 < z.re := by
  rw [Metric.mem_ball, Complex.dist_eq] at hz
  have h : |(z - 1 / 2).re| ≤ ‖z - 1 / 2‖ := by
    simpa using RCLike.abs_re_le_norm (z - 1 / 2)
  have hre : (z - 1 / 2).re = z.re - 1 / 2 := by simp
  rw [hre] at h
  have hlt : |z.re - 1 / 2| < 1 / 2 := lt_of_le_of_lt h hz
  have := (abs_lt.mp hlt).1
  linarith


end QOU.MathlibExt
