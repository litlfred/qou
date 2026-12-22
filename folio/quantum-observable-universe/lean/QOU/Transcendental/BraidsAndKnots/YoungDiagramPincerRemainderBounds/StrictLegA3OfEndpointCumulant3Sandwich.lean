import QOU.Transcendental.BraidsAndKnots.YoungDiagramPincerRemainderBounds.KernelPincerLegsOfCumulant3AbsBound
import BraidKnotOctonion.SecondMomentKernelVanishes
import QOU.Transcendental.BraidKnotOctonion.YoungDiagramKernelPincerReal
import HeckeTemperleyLieb.MixedCumulantTiltBounds
import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Analysis.Complex.ExponentialBounds
import Mathlib.Tactic.IntervalCases

/-!
# `YoungDiagramPincerRemainderBounds`, step 14 of 22: `strict_leg_A3_of_endpoint_cumulant3_sandwich`

Split from `QOU.Transcendental.BraidsAndKnots.YoungDiagramPincerRemainderBounds` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 strict_leg_A3_of_endpoint_cumulant3_sandwich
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

/-- **Strict Endpoint-Cumulant Sandwich (`4 ≤ k ≤ 35` Regime):**
Whenever `0 ≤ tiltedCumulant3 k θ ≤ tiltedCumulant3 k 0` on `θ ∈ [0, 1]` and
`tiltedCumulant3 k 0 < -2 * covLnF k`, the Taylor remainder is nonnegative and strictly dominated:
`0 ≤ tiltedMean k 1 - covLnF k` and `|tiltedMean k 1 - covLnF k| < -covLnF k`. -/
theorem strict_leg_A3_of_endpoint_cumulant3_sandwich (k : ℕ) (hk : 1 ≤ k)
    (hpos : ∀ θ ∈ Set.Icc (0 : ℝ) 1, 0 ≤ tiltedCumulant3 k θ)
    (hmax : ∀ θ ∈ Set.Icc (0 : ℝ) 1, tiltedCumulant3 k θ ≤ tiltedCumulant3 k 0)
    (hdom : tiltedCumulant3 k 0 < -2 * covLnF k) :
    0 ≤ tiltedMean k 1 - covLnF k ∧ |tiltedMean k 1 - covLnF k| < -covLnF k := by
  have hsand := tiltedMean_remainder_in_Icc k hk hpos hmax
  have hlo : 0 ≤ tiltedMean k 1 - covLnF k := by linarith [hsand.1]
  have hhi : tiltedMean k 1 - covLnF k < -covLnF k := by linarith [hsand.2, hdom]
  exact ⟨hlo, abs_lt.mpr ⟨by linarith [hlo, hhi], hhi⟩⟩

/-! ## §3. Unconditional Structural Binary-Log Certificate (`3 ≤ k ≤ 14`, `0 sorry`) -/



end QOU.Transcendental.BraidsAndKnots.YoungDiagramPincerRemainderBounds
