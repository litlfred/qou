import QOU.Transcendental.QCalculus.ComplexDilogarithm.RePosOfMemBallHalf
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
# `ComplexDilogarithm`, step 11 of 23: `mem_slitPlane_of_mem_ball_half`

Split from `QOU.Transcendental.QCalculus.ComplexDilogarithm` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 mem_slitPlane_of_mem_ball_half
-/

set_option autoImplicit false


namespace QOU.MathlibExt

open Complex

/-- `ball(½,½) ⊆ slitPlane` — immediate from `Re z > 0`. -/
theorem mem_slitPlane_of_mem_ball_half {z : ℂ}
    (hz : z ∈ Metric.ball (1 / 2 : ℂ) (1 / 2)) : z ∈ slitPlane :=
  mem_slitPlane_iff.2 (Or.inl (re_pos_of_mem_ball_half hz))

/-! ### All four ingredients are analytic on `ball(½, ½)`

`cLiTwo z`, `cLiTwo (1−z)`, `log z`, `log (1−z)` — the pointwise form of the
three domain facts above. Together these make the reflection identity's two
sides analytic on the ball, which is the hypothesis the identity theorem
(`AnalyticOnNhd.eqOn_of_preconnected_of_frequently_eq`) consumes. -/


end QOU.MathlibExt
