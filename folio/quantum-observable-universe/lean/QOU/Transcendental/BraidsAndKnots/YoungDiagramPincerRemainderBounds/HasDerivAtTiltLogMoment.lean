import QOU.Transcendental.BraidsAndKnots.YoungDiagramPincerRemainderBounds.TiltLogOmegaMomentZeroM
import BraidKnotOctonion.SecondMomentKernelVanishes
import QOU.Transcendental.BraidKnotOctonion.YoungDiagramKernelPincerReal
import HeckeTemperleyLieb.MixedCumulantTiltBounds
import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Analysis.Complex.ExponentialBounds
import Mathlib.Tactic.IntervalCases

/-!
# `YoungDiagramPincerRemainderBounds`, step 3 of 22: `hasDerivAt_tiltLogMoment`

Split from `QOU.Transcendental.BraidsAndKnots.YoungDiagramPincerRemainderBounds` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 hasDerivAt_tiltLogMoment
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

/-- Term-by-term derivative `(d/dθ) Z_m(θ) = Z_{m+1}(θ)`. -/
theorem hasDerivAt_tiltLogMoment (k m : ℕ) (θ : ℝ) :
    HasDerivAt (fun t => tiltLogMoment k t m) (tiltLogMoment k θ (m + 1)) θ := by
  unfold tiltLogMoment
  refine hasDerivAt_list_sum (partsOf k) _ _ θ fun l _ => ?_
  have hd := (hasDerivAt_tilt (sytDim l) θ).mul_const (Real.log (sytDim l) ^ m)
  convert hd using 1
  simp only [pow_succ]
  ring


end QOU.Transcendental.BraidsAndKnots.YoungDiagramPincerRemainderBounds
