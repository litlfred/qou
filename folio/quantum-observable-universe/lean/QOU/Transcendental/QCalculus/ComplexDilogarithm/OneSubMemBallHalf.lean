import QOU.Transcendental.QCalculus.ComplexDilogarithm.NormLtOneOfMemBallHalf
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
# `ComplexDilogarithm`, step 9 of 23: `one_sub_mem_ball_half`

Split from `QOU.Transcendental.QCalculus.ComplexDilogarithm` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 one_sub_mem_ball_half
-/

set_option autoImplicit false


namespace QOU.MathlibExt

open Complex

/-- `z ↦ 1 − z` maps `ball(½,½)` to itself, so `cLiTwo (1−z)` is fine too. -/
theorem one_sub_mem_ball_half {z : ℂ}
    (hz : z ∈ Metric.ball (1 / 2 : ℂ) (1 / 2)) :
    1 - z ∈ Metric.ball (1 / 2 : ℂ) (1 / 2) := by
  rw [Metric.mem_ball, Complex.dist_eq] at hz ⊢
  have : (1 : ℂ) - z - 1 / 2 = -(z - 1 / 2) := by ring
  rw [this, norm_neg]
  exact hz


end QOU.MathlibExt
