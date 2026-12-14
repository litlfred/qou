import QOU.Transcendental.MathlibExt.Polylog.Basic.PolylogZero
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
# `Basic`, step 14 of 36: `polylog_one`

Split from `QOU.Transcendental.MathlibExt.Polylog.Basic` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `Basic.lean`, which holds step 1.

Archimedean step: T2 polylog_one
-/

namespace Polylog
open Complex

/-- `Li_1 z = -log (1 - z)` on the open unit disc (principal branch). -/
theorem polylog_one {z : ℂ} (hz : ‖z‖ < 1) : polylog 1 z = -Complex.log (1 - z) := by
  have h := Complex.hasSum_taylorSeries_neg_log hz
  have h2 := h.tsum_eq
  rw [h.summable.tsum_eq_zero_add] at h2
  rw [← h2, polylog]
  simp

end Polylog
