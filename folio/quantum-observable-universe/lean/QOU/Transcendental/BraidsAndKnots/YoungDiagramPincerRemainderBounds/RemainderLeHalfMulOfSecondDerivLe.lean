import QOU.Transcendental.BraidsAndKnots.YoungDiagramPincerRemainderBounds.HalfMulLeRemainderOfSecondDerivGe
import BraidKnotOctonion.SecondMomentKernelVanishes
import QOU.Transcendental.BraidKnotOctonion.YoungDiagramKernelPincerReal
import HeckeTemperleyLieb.MixedCumulantTiltBounds
import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Analysis.Complex.ExponentialBounds
import Mathlib.Tactic.IntervalCases

/-!
# `YoungDiagramPincerRemainderBounds`, step 11 of 22: `remainder_le_half_mul_of_second_deriv_le`

Split from `QOU.Transcendental.BraidsAndKnots.YoungDiagramPincerRemainderBounds` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 remainder_le_half_mul_of_second_deriv_le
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

/-- Symmetric upper Taylor remainder bound on `[0, 1]`:
if `g 0 = 0` and `g'' θ ≤ M` for all `θ ∈ [0, 1]`, then `g 1 - g' 0 ≤ (1 / 2) * M`. -/
theorem remainder_le_half_mul_of_second_deriv_le
    (g g' g'' : ℝ → ℝ) (M : ℝ)
    (hg0 : g 0 = 0)
    (hd1 : ∀ θ : ℝ, HasDerivAt g (g' θ) θ)
    (hd2 : ∀ θ : ℝ, HasDerivAt g' (g'' θ) θ)
    (hhi : ∀ θ ∈ Set.Icc (0 : ℝ) 1, g'' θ ≤ M) :
    g 1 - g' 0 ≤ (1 / 2 : ℝ) * M := by
  have hneg := half_mul_le_remainder_of_second_deriv_ge
    (fun θ => -g θ) (fun θ => -g' θ) (fun θ => -g'' θ) (-M)
    (by simp [hg0])
    (fun θ => (hd1 θ).neg)
    (fun θ => (hd2 θ).neg)
    (fun θ hθ => neg_le_neg (hhi θ hθ))
  linarith


end QOU.Transcendental.BraidsAndKnots.YoungDiagramPincerRemainderBounds
