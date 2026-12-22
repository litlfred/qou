import QOU.Transcendental.BraidsAndKnots.YoungDiagramPincerRemainderBounds.TiltedMeanRemainderInIcc
import BraidKnotOctonion.SecondMomentKernelVanishes
import QOU.Transcendental.BraidKnotOctonion.YoungDiagramKernelPincerReal
import HeckeTemperleyLieb.MixedCumulantTiltBounds
import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Analysis.Complex.ExponentialBounds
import Mathlib.Tactic.IntervalCases

/-!
# `YoungDiagramPincerRemainderBounds`, step 13 of 22: `kernelPincerLegs_of_cumulant3_abs_bound`

Split from `QOU.Transcendental.BraidsAndKnots.YoungDiagramPincerRemainderBounds` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 kernelPincerLegs_of_cumulant3_abs_bound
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

/-- **Mixed-Cumulant Reduction of `KernelPincerLegs k` (`qou-4wl1` Core Analytic Reduction).**
If `covLnF k ≤ 0` and `|tiltedCumulant3 k θ| ≤ -2 * covLnF k` for all `θ ∈ [0, 1]`, then
`KernelPincerLegs k` holds (and hence `kernelValue k ≤ 0`). -/
theorem kernelPincerLegs_of_cumulant3_abs_bound (k : ℕ) (hk : 1 ≤ k)
    (hA2 : covLnF k ≤ 0)
    (hcum : ∀ θ ∈ Set.Icc (0 : ℝ) 1, |tiltedCumulant3 k θ| ≤ -2 * covLnF k) :
    KernelPincerLegs k := by
  have hsand := tiltedMean_remainder_in_Icc k hk
    (m := 2 * covLnF k) (M := -2 * covLnF k)
    (fun θ hθ => by have h := (abs_le.mp (hcum θ hθ)).1; linarith)
    (fun θ hθ => (abs_le.mp (hcum θ hθ)).2)
  refine {
    mean_zero := tiltedMean_theta_zero k
    leg_A2 := hA2
    leg_A3 := abs_le.mpr ⟨by linarith [hsand.1], by linarith [hsand.2]⟩
  }


end QOU.Transcendental.BraidsAndKnots.YoungDiagramPincerRemainderBounds
