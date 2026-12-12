import QOU.Transcendental.MathlibExt.Polylog.Basic.PolylogZeroRight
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
# `Basic`, step 13 of 36: `polylog_zero`

Split from `QOU.Transcendental.MathlibExt.Polylog.Basic` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `Basic.lean`, which holds step 1.

Archimedean step: T2 polylog_zero
-/

namespace Polylog
open Complex

/-- `Li_0 z = z / (1 - z)` on the open unit disc. -/
theorem polylog_zero {z : ℂ} (hz : ‖z‖ < 1) : polylog 0 z = z / (1 - z) := by
  rw [div_eq_mul_inv, ← (hasSum_pow_succ hz).tsum_eq, polylog]
  simp only [pow_zero, div_one]

end Polylog
