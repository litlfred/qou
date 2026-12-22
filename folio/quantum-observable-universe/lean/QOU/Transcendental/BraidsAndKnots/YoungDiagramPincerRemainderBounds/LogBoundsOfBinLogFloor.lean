import QOU.Transcendental.BraidsAndKnots.YoungDiagramPincerRemainderBounds.StrictLegA3OfEndpointCumulant3Sandwich
import BraidKnotOctonion.SecondMomentKernelVanishes
import QOU.Transcendental.BraidKnotOctonion.YoungDiagramKernelPincerReal
import HeckeTemperleyLieb.MixedCumulantTiltBounds
import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Analysis.Complex.ExponentialBounds
import Mathlib.Tactic.IntervalCases

/-!
# `YoungDiagramPincerRemainderBounds`, step 15 of 22: `log_bounds_of_binLogFloor`

Split from `QOU.Transcendental.BraidsAndKnots.YoungDiagramPincerRemainderBounds` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 log_bounds_of_binLogFloor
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

/-- Two-sided binary-power bounds on `Real.log f` for `2 ≤ f`, `1 ≤ Q`, and `f^Q < 2^(fuel + 1)`. -/
theorem log_bounds_of_binLogFloor {Q fuel f : ℕ} (hQ : 1 ≤ Q) (hf : 2 ≤ f)
    (hfuel : f ^ Q < 2 ^ (fuel + 1)) :
    (binLogFloor fuel (f ^ Q) : ℝ) / (Q : ℝ) * Real.log 2 ≤ Real.log f ∧
      Real.log f ≤ ((binLogFloor fuel (f ^ Q) + 1 : ℕ) : ℝ) / (Q : ℝ) * Real.log 2 := by
  have hQ_pos : (0 : ℝ) < (Q : ℝ) := by exact_mod_cast (by omega : 0 < Q)
  have hfQ_ge1 : 1 ≤ f ^ Q := Nat.one_le_pow Q f (by omega)
  have hpow_lo : 2 ^ binLogFloor fuel (f ^ Q) ≤ f ^ Q := pow_binLogFloor_le fuel (f ^ Q) hfQ_ge1
  have hpow_hi : f ^ Q < 2 ^ (binLogFloor fuel (f ^ Q) + 1) := lt_pow_binLogFloor_succ fuel (f ^ Q) hfuel
  have h2pow_pos : (0 : ℝ) < ((2 ^ binLogFloor fuel (f ^ Q) : ℕ) : ℝ) := by
    exact_mod_cast (Nat.pow_pos (by decide : 0 < 2) : 0 < 2 ^ binLogFloor fuel (f ^ Q))
  have hfQ_rpos : (0 : ℝ) < ((f ^ Q : ℕ) : ℝ) := by exact_mod_cast (by omega : 0 < f ^ Q)
  have hlog_lo :
      Real.log ((2 ^ binLogFloor fuel (f ^ Q) : ℕ) : ℝ) ≤ Real.log ((f ^ Q : ℕ) : ℝ) :=
    Real.log_le_log h2pow_pos (by exact_mod_cast hpow_lo)
  have hlog_hi :
      Real.log ((f ^ Q : ℕ) : ℝ) ≤ Real.log ((2 ^ (binLogFloor fuel (f ^ Q) + 1) : ℕ) : ℝ) :=
    Real.log_le_log hfQ_rpos (by exact_mod_cast (le_of_lt hpow_hi))
  simp only [Nat.cast_pow, Nat.cast_ofNat, Real.log_pow] at hlog_lo hlog_hi
  constructor
  · rw [div_mul_eq_mul_div, div_le_iff₀ hQ_pos]
    linarith
  · rw [div_mul_eq_mul_div, le_div_iff₀ hQ_pos]
    linarith


end QOU.Transcendental.BraidsAndKnots.YoungDiagramPincerRemainderBounds
