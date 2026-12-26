import QOU.Transcendental.QCalculus.ComplexDilogarithm.CLiTwoEqTsumCoeff
import Mathlib.Analysis.SpecificLimits.Normed
import Mathlib.Analysis.SpecialFunctions.Complex.Log
import Mathlib.Analysis.SpecialFunctions.Complex.Analytic
import Mathlib.Analysis.Analytic.OfScalars
import Mathlib.Analysis.Analytic.Basic
import Mathlib.Analysis.Analytic.ChangeOrigin
import Mathlib.MeasureTheory.Integral.DominatedConvergence
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.Analysis.SpecialFunctions.Complex.LogBounds

/-!
# `ComplexDilogarithm`, step 6 of 23: `cLiTwo_hasFPowerSeriesOnBall`

Split from `QOU.Transcendental.QCalculus.ComplexDilogarithm` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 cLiTwo_hasFPowerSeriesOnBall
-/

set_option autoImplicit false


namespace QOU.MathlibExt

open Complex

/-- **Step 3: `cLiTwo` is represented by its power series on the unit ball.** -/
theorem cLiTwo_hasFPowerSeriesOnBall :
    HasFPowerSeriesOnBall cLiTwo
      (FormalMultilinearSeries.ofScalars ℂ (cLiTwoCoeff (K := ℂ))) 0 1 := by
  have hrad : 0 < (FormalMultilinearSeries.ofScalars ℂ (cLiTwoCoeff (K := ℂ))).radius :=
    lt_of_lt_of_le (by norm_num) cLiTwo_radius_ge_one
  refine (((FormalMultilinearSeries.ofScalars ℂ (cLiTwoCoeff (K := ℂ))).hasFPowerSeriesOnBall
    hrad).mono (by norm_num) cLiTwo_radius_ge_one).congr ?_
  intro z hz
  rw [mem_emetric_ball_zero_iff] at hz
  have hz' : ‖z‖ < 1 := by
    rw [show (1 : ENNReal) = ((1 : NNReal) : ENNReal) by simp, enorm_lt_coe] at hz
    exact_mod_cast hz
  have hsum : (FormalMultilinearSeries.ofScalars ℂ (cLiTwoCoeff (K := ℂ))).sum z
      = ∑' n : ℕ, cLiTwoCoeff n * z ^ n := by
    simpa [smul_eq_mul] using
      congrFun (FormalMultilinearSeries.ofScalarsSum_eq_tsum (cLiTwoCoeff (K := ℂ))) z
  rw [hsum, ← cLiTwo_eq_tsum_coeff hz']


end QOU.MathlibExt
