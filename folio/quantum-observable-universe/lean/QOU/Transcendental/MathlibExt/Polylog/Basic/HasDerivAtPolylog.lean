import QOU.Transcendental.MathlibExt.Polylog.Basic.MulTsumDerivEq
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
# `Basic`, step 22 of 36: `hasDerivAt_polylog`

Split from `QOU.Transcendental.MathlibExt.Polylog.Basic` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `Basic.lean`, which holds step 1.

Archimedean step: T1 hasDerivAt_polylog
-/

namespace Polylog
open Complex

/-- **Derivative law.** For `s ≥ 1` and `0 < ‖z‖ < 1`,
`Li_s'(z) = Li_{s-1}(z) / z`. -/
theorem hasDerivAt_polylog {s : ℕ} (hs : 1 ≤ s) {z : ℂ} (hz : ‖z‖ < 1) (hz0 : z ≠ 0) :
    HasDerivAt (polylog s) (polylog (s - 1) z / z) z := by
  have h := hasDerivAt_polylog_tsum s hz
  rwa [← mul_tsum_deriv_eq s hs z, mul_div_cancel_left₀ _ hz0]

end Polylog
