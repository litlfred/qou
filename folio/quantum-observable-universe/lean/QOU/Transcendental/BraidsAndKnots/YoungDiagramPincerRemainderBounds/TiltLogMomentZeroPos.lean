import QOU.Transcendental.BraidsAndKnots.YoungDiagramPincerRemainderBounds.HasDerivAtTiltLogOmegaMoment
import BraidKnotOctonion.SecondMomentKernelVanishes
import QOU.Transcendental.BraidKnotOctonion.YoungDiagramKernelPincerReal
import HeckeTemperleyLieb.MixedCumulantTiltBounds
import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Analysis.Complex.ExponentialBounds
import Mathlib.Tactic.IntervalCases

/-!
# `YoungDiagramPincerRemainderBounds`, step 5 of 22: `tiltLogMoment_zero_pos`

Split from `QOU.Transcendental.BraidsAndKnots.YoungDiagramPincerRemainderBounds` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 tiltLogMoment_zero_pos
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

/-- `tiltLogMoment k θ 0` is strictly positive for `k ≥ 1`. -/
theorem tiltLogMoment_zero_pos (k : ℕ) (hk : 1 ≤ k) (θ : ℝ) :
    0 < tiltLogMoment k θ 0 := by
  rw [tiltLogMoment_zero_m]
  exact tiltNorm_pos k θ hk (YoungDiagramKernelDimPos.sytDim_pos_of_mem_partsOf k)


end QOU.Transcendental.BraidsAndKnots.YoungDiagramPincerRemainderBounds
