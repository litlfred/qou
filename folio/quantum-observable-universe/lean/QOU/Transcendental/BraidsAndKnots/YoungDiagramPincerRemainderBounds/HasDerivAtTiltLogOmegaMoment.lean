import QOU.Transcendental.BraidsAndKnots.YoungDiagramPincerRemainderBounds.HasDerivAtTiltLogMoment
import BraidKnotOctonion.SecondMomentKernelVanishes
import QOU.Transcendental.BraidKnotOctonion.YoungDiagramKernelPincerReal
import HeckeTemperleyLieb.MixedCumulantTiltBounds
import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Analysis.Complex.ExponentialBounds
import Mathlib.Tactic.IntervalCases

/-!
# `YoungDiagramPincerRemainderBounds`, step 4 of 22: `hasDerivAt_tiltLogOmegaMoment`

Split from `QOU.Transcendental.BraidsAndKnots.YoungDiagramPincerRemainderBounds` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 hasDerivAt_tiltLogOmegaMoment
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

/-- Term-by-term derivative `(d/dθ) W_m(θ) = W_{m+1}(θ)`. -/
theorem hasDerivAt_tiltLogOmegaMoment (k m : ℕ) (θ : ℝ) :
    HasDerivAt (fun t => tiltLogOmegaMoment k t m) (tiltLogOmegaMoment k θ (m + 1)) θ := by
  unfold tiltLogOmegaMoment
  refine hasDerivAt_list_sum (partsOf k) _ _ θ fun l _ => ?_
  have hd := ((hasDerivAt_tilt (sytDim l) θ).mul_const
    (Real.log (sytDim l) ^ m)).mul_const (omega3 k l : ℝ)
  convert hd using 1
  simp only [pow_succ]
  ring

/-- Arbitrary-tilt covariance `Cov_{2+θ}(ln f, ω₃) = g_k'(θ)`. -/
noncomputable def tiltedCov (k : ℕ) (θ : ℝ) : ℝ :=
  clearedCumulant2
    (tiltLogMoment k θ 0) (tiltLogMoment k θ 1)
    (tiltLogOmegaMoment k θ 0) (tiltLogOmegaMoment k θ 1) / tiltLogMoment k θ 0 ^ 2

/-- Arbitrary-tilt third mixed cumulant `κ₃^{(2+θ)}(ln f, ln f, ω₃) = g_k''(θ)`. -/
noncomputable def tiltedCumulant3 (k : ℕ) (θ : ℝ) : ℝ :=
  clearedCumulant3
    (tiltLogMoment k θ 0) (tiltLogMoment k θ 1) (tiltLogMoment k θ 2)
    (tiltLogOmegaMoment k θ 0) (tiltLogOmegaMoment k θ 1) (tiltLogOmegaMoment k θ 2)
      / tiltLogMoment k θ 0 ^ 3


end QOU.Transcendental.BraidsAndKnots.YoungDiagramPincerRemainderBounds
