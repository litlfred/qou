import QOU.Transcendental.MathlibExt.Polylog.Basic.HasFPowerSeriesOnBallPolylog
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
# `Basic`, step 18 of 36: `analyticOnNhd_polylog`

Split from `QOU.Transcendental.MathlibExt.Polylog.Basic` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `Basic.lean`, which holds step 1.

Archimedean step: T1 analyticOnNhd_polylog
-/

namespace Polylog
open Complex

/-- `Li_s` is analytic on the open unit disc. -/
theorem analyticOnNhd_polylog (s : ℕ) :
    AnalyticOnNhd ℂ (polylog s) (EMetric.ball (0 : ℂ) 1) :=
  (hasFPowerSeriesOnBall_polylog s).analyticOnNhd

end Polylog
