import QOU.Transcendental.MathlibExt.Polylog.Basic.RealPolylogEqTsumRealTerm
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
# `Basic`, step 3 of 36: `hasSum_pow_succ`

Split from `QOU.Transcendental.MathlibExt.Polylog.Basic` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `Basic.lean`, which holds step 1.

Archimedean step: T2 hasSum_pow_succ
-/

namespace Polylog
open Complex

/-- The shifted geometric series: `∑_{n ≥ 0} x^(n+1) = x / (1 - x)` for `‖x‖ < 1`. -/
theorem hasSum_pow_succ {K : Type*} [NormedDivisionRing K] {x : K} (hx : ‖x‖ < 1) :
    HasSum (fun n : ℕ => x ^ (n + 1)) (x * (1 - x)⁻¹) := by
  have h := (hasSum_geometric_of_norm_lt_one hx).mul_left x
  convert h using 1
  funext n
  rw [pow_succ']

end Polylog
