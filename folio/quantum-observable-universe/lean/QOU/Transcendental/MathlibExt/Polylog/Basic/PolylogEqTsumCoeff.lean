import QOU.Transcendental.MathlibExt.Polylog.Basic.PolylogOneRight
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
# `Basic`, step 16 of 36: `polylog_eq_tsum_coeff`

Split from `QOU.Transcendental.MathlibExt.Polylog.Basic` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `Basic.lean`, which holds step 1.

Archimedean step: T2 polylog_eq_tsum_coeff
-/

namespace Polylog
open Complex

/-- In standard indexing, `Li_s z = ∑_{n ≥ 0} cₙ zⁿ` wherever the series converges. -/
theorem polylog_eq_tsum_coeff {s : ℕ} {z : ℂ} (h : Summable (term s z)) :
    polylog s z = ∑' n : ℕ, coeff s n * z ^ n := by
  rw [tsum_eq_zero_add' (f := fun n => coeff s n * z ^ n)]
  · simp only [coeff, if_true, zero_mul, zero_add, Nat.succ_ne_zero, if_false]
    refine tsum_congr fun n => ?_
    simp [div_eq_mul_inv, mul_comm]
  · refine h.congr fun n => ?_
    simp [term, coeff, div_eq_mul_inv, mul_comm]

end Polylog
