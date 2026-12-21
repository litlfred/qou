import QOU.Transcendental.BraidsAndKnots.YoungDiagramPincerRemainderBounds.TermLogOmega3LeUpperCoeff
import BraidKnotOctonion.SecondMomentKernelVanishes
import QOU.Transcendental.BraidKnotOctonion.YoungDiagramKernelPincerReal
import HeckeTemperleyLieb.MixedCumulantTiltBounds
import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Analysis.Complex.ExponentialBounds
import Mathlib.Tactic.IntervalCases

/-!
# `YoungDiagramPincerRemainderBounds`, step 17 of 22: `covLnF_le_covLnUpperNum`

Split from `QOU.Transcendental.BraidsAndKnots.YoungDiagramPincerRemainderBounds` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 covLnF_le_covLnUpperNum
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

/-- Sum-level upper bound: `covLnF k ≤ covLnUpperNum Q k / (Q · k!) * ln 2`. -/
theorem covLnF_le_covLnUpperNum (Q k : ℕ) (hQ : 1 ≤ Q) :
    covLnF k ≤ (covLnUpperNum Q k : ℝ) / ((Q : ℝ) * (k.factorial : ℝ)) * Real.log 2 := by
  have hQ_pos : (0 : ℝ) < (Q : ℝ) := by exact_mod_cast (by omega : 0 < Q)
  have hfac_pos : (0 : ℝ) < (k.factorial : ℝ) := by exact_mod_cast Nat.factorial_pos k
  have hf_pos := YoungDiagramKernelDimPos.sytDim_pos_of_mem_partsOf k
  let fuel := Q * (k * k + 1)
  have hsum_le :
      ((partsOf k).map (fun l =>
        tilt 0 (sytDim l) * Real.log (sytDim l) * (omega3 k l : ℝ))).sum
      ≤ (covLnUpperNum Q k : ℝ) / (Q : ℝ) * Real.log 2 := by
    have hlist :
        ∀ (L : List (List ℕ)),
          (∀ l ∈ L, 1 ≤ sytDim l ∧ sytDim l ^ Q < 2 ^ (fuel + 1)) →
          (L.map (fun l =>
            tilt 0 (sytDim l) * Real.log (sytDim l) * (omega3 k l : ℝ))).sum
          ≤ ((L.map (fun l =>
              (sytDim l : ℤ) ^ 2 * omega3 k l
                * (log2UpperCoeff Q fuel (sytDim l) (omega3 k l) : ℤ))).sum : ℝ)
              / (Q : ℝ) * Real.log 2 := by
      intro L
      induction L with
      | nil =>
          intro _
          simp
      | cons a t ih =>
          intro hL
          simp only [List.map_cons, List.sum_cons, Int.cast_add, Int.cast_mul, Int.cast_pow,
            Int.cast_natCast]
          obtain ⟨ha1, hafuel⟩ := hL a List.mem_cons_self
          have ha := term_log_omega3_le_upperCoeff hQ ha1 hafuel (omega3 k a)
          have ht := ih fun l hl => hL l (List.mem_cons_of_mem a hl)
          have hsplit :
              ((sytDim a : ℝ) ^ 2 * (omega3 k a : ℝ)
                  * (log2UpperCoeff Q fuel (sytDim a) (omega3 k a) : ℝ)
                + ((List.map (fun l =>
                    (sytDim l : ℤ) ^ 2 * omega3 k l
                      * (log2UpperCoeff Q fuel (sytDim l) (omega3 k l) : ℤ)) t).sum : ℝ))
                / (Q : ℝ) * Real.log 2
              = (sytDim a : ℝ) ^ 2 * (omega3 k a : ℝ)
                  * ((log2UpperCoeff Q fuel (sytDim a) (omega3 k a) : ℝ) / (Q : ℝ) * Real.log 2)
                + ((List.map (fun l =>
                    (sytDim l : ℤ) ^ 2 * omega3 k l
                      * (log2UpperCoeff Q fuel (sytDim l) (omega3 k l) : ℤ)) t).sum : ℝ)
                  / (Q : ℝ) * Real.log 2 := by
            field_simp [ne_of_gt hQ_pos]
          rw [hsplit]
          linarith
    exact hlist (partsOf k) fun l hl => ⟨hf_pos l hl, sytDim_pow_lt_two_pow Q k l hl⟩
  unfold covLnF lnDimOmegaMoment
  rw [tiltedMean_theta_zero k, mul_zero, sub_zero,
    tiltNorm_theta_zero_eq_factorial k]
  have hdiv := div_le_div_of_nonneg_right hsum_le (le_of_lt hfac_pos)
  convert hdiv using 1
  field_simp [ne_of_gt hQ_pos, ne_of_gt hfac_pos]


end QOU.Transcendental.BraidsAndKnots.YoungDiagramPincerRemainderBounds
