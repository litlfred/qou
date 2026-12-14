import QOU.Transcendental.MathlibExt.Polylog.Basic.HasDerivAtPolylog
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
# `Basic`, step 23 of 36: `mul_deriv_polylog`

Split from `QOU.Transcendental.MathlibExt.Polylog.Basic` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `Basic.lean`, which holds step 1.

Archimedean step: T1 mul_deriv_polylog
-/

namespace Polylog
open Complex

/-- **Derivative law, multiplied out.** For `s ≥ 1` and `‖z‖ < 1`,
`z · Li_s'(z) = Li_{s-1}(z)` (including `z = 0`). -/
theorem mul_deriv_polylog {s : ℕ} (hs : 1 ≤ s) {z : ℂ} (hz : ‖z‖ < 1) :
    z * deriv (polylog s) z = polylog (s - 1) z := by
  rw [(hasDerivAt_polylog_tsum s hz).deriv, mul_tsum_deriv_eq s hs z]

end Polylog
