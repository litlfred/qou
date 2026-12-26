import QOU.Transcendental.BraidsAndKnots.YoungDiagramPincerRemainderBounds.TiltNormOneEqCubeSum
import BraidKnotOctonion.SecondMomentKernelVanishes
import QOU.Transcendental.BraidKnotOctonion.YoungDiagramKernelPincerReal
import HeckeTemperleyLieb.MixedCumulantTiltBounds
import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Analysis.Complex.ExponentialBounds
import Mathlib.Tactic.IntervalCases

/-!
# `YoungDiagramPincerRemainderBounds`, step 19 of 22: `strict_pincer_legs_of_cert`

Split from `QOU.Transcendental.BraidsAndKnots.YoungDiagramPincerRemainderBounds` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 strict_pincer_legs_of_cert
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

/-- Soundness of `PincerCertProp`: if `PincerCertProp Q k` holds (`Q ≥ 1`, `k ≥ 1`), then
`covLnF k < 0` AND `|tiltedMean k 1 - covLnF k| < -(covLnF k)`. -/
theorem strict_pincer_legs_of_cert {Q k : ℕ} (hQ : 1 ≤ Q) (hk : 1 ≤ k)
    (hcert : PincerCertProp Q k) :
    covLnF k < 0 ∧ |tiltedMean k 1 - covLnF k| < -(covLnF k) := by
  obtain ⟨hkv_int, hup_int, hineq_int⟩ := hcert
  have hf := YoungDiagramKernelDimPos.sytDim_pos_of_mem_partsOf k
  have hZ1_pos : 0 < tiltNorm k 1 := tiltNorm_pos k 1 hk hf
  have hcs_pos : (0 : ℝ) < (cubeSum k : ℝ) := by rwa [← tiltNorm_one_eq_cubeSum]
  have hQ_pos : (0 : ℝ) < (Q : ℝ) := by exact_mod_cast (by omega : 0 < Q)
  have hfac_pos : (0 : ℝ) < (k.factorial : ℝ) := by exact_mod_cast Nat.factorial_pos k
  have hkv_r : (kernelValue k : ℝ) < 0 := by exact_mod_cast hkv_int
  have hup_r : (covLnUpperNum Q k : ℝ) < 0 := by exact_mod_cast hup_int
  have hineq_r :
      2 * (covLnUpperNum Q k : ℝ) * 6931471803 * (cubeSum k : ℝ) <
        (kernelValue k : ℝ) * (Q : ℝ) * (k.factorial : ℝ) * 10000000000 := by
    exact_mod_cast hineq_int
  have hln2_gt : (6931471803 : ℝ) / 10000000000 < Real.log 2 := by
    linarith [Real.log_two_gt_d9]
  have hcov_le := covLnF_le_covLnUpperNum Q k hQ
  have hden_pos : (0 : ℝ) < (Q : ℝ) * (k.factorial : ℝ) := mul_pos hQ_pos hfac_pos
  have hfrac_neg : (covLnUpperNum Q k : ℝ) / ((Q : ℝ) * (k.factorial : ℝ)) < 0 :=
    div_neg_of_neg_of_pos hup_r hden_pos
  have hcov_lt_rat :
      covLnF k <
        (covLnUpperNum Q k : ℝ) / ((Q : ℝ) * (k.factorial : ℝ))
          * ((6931471803 : ℝ) / 10000000000) := by
    have hmul := mul_lt_mul_of_neg_left hln2_gt hfrac_neg
    linarith
  have hcov_neg : covLnF k < 0 := by
    have hrat_neg :
        (covLnUpperNum Q k : ℝ) / ((Q : ℝ) * (k.factorial : ℝ))
          * ((6931471803 : ℝ) / 10000000000) < 0 :=
      mul_neg_of_neg_of_pos hfrac_neg (by norm_num)
    linarith
  have hg1_eq : tiltedMean k 1 = (kernelValue k : ℝ) / (cubeSum k : ℝ) := by
    unfold tiltedMean
    rw [tiltOmega_one_eq_kernelValue k hf, tiltNorm_one_eq_cubeSum]
  have hg1_neg : tiltedMean k 1 < 0 := by
    rw [hg1_eq]
    exact div_neg_of_neg_of_pos hkv_r hcs_pos
  have h2cov_lt_g1 : 2 * covLnF k < tiltedMean k 1 := by
    rw [hg1_eq]
    have hrat_lt :
        2 * ((covLnUpperNum Q k : ℝ) / ((Q : ℝ) * (k.factorial : ℝ))
          * ((6931471803 : ℝ) / 10000000000))
        < (kernelValue k : ℝ) / (cubeSum k : ℝ) := by
      have hbig_pos : (0 : ℝ) < (Q : ℝ) * (k.factorial : ℝ) * 10000000000 :=
        mul_pos hden_pos (by norm_num)
      rw [show 2 * ((covLnUpperNum Q k : ℝ) / ((Q : ℝ) * (k.factorial : ℝ))
            * ((6931471803 : ℝ) / 10000000000))
          = (2 * (covLnUpperNum Q k : ℝ) * 6931471803)
              / ((Q : ℝ) * (k.factorial : ℝ) * 10000000000) by
        field_simp [ne_of_gt hQ_pos, ne_of_gt hfac_pos]]
      rw [div_lt_div_iff₀ hbig_pos hcs_pos]
      linarith
    linarith
  exact ⟨hcov_neg, (abs_sub_lt_neg_iff (tiltedMean k 1) (covLnF k)).mpr ⟨h2cov_lt_g1, hg1_neg⟩⟩


end QOU.Transcendental.BraidsAndKnots.YoungDiagramPincerRemainderBounds
