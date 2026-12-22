import QOU.Transcendental.BraidsAndKnots.YoungDiagramPincerRemainderBounds.TiltedCovZeroEqCovLnF
import BraidKnotOctonion.SecondMomentKernelVanishes
import QOU.Transcendental.BraidKnotOctonion.YoungDiagramKernelPincerReal
import HeckeTemperleyLieb.MixedCumulantTiltBounds
import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Analysis.Complex.ExponentialBounds
import Mathlib.Tactic.IntervalCases

/-!
# `YoungDiagramPincerRemainderBounds`, step 7 of 22: `hasDerivAt_tiltedMean`

Split from `QOU.Transcendental.BraidsAndKnots.YoungDiagramPincerRemainderBounds` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 hasDerivAt_tiltedMean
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

/-- **First Derivative of `tiltedMean` at Arbitrary `θ ∈ ℝ`:** `g_k'(θ) = tiltedCov k θ`. -/
theorem hasDerivAt_tiltedMean (k : ℕ) (hk : 1 ≤ k) (θ : ℝ) :
    HasDerivAt (tiltedMean k) (tiltedCov k θ) θ := by
  have hZ0 : tiltLogMoment k θ 0 ≠ 0 := ne_of_gt (tiltLogMoment_zero_pos k hk θ)
  have heq : tiltedMean k = fun t => tiltLogOmegaMoment k t 0 / tiltLogMoment k t 0 := by
    funext t
    rw [tiltLogOmegaMoment_zero_m, tiltLogMoment_zero_m]
    rfl
  rw [heq]
  have hq := (hasDerivAt_tiltLogOmegaMoment k 0 θ).div (hasDerivAt_tiltLogMoment k 0 θ) hZ0
  convert hq using 1
  unfold tiltedCov clearedCumulant2
  ring


end QOU.Transcendental.BraidsAndKnots.YoungDiagramPincerRemainderBounds
