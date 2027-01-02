import QOU.Transcendental.BraidsAndKnots.YoungDiagramPincerRemainderBounds.LogBoundsOfBinLogFloor
import BraidKnotOctonion.SecondMomentKernelVanishes
import QOU.Transcendental.BraidKnotOctonion.YoungDiagramKernelPincerReal
import HeckeTemperleyLieb.MixedCumulantTiltBounds
import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Analysis.Complex.ExponentialBounds
import Mathlib.Tactic.IntervalCases

/-!
# `YoungDiagramPincerRemainderBounds`, step 16 of 22: `term_log_omega3_le_upperCoeff`

Split from `QOU.Transcendental.BraidsAndKnots.YoungDiagramPincerRemainderBounds` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 term_log_omega3_le_upperCoeff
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

/-- Per-partition upper bound on `tilt 0 f * ln f * ω₃` via `log2UpperCoeff`. -/
theorem term_log_omega3_le_upperCoeff {Q fuel f : ℕ} (hQ : 1 ≤ Q) (hf : 1 ≤ f)
    (hfuel : f ^ Q < 2 ^ (fuel + 1)) (w3 : ℤ) :
    tilt 0 f * Real.log f * (w3 : ℝ)
      ≤ (f : ℝ) ^ 2 * (w3 : ℝ) * ((log2UpperCoeff Q fuel f w3 : ℝ) / (Q : ℝ) * Real.log 2) := by
  rw [tilt_zero]
  by_cases hf1 : f ≤ 1
  · have hfeq : f = 1 := by omega
    subst hfeq
    simp [log2UpperCoeff]
  · have hf2 : 2 ≤ f := by omega
    obtain ⟨hlo, hhi⟩ := log_bounds_of_binLogFloor hQ hf2 hfuel
    have hbr := branchSigned_term_le
      (w := (f : ℝ) ^ 2) (L := Real.log f)
      (ℓ := (binLogFloor fuel (f ^ Q) : ℝ) / (Q : ℝ) * Real.log 2)
      (u := ((binLogFloor fuel (f ^ Q) + 1 : ℕ) : ℝ) / (Q : ℝ) * Real.log 2)
      (Ω := (w3 : ℝ)) (sq_nonneg _) hlo hhi
    have hcond :
        (if (0 : ℝ) ≤ (w3 : ℝ)
          then ((binLogFloor fuel (f ^ Q) + 1 : ℕ) : ℝ) / (Q : ℝ) * Real.log 2
          else (binLogFloor fuel (f ^ Q) : ℝ) / (Q : ℝ) * Real.log 2)
        = (log2UpperCoeff Q fuel f w3 : ℝ) / (Q : ℝ) * Real.log 2 := by
      unfold log2UpperCoeff
      rw [if_neg hf1]
      have hiff : ((0 : ℝ) ≤ (w3 : ℝ)) ↔ (0 ≤ w3) := Int.cast_nonneg_iff
      by_cases hw : 0 ≤ w3
      · rw [if_pos (hiff.mpr hw), if_pos hw]
      · rw [if_neg (mt hiff.mp hw), if_neg hw]
    rw [hcond] at hbr
    linarith


end QOU.Transcendental.BraidsAndKnots.YoungDiagramPincerRemainderBounds
