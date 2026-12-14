import QOU.Transcendental.MathlibExt.Polylog.Basic.MonotoneOnRealPolylogIco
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
# `Basic`, step 35 of 36: `monotoneOn_realPolylog_Icc`

Split from `QOU.Transcendental.MathlibExt.Polylog.Basic` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `Basic.lean`, which holds step 1.

Archimedean step: T3 monotoneOn_realPolylog_Icc
-/

namespace Polylog
open Complex

/-- For `s ≥ 2`, `realPolylog s` is monotone on `[0, 1]`. -/
theorem monotoneOn_realPolylog_Icc {s : ℕ} (hs : 2 ≤ s) :
    MonotoneOn (realPolylog s) (Set.Icc 0 1) := by
  intro x hx y hy hxy
  have habs : ∀ t ∈ Set.Icc (0 : ℝ) 1, |t| ≤ 1 := fun t ht => by
    rw [abs_of_nonneg ht.1]; exact ht.2
  exact Summable.tsum_le_tsum (fun n => realTerm_mono hx.1 hxy s n)
    (summable_realTerm_of_abs_le (habs x hx) hs) (summable_realTerm_of_abs_le (habs y hy) hs)

end Polylog
