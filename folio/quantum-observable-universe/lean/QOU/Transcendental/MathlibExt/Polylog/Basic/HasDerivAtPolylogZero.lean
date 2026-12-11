import QOU.Transcendental.MathlibExt.Polylog.Basic.MulDerivPolylog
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
# `Basic`, step 24 of 36: `hasDerivAt_polylog_zero`

Split from `QOU.Transcendental.MathlibExt.Polylog.Basic` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `Basic.lean`, which holds step 1.

Archimedean step: T1 hasDerivAt_polylog_zero
-/

namespace Polylog
open Complex

/-- `Li_s'(0) = 1` for every weight `s`. -/
theorem hasDerivAt_polylog_zero (s : ℕ) : HasDerivAt (polylog s) 1 0 := by
  have h := hasDerivAt_polylog_tsum s (z := 0) (by simp)
  rw [tsum_eq_single 0 (fun n hn => by simp [hn])] at h
  simpa using h

end Polylog
