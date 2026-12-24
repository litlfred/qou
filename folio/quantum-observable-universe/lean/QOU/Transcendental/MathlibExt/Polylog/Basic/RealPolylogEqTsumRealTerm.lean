import QOU.Transcendental.MathlibExt.Polylog.Basic.NormTerm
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
# `Basic`, step 3 of 37: `realPolylog_eq_tsum_realTerm`

Split from `QOU.Transcendental.MathlibExt.Polylog.Basic` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `Basic.lean`, which holds step 1.

Archimedean step: T2 realPolylog_eq_tsum_realTerm
-/

namespace Polylog
open Complex

/-- The real polylogarithm is the sum of its terms `realTerm s x n`. -/
theorem realPolylog_eq_tsum_realTerm (s : ℕ) (x : ℝ) :
    realPolylog s x = ∑' n, realTerm s x n := rfl

end Polylog
