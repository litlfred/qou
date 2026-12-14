import QOU.Transcendental.MathlibExt.Polylog.Basic.AnalyticOnNhdPolylog
import QOU.Transcendental.MathlibExt.Polylog.Basic
import QOU.Core.PolylogTermAlgebra
import Mathlib.NumberTheory.LSeries.RiemannZeta
import Mathlib.Analysis.SpecialFunctions.Complex.LogBounds
import Mathlib.Analysis.Calculus.SmoothSeries
import Mathlib.Analysis.Analytic.OfScalars
import Mathlib.Analysis.Normed.Group.FunctionSeries
import Mathlib.Analysis.PSeries
import Mathlib.RingTheory.RootsOfUnity.PrimitiveRoots
import Mathlib.RingTheory.RootsOfUnity.Complex
import Mathlib.Analysis.Complex.RealDeriv
import Mathlib.Analysis.SpecificLimits.Normed

/-!
# `Basic`, step 19 of 36: `analyticAt_polylog`

Split from `QOU.Transcendental.MathlibExt.Polylog.Basic` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `Basic.lean`, which holds step 1.

Archimedean step: T1 analyticAt_polylog
-/

namespace Polylog
open Complex

/-- `Li_s` is analytic at every point of the open unit disc. -/
theorem analyticAt_polylog (s : ℕ) {z : ℂ} (hz : ‖z‖ < 1) : AnalyticAt ℂ (polylog s) z :=
  analyticOnNhd_polylog s z (by
    rw [mem_emetric_ball_zero_iff, ← ofReal_norm_eq_enorm]
    exact_mod_cast (ENNReal.ofReal_lt_one).mpr hz)

end Polylog
