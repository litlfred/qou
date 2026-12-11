import QOU.Transcendental.MathlibExt.Polylog.Basic.SummableRealTermOfAbsLt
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
# `Basic`, step 6 of 36: `summable_realTerm_of_abs_le`

Split from `QOU.Transcendental.MathlibExt.Polylog.Basic` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `Basic.lean`, which holds step 1.

Archimedean step: T2 summable_realTerm_of_abs_le
-/

namespace Polylog
open Complex

/-- The real series `∑ x^(n+1)/(n+1)^s` converges for `|x| ≤ 1` when `s ≥ 2`. -/
theorem summable_realTerm_of_abs_le {x : ℝ} (hx : |x| ≤ 1) {s : ℕ} (hs : 2 ≤ s) :
    Summable (realTerm s x) := by
  refine Summable.of_norm_bounded (summable_one_div_succ_pow hs) fun n => ?_
  rw [Real.norm_eq_abs, abs_realTerm]
  exact realTerm_le_inv (abs_nonneg x) hx s n

end Polylog
