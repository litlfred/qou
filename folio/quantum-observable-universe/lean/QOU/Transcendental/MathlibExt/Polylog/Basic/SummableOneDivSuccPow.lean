import QOU.Transcendental.MathlibExt.Polylog.Basic.HasSumPowSucc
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
# `Basic`, step 4 of 36: `summable_one_div_succ_pow`

Split from `QOU.Transcendental.MathlibExt.Polylog.Basic` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `Basic.lean`, which holds step 1.

Archimedean step: T2 summable_one_div_succ_pow
-/

namespace Polylog
open Complex

/-- The tail `ζ`-series `∑_{n ≥ 0} 1/(n+1)^s` converges for `s ≥ 2`. -/
theorem summable_one_div_succ_pow {s : ℕ} (hs : 2 ≤ s) :
    Summable fun n : ℕ => 1 / ((n + 1 : ℕ) : ℝ) ^ s :=
  (summable_nat_add_iff 1 (f := fun n : ℕ => 1 / (n : ℝ) ^ s)).mpr
    (Real.summable_one_div_nat_pow.mpr (by omega))

end Polylog
