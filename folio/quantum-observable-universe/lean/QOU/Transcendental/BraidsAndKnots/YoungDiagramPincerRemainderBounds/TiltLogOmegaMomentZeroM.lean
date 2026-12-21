import QOU.Transcendental.BraidsAndKnots.YoungDiagramPincerRemainderBounds
import BraidKnotOctonion.SecondMomentKernelVanishes
import QOU.Transcendental.BraidKnotOctonion.YoungDiagramKernelPincerReal
import HeckeTemperleyLieb.MixedCumulantTiltBounds
import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Analysis.Complex.ExponentialBounds
import Mathlib.Tactic.IntervalCases

/-!
# `YoungDiagramPincerRemainderBounds`, step 2 of 22: `tiltLogOmegaMoment_zero_m`

Split from `QOU.Transcendental.BraidsAndKnots.YoungDiagramPincerRemainderBounds` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 tiltLogOmegaMoment_zero_m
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

/-- At `m = 0`, `tiltLogOmegaMoment k θ 0` is `tiltOmega k θ`. -/
theorem tiltLogOmegaMoment_zero_m (k : ℕ) (θ : ℝ) :
    tiltLogOmegaMoment k θ 0 = tiltOmega k θ := by
  unfold tiltLogOmegaMoment tiltOmega
  refine congrArg List.sum (List.map_congr_left fun l _ => ?_)
  simp


end QOU.Transcendental.BraidsAndKnots.YoungDiagramPincerRemainderBounds
