import QOU.Transcendental.BraidsAndKnots.YoungDiagramPincerRemainderBounds.LegA3StrictOfLeFourteen
import BraidKnotOctonion.SecondMomentKernelVanishes
import QOU.Transcendental.BraidKnotOctonion.YoungDiagramKernelPincerReal
import HeckeTemperleyLieb.MixedCumulantTiltBounds
import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Analysis.Complex.ExponentialBounds
import Mathlib.Tactic.IntervalCases

/-!
# `YoungDiagramPincerRemainderBounds`, step 22 of 22: `kernelPincerLegs_of_le_fourteen`

Split from `QOU.Transcendental.BraidsAndKnots.YoungDiagramPincerRemainderBounds` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 kernelPincerLegs_of_le_fourteen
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

/-- **Unconditional `KernelPincerLegs k` Certification for `3 ≤ k ≤ 14` (`0 sorry`, `0` custom axioms).** -/
theorem kernelPincerLegs_of_le_fourteen (k : ℕ) (hk3 : 3 ≤ k) (hk14 : k ≤ 14) :
    KernelPincerLegs k where
  mean_zero := tiltedMean_theta_zero k
  leg_A2 := le_of_lt (covLnF_neg_of_le_fourteen k hk3 hk14)
  leg_A3 := le_of_lt (leg_A3_strict_of_le_fourteen k hk3 hk14)


end QOU.Transcendental.BraidsAndKnots.YoungDiagramPincerRemainderBounds
