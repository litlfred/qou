import QOU.Transcendental.MathlibExt.Polylog.Basic.SummableTermIff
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
# `Basic`, step 8 of 36: `summable_term_of_norm_lt`

Split from `QOU.Transcendental.MathlibExt.Polylog.Basic` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `Basic.lean`, which holds step 1.

Archimedean step: T2 summable_term_of_norm_lt
-/

namespace Polylog
open Complex

/-- `Li_s` converges on the open unit disc, for every weight `s`. -/
theorem summable_term_of_norm_lt {z : ℂ} (hz : ‖z‖ < 1) (s : ℕ) : Summable (term s z) :=
  (summable_term_iff s z).mpr
    (summable_realTerm_of_abs_lt (by rwa [abs_of_nonneg (norm_nonneg z)]) s)

end Polylog
