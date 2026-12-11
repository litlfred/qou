import QOU.Transcendental.MathlibExt.Polylog.Basic.SummableTermOfNormLe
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
# `Basic`, step 10 of 36: `norm_polylog_le_of_norm_lt`

Split from `QOU.Transcendental.MathlibExt.Polylog.Basic` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `Basic.lean`, which holds step 1.

Archimedean step: T2 norm_polylog_le_of_norm_lt
-/

namespace Polylog
open Complex

/-! ### Closed-form bounds -/

/-- On the open unit disc, `‖Li_s z‖ ≤ ‖z‖ / (1 - ‖z‖)` for every weight `s`. -/
theorem norm_polylog_le_of_norm_lt {z : ℂ} (hz : ‖z‖ < 1) (s : ℕ) :
    ‖polylog s z‖ ≤ ‖z‖ / (1 - ‖z‖) := by
  have h := hasSum_pow_succ (x := ‖z‖) (by rwa [norm_norm])
  rw [← div_eq_mul_inv] at h
  exact tsum_of_norm_bounded h fun n =>
    (norm_term s z n).trans_le (realTerm_le_pow (norm_nonneg z) s n)

end Polylog
