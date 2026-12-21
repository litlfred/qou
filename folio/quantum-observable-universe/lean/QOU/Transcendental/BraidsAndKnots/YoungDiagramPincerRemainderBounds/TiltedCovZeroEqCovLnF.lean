import QOU.Transcendental.BraidsAndKnots.YoungDiagramPincerRemainderBounds.TiltLogMomentZeroPos
import BraidKnotOctonion.SecondMomentKernelVanishes
import QOU.Transcendental.BraidKnotOctonion.YoungDiagramKernelPincerReal
import HeckeTemperleyLieb.MixedCumulantTiltBounds
import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Analysis.Complex.ExponentialBounds
import Mathlib.Tactic.IntervalCases

/-!
# `YoungDiagramPincerRemainderBounds`, step 6 of 22: `tiltedCov_zero_eq_covLnF`

Split from `QOU.Transcendental.BraidsAndKnots.YoungDiagramPincerRemainderBounds` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 tiltedCov_zero_eq_covLnF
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

/-- At `θ = 0`, `tiltedCov k 0` coincides identically with `YoungDiagramKernelPincer.covLnF k`. -/
theorem tiltedCov_zero_eq_covLnF (k : ℕ) (hk : 1 ≤ k) :
    tiltedCov k 0 = covLnF k := by
  have hZ : tiltNorm k 0 ≠ 0 :=
    ne_of_gt (tiltNorm_pos k 0 hk (YoungDiagramKernelDimPos.sytDim_pos_of_mem_partsOf k))
  unfold tiltedCov clearedCumulant2 covLnF lnDimOmegaMoment lnDimMoment tiltedMean
  rw [tiltLogMoment_zero_m, tiltLogOmegaMoment_zero_m]
  have hm1 : tiltLogMoment k 0 1 =
      ((partsOf k).map (fun l => tilt 0 (sytDim l) * Real.log (sytDim l))).sum := by
    unfold tiltLogMoment
    refine congrArg List.sum (List.map_congr_left fun l _ => by simp)
  have hw1 : tiltLogOmegaMoment k 0 1 =
      ((partsOf k).map (fun l =>
        tilt 0 (sytDim l) * Real.log (sytDim l) * (omega3 k l : ℝ))).sum := by
    unfold tiltLogOmegaMoment
    refine congrArg List.sum (List.map_congr_left fun l _ => by simp)
  rw [hm1, hw1]
  field_simp [hZ]


end QOU.Transcendental.BraidsAndKnots.YoungDiagramPincerRemainderBounds
