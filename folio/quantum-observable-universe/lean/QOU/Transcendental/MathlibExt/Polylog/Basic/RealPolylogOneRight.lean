import QOU.Transcendental.MathlibExt.Polylog.Basic.RealPolylogZeroRight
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
# `Basic`, step 29 of 36: `realPolylog_one_right`

Split from `QOU.Transcendental.MathlibExt.Polylog.Basic` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `Basic.lean`, which holds step 1.

Archimedean step: T2 realPolylog_one_right
-/

namespace Polylog
open Complex

/-- For `s ≥ 2`, `realPolylog s 1 = ζ(s)` (as complex numbers). -/
theorem realPolylog_one_right {s : ℕ} (hs : 2 ≤ s) :
    (realPolylog s 1 : ℂ) = riemannZeta s := by
  rw [← polylog_ofReal, Complex.ofReal_one, polylog_one_right hs]

end Polylog
