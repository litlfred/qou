import QOU.Transcendental.MathlibExt.Polylog.Basic.ContinuousOnPolylogClosedBall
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
# `Basic`, step 26 of 36: `polylog_ofReal`

Split from `QOU.Transcendental.MathlibExt.Polylog.Basic` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `Basic.lean`, which holds step 1.

Archimedean step: T2 polylog_ofReal
-/

namespace Polylog
open Complex

/-! ### The real polylogarithm -/

/-- On real arguments `Li_s` is real: `Li_s(x) = realPolylog s x` for every real `x`. -/
theorem polylog_ofReal (s : ℕ) (x : ℝ) : polylog s (x : ℂ) = (realPolylog s x : ℂ) := by
  rw [realPolylog, Complex.ofReal_tsum, polylog]
  refine tsum_congr fun n => ?_
  push_cast
  rfl

end Polylog
