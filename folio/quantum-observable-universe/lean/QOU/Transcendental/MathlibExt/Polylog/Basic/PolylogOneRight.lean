import QOU.Transcendental.MathlibExt.Polylog.Basic.PolylogOne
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
# `Basic`, step 15 of 36: `polylog_one_right`

Split from `QOU.Transcendental.MathlibExt.Polylog.Basic` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `Basic.lean`, which holds step 1.

Archimedean step: T2 polylog_one_right
-/

namespace Polylog
open Complex

/-- `Li_s 1 = ζ(s)` for `s ≥ 2`. -/
theorem polylog_one_right {s : ℕ} (hs : 2 ≤ s) : polylog s 1 = riemannZeta s := by
  rw [zeta_nat_eq_tsum_of_gt_one (by omega : 1 < s)]
  have hsum : Summable fun n : ℕ => 1 / ((n + 1 : ℕ) : ℂ) ^ s := by
    exact (summable_term_of_norm_le (z := 1) (by simp) hs).congr fun n => by simp [term]
  rw [tsum_eq_zero_add' (f := fun n : ℕ => 1 / (n : ℂ) ^ s) hsum, polylog]
  have : (s : ℕ) ≠ 0 := by omega
  simp [this]

end Polylog
