import QOU.Transcendental.BraidsAndKnots.YoungDiagramPincerRemainderBounds.RemainderLeHalfMulOfSecondDerivLe
import BraidKnotOctonion.SecondMomentKernelVanishes
import QOU.Transcendental.BraidKnotOctonion.YoungDiagramKernelPincerReal
import HeckeTemperleyLieb.MixedCumulantTiltBounds
import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Analysis.Complex.ExponentialBounds
import Mathlib.Tactic.IntervalCases

/-!
# `YoungDiagramPincerRemainderBounds`, step 12 of 22: `tiltedMean_remainder_in_Icc`

Split from `QOU.Transcendental.BraidsAndKnots.YoungDiagramPincerRemainderBounds` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 tiltedMean_remainder_in_Icc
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

/-- **Two-Sided Third-Cumulant Remainder Sandwich for `tiltedMean k` (`k ≥ 1`).**
If `m ≤ tiltedCumulant3 k θ ≤ M` across `θ ∈ [0, 1]`, then
`(1 / 2) * m ≤ tiltedMean k 1 - covLnF k ≤ (1 / 2) * M`. -/
theorem tiltedMean_remainder_in_Icc (k : ℕ) (hk : 1 ≤ k) {m M : ℝ}
    (hlo : ∀ θ ∈ Set.Icc (0 : ℝ) 1, m ≤ tiltedCumulant3 k θ)
    (hhi : ∀ θ ∈ Set.Icc (0 : ℝ) 1, tiltedCumulant3 k θ ≤ M) :
    (1 / 2 : ℝ) * m ≤ tiltedMean k 1 - covLnF k ∧
      tiltedMean k 1 - covLnF k ≤ (1 / 2 : ℝ) * M := by
  have hc0 : tiltedCov k 0 = covLnF k := tiltedCov_zero_eq_covLnF k hk
  rw [← hc0]
  exact ⟨
    half_mul_le_remainder_of_second_deriv_ge
      (tiltedMean k) (tiltedCov k) (tiltedCumulant3 k) m
      (tiltedMean_theta_zero k) (hasDerivAt_tiltedMean k hk) (hasDerivAt_tiltedCov k hk) hlo,
    remainder_le_half_mul_of_second_deriv_le
      (tiltedMean k) (tiltedCov k) (tiltedCumulant3 k) M
      (tiltedMean_theta_zero k) (hasDerivAt_tiltedMean k hk) (hasDerivAt_tiltedCov k hk) hhi⟩


end QOU.Transcendental.BraidsAndKnots.YoungDiagramPincerRemainderBounds
