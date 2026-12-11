import QOU.Transcendental.MathlibExt.Polylog.Basic.MonotoneOnRealPolylogIcc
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
# `Basic`, step 36 of 36: `realPolylog_le_zeta`

Split from `QOU.Transcendental.MathlibExt.Polylog.Basic` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `Basic.lean`, which holds step 1.

Archimedean step: T2 realPolylog_le_zeta
-/

namespace Polylog
open Complex

/-- For `s ≥ 2` and `0 ≤ x ≤ 1`, `0 ≤ realPolylog s x ≤ ζ(s)`. -/
theorem realPolylog_le_zeta {s : ℕ} (hs : 2 ≤ s) {x : ℝ} (hx : x ∈ Set.Icc (0 : ℝ) 1) :
    realPolylog s x ≤ (riemannZeta s).re := by
  rw [← realPolylog_one_right_eq_re hs]
  exact monotoneOn_realPolylog_Icc hs hx ⟨zero_le_one, le_rfl⟩ hx.2

end Polylog
