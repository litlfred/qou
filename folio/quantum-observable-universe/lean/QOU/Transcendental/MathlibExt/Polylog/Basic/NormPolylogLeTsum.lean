import QOU.Transcendental.MathlibExt.Polylog.Basic.NormPolylogLeOfNormLt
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
# `Basic`, step 11 of 36: `norm_polylog_le_tsum`

Split from `QOU.Transcendental.MathlibExt.Polylog.Basic` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `Basic.lean`, which holds step 1.

Archimedean step: T2 norm_polylog_le_tsum
-/

namespace Polylog
open Complex

/-- On the closed unit disc, for `s ≥ 2`, `‖Li_s z‖ ≤ ∑_{n ≥ 1} 1/nˢ`. -/
theorem norm_polylog_le_tsum {z : ℂ} (hz : ‖z‖ ≤ 1) {s : ℕ} (hs : 2 ≤ s) :
    ‖polylog s z‖ ≤ ∑' n : ℕ, 1 / ((n + 1 : ℕ) : ℝ) ^ s :=
  tsum_of_norm_bounded (summable_one_div_succ_pow hs).hasSum fun n =>
    (norm_term s z n).trans_le (realTerm_le_inv (norm_nonneg z) hz s n)

end Polylog
