import QOU.Transcendental.MathlibExt.Polylog.Basic.RealPolylogOneRightEqRe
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
# `Basic`, step 31 of 36: `norm_polylog_le_zeta`

Split from `QOU.Transcendental.MathlibExt.Polylog.Basic` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `Basic.lean`, which holds step 1.

Archimedean step: T2 norm_polylog_le_zeta
-/

namespace Polylog
open Complex

/-- For `s ≥ 2` and `‖z‖ ≤ 1`, `‖Li_s z‖ ≤ ζ(s)`. -/
theorem norm_polylog_le_zeta {z : ℂ} (hz : ‖z‖ ≤ 1) {s : ℕ} (hs : 2 ≤ s) :
    ‖polylog s z‖ ≤ (riemannZeta s).re := by
  rw [← realPolylog_one_right_eq_re hs, realPolylog]
  simpa using norm_polylog_le_tsum hz hs

end Polylog
