import QOU.Transcendental.MathlibExt.Polylog.Basic.HasDerivAtPolylogZero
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
# `Basic`, step 25 of 36: `continuousOn_polylog_closedBall`

Split from `QOU.Transcendental.MathlibExt.Polylog.Basic` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `Basic.lean`, which holds step 1.

Archimedean step: T2 continuousOn_polylog_closedBall
-/

namespace Polylog
open Complex

/-! ### Continuity on the closed disc -/

/-- For `s ≥ 2`, `Li_s` is continuous on the closed unit disc `‖z‖ ≤ 1`. -/
theorem continuousOn_polylog_closedBall {s : ℕ} (hs : 2 ≤ s) :
    ContinuousOn (polylog s) (Metric.closedBall (0 : ℂ) 1) := by
  have := continuousOn_tsum (f := fun n z => term s z n) (s := Metric.closedBall (0 : ℂ) 1)
    (fun n => ((continuous_pow (n + 1)).div_const _).continuousOn)
    (summable_one_div_succ_pow hs) (fun n z hz => (norm_term s z n).trans_le
      (realTerm_le_inv (norm_nonneg z) (mem_closedBall_zero_iff.mp hz) s n))
  exact this

end Polylog
