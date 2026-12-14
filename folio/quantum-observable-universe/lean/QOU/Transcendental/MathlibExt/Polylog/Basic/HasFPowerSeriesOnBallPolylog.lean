import QOU.Transcendental.MathlibExt.Polylog.Basic.PolylogEqTsumCoeff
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
# `Basic`, step 17 of 36: `hasFPowerSeriesOnBall_polylog`

Split from `QOU.Transcendental.MathlibExt.Polylog.Basic` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `Basic.lean`, which holds step 1.

Archimedean step: T1 hasFPowerSeriesOnBall_polylog
-/

namespace Polylog
open Complex

/-- `Li_s` is represented on the open unit ball by its power series `∑ zⁿ/nˢ`. -/
theorem hasFPowerSeriesOnBall_polylog (s : ℕ) :
    HasFPowerSeriesOnBall (polylog s)
      (FormalMultilinearSeries.ofScalars ℂ (coeff s)) 0 1 := by
  have hrad : 0 < (FormalMultilinearSeries.ofScalars ℂ (coeff s)).radius :=
    lt_of_lt_of_le (by norm_num) (radius_coeff_ge_one s)
  refine (((FormalMultilinearSeries.ofScalars ℂ (coeff s)).hasFPowerSeriesOnBall
    hrad).mono (by norm_num) (radius_coeff_ge_one s)).congr ?_
  intro z hz
  rw [mem_emetric_ball_zero_iff] at hz
  have hz' : ‖z‖ < 1 := by
    rw [show (1 : ENNReal) = ((1 : NNReal) : ENNReal) by simp, enorm_lt_coe] at hz
    exact_mod_cast hz
  have hsum : (FormalMultilinearSeries.ofScalars ℂ (coeff s)).sum z
      = ∑' n : ℕ, coeff s n * z ^ n := by
    simpa [smul_eq_mul] using
      congrFun (FormalMultilinearSeries.ofScalarsSum_eq_tsum (coeff s)) z
  rw [hsum, ← polylog_eq_tsum_coeff (summable_term_of_norm_lt hz' s)]

end Polylog
