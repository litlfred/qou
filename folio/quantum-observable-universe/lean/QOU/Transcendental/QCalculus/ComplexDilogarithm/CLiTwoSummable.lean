import QOU.Transcendental.QCalculus.ComplexDilogarithm.CLiTwoTermNormLe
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
# `ComplexDilogarithm`, step 3 of 23: `cLiTwo_summable`

Split from `QOU.Transcendental.QCalculus.ComplexDilogarithm` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 cLiTwo_summable
-/

set_option autoImplicit false


namespace QOU.MathlibExt

open Complex

/-- The defining series converges on the open unit disc. -/
theorem cLiTwo_summable {z : ℂ} (hz : ‖z‖ < 1) :
    Summable fun k : ℕ => z ^ (k + 1) / ((k : ℂ) + 1) ^ 2 := by
  refine Summable.of_norm_bounded (g := fun k : ℕ => ‖z‖ ^ (k + 1)) ?_ ?_
  · exact (summable_geometric_of_lt_one (norm_nonneg z) hz).mul_left ‖z‖ |>.congr
      fun k => by rw [pow_succ']
  · intro k
    exact cLiTwo_term_norm_le z k

/-! ### Standard power-series indexing

`cLiTwo` is written `∑' k, z^(k+1)/(k+1)²` so that it matches
`QPochhammer.LiTwo` term by term (which is what makes `cLiTwo_ofReal`
unconditional). Mathlib's power-series machinery — `FormalMultilinearSeries.
ofScalars`, whose sum is `∑' n, cₙ • xⁿ` — wants the other indexing.

Rather than redefine `cLiTwo` and break the bridge, the two indexings are
reconciled here. This is step 1 of the analyticity route recorded in bean
`qou-gkco`; steps 2–3 (radius `= 1`, hence `AnalyticOnNhd` on the disc) are
not done. -/


end QOU.MathlibExt
