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
# `Basic`, step 2 of 37: `norm_term`

Split from `QOU.Transcendental.MathlibExt.Polylog.Basic` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `Basic.lean`, which holds step 1.

Archimedean step: T1 norm_term
-/

namespace Polylog
open Complex

/-! ### Elementary term estimates -/

/-- The norm of a complex term is the real term at `‖z‖`:
`‖z^(n+1)/(n+1)^s‖ = ‖z‖^(n+1)/(n+1)^s`. -/
theorem norm_term (s : ℕ) (z : ℂ) (n : ℕ) : ‖term s z n‖ = realTerm s ‖z‖ n := by
  rw [term, realTerm, norm_div, norm_pow, norm_pow, Complex.norm_natCast]

end Polylog
