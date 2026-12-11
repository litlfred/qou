import QOU.Transcendental.MathlibExt.Polylog.Basic.HasDerivAtRealPolylog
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
# `Basic`, step 33 of 36: `realPolylog_nonneg`

Split from `QOU.Transcendental.MathlibExt.Polylog.Basic` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `Basic.lean`, which holds step 1.

Archimedean step: T3 realPolylog_nonneg
-/

namespace Polylog
open Complex

/-- For `0 ≤ x`, `realPolylog s x ≥ 0`. -/
theorem realPolylog_nonneg (s : ℕ) {x : ℝ} (hx : 0 ≤ x) : 0 ≤ realPolylog s x :=
  tsum_nonneg fun n => realTerm_nonneg hx s n

end Polylog
