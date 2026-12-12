import QOU.Transcendental.MathlibExt.Polylog.Basic.SummableRealTermOfAbsLe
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
# `Basic`, step 7 of 36: `summable_term_iff`

Split from `QOU.Transcendental.MathlibExt.Polylog.Basic` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `Basic.lean`, which holds step 1.

Archimedean step: T2 summable_term_iff
-/

namespace Polylog
open Complex

/-- The complex series converges exactly when the real series of norms does:
summability of `∑ z^(n+1)/(n+1)^s` depends only on `‖z‖`. -/
theorem summable_term_iff (s : ℕ) (z : ℂ) :
    Summable (term s z) ↔ Summable (realTerm s ‖z‖) := by
  rw [← summable_norm_iff]
  simp only [norm_term]

end Polylog
