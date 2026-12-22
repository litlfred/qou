import QOU.Transcendental.BraidsAndKnots.YoungDiagramPincerRemainderBounds.HasDerivAtTiltedMean
import BraidKnotOctonion.SecondMomentKernelVanishes
import QOU.Transcendental.BraidKnotOctonion.YoungDiagramKernelPincerReal
import HeckeTemperleyLieb.MixedCumulantTiltBounds
import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Analysis.Complex.ExponentialBounds
import Mathlib.Tactic.IntervalCases

/-!
# `YoungDiagramPincerRemainderBounds`, step 8 of 22: `hasDerivAt_tiltedCov`

Split from `QOU.Transcendental.BraidsAndKnots.YoungDiagramPincerRemainderBounds` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 hasDerivAt_tiltedCov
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

/-- **Second Derivative of `tiltedMean` at Arbitrary `θ ∈ ℝ`:** `g_k''(θ) = tiltedCumulant3 k θ`. -/
theorem hasDerivAt_tiltedCov (k : ℕ) (hk : 1 ≤ k) (θ : ℝ) :
    HasDerivAt (tiltedCov k) (tiltedCumulant3 k θ) θ := by
  have hZ0 : tiltLogMoment k θ 0 ≠ 0 := ne_of_gt (tiltLogMoment_zero_pos k hk θ)
  have hZsq : tiltLogMoment k θ 0 ^ 2 ≠ 0 := pow_ne_zero 2 hZ0
  have hdZ0 := hasDerivAt_tiltLogMoment k 0 θ
  have hdZ1 := hasDerivAt_tiltLogMoment k 1 θ
  have hdW0 := hasDerivAt_tiltLogOmegaMoment k 0 θ
  have hdW1 := hasDerivAt_tiltLogOmegaMoment k 1 θ
  have hnum :
      HasDerivAt
        (fun t => clearedCumulant2
          (tiltLogMoment k t 0) (tiltLogMoment k t 1)
          (tiltLogOmegaMoment k t 0) (tiltLogOmegaMoment k t 1))
        ((tiltLogMoment k θ 1 * tiltLogOmegaMoment k θ 1
            + tiltLogMoment k θ 0 * tiltLogOmegaMoment k θ 2)
          - (tiltLogOmegaMoment k θ 1 * tiltLogMoment k θ 1
            + tiltLogOmegaMoment k θ 0 * tiltLogMoment k θ 2)) θ := by
    unfold clearedCumulant2
    exact (hdZ0.mul hdW1).sub (hdW0.mul hdZ1)
  have hden :
      HasDerivAt (fun t => tiltLogMoment k t 0 ^ 2)
        (2 * tiltLogMoment k θ 0 * tiltLogMoment k θ 1) θ := by
    have hp := hdZ0.pow 2
    convert hp using 1
    ring
  have hq := hnum.div hden hZsq
  unfold tiltedCov
  convert hq using 1
  unfold tiltedCumulant3 clearedCumulant3 clearedCumulant2
  field_simp [hZ0]
  ring


end QOU.Transcendental.BraidsAndKnots.YoungDiagramPincerRemainderBounds
