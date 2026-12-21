import QOU.Transcendental.BraidsAndKnots.YoungDiagramPincerRemainderBounds.CovLnFNegOfLeFourteen
import BraidKnotOctonion.SecondMomentKernelVanishes
import QOU.Transcendental.BraidKnotOctonion.YoungDiagramKernelPincerReal
import HeckeTemperleyLieb.MixedCumulantTiltBounds
import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Analysis.Complex.ExponentialBounds
import Mathlib.Tactic.IntervalCases

/-!
# `YoungDiagramPincerRemainderBounds`, step 21 of 22: `leg_A3_strict_of_le_fourteen`

Split from `QOU.Transcendental.BraidsAndKnots.YoungDiagramPincerRemainderBounds` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 leg_A3_strict_of_le_fourteen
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

/-- **Unconditional Strict Leg `[A3]` (`|tiltedMean k 1 - covLnF k| < -covLnF k`) for `3 ≤ k ≤ 14` (`qou-4wl1`).** -/
theorem leg_A3_strict_of_le_fourteen (k : ℕ) (hk3 : 3 ≤ k) (hk14 : k ≤ 14) :
    |tiltedMean k 1 - covLnF k| < -(covLnF k) :=
  (strict_pincer_legs_of_cert (Q := 8) (by decide) (by omega)
    (pincerCertProp_eight_of_le_fourteen k hk3 hk14)).2


end QOU.Transcendental.BraidsAndKnots.YoungDiagramPincerRemainderBounds
