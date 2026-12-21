import QOU.Transcendental.BraidsAndKnots.YoungDiagramPincerRemainderBounds.CovLnFLeCovLnUpperNum
import BraidKnotOctonion.SecondMomentKernelVanishes
import QOU.Transcendental.BraidKnotOctonion.YoungDiagramKernelPincerReal
import HeckeTemperleyLieb.MixedCumulantTiltBounds
import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Analysis.Complex.ExponentialBounds
import Mathlib.Tactic.IntervalCases

/-!
# `YoungDiagramPincerRemainderBounds`, step 18 of 22: `tiltNorm_one_eq_cubeSum`

Split from `QOU.Transcendental.BraidsAndKnots.YoungDiagramPincerRemainderBounds` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 tiltNorm_one_eq_cubeSum
-/

set_option autoImplicit false

open scoped BigOperators

namespace QOU.Transcendental.BraidsAndKnots.YoungDiagramPincerRemainderBounds

open QOU.BraidsAndKnots
open QOU.BraidsAndKnots.YoungDiagramKernel
open QOU.BraidsAndKnots.YoungDiagramTransposeBridge
open QOU.BraidsAndKnots.YoungDiagramKernelPincer
open QOU.BraidsAndKnots.SecondMomentKernelVanishes
open HeckeTemperleyLieb.MixedCumulantTiltBounds

/-- At `θ = 1`, `tiltNorm k 1 = (cubeSum k : ℝ)` (`f² · exp(ln f) = f³`). -/
theorem tiltNorm_one_eq_cubeSum (k : ℕ) :
    tiltNorm k 1 = (cubeSum k : ℝ) := by
  have hf := YoungDiagramKernelDimPos.sytDim_pos_of_mem_partsOf k
  have hcast : ((cubeSum k : ℤ) : ℝ) =
      ((partsOf k).map (fun l => ((sytDim l : ℝ)) ^ 3)).sum := by
    unfold cubeSum
    rw [Int.cast_list_sum, List.map_map]
    refine congrArg List.sum (List.map_congr_left fun l _ => ?_)
    simp only [Function.comp_apply]
    push_cast
    ring
  rw [hcast]
  unfold tiltNorm
  refine congrArg List.sum (List.map_congr_left fun l hl => ?_)
  have hfl : (0 : ℝ) < (sytDim l : ℝ) := by exact_mod_cast hf l hl
  unfold tilt
  rw [one_mul, Real.exp_log hfl]
  ring


end QOU.Transcendental.BraidsAndKnots.YoungDiagramPincerRemainderBounds
