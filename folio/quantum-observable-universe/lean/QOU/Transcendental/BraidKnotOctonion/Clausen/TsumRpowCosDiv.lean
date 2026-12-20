import QOU.Transcendental.BraidKnotOctonion.Clausen.HasSumPowDivNegLog
import Mathlib.Analysis.SpecialFunctions.Integrability.LogMeromorphic
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import Mathlib.Analysis.Normed.Group.FunctionSeries
import Mathlib.Analysis.PSeries
import Mathlib.Analysis.Calculus.SmoothSeries
import Mathlib.Analysis.SpecialFunctions.Integrals.LogTrigonometric
import Mathlib.Analysis.Complex.AbelLimit
import Mathlib.Analysis.SpecialFunctions.Complex.LogBounds
import Mathlib.Analysis.SumIntegralComparisons
import QOU.Transcendental.MathlibExt.ClausenFunctionMathlibFiller
import QOU.Core.PolylogArgumentAlgebra

/-!
# `Clausen`, step 8 of 50: `tsum_rpow_cos_div`

Split from `QOU.Transcendental.BraidKnotOctonion.Clausen` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 tsum_rpow_cos_div
-/

set_option autoImplicit false


namespace QOU.Knot

export QOU.Core.PolylogArgumentAlgebra (sum_Icc_succ_eq_sum_Ico sum_Ico_eq_add_sum_Icc_sub)
open Real intervalIntegral MeasureTheory Filter Topology

/-- **Assembly brick 2b (sorry-free)** — the real cos-series closed form. For
    `|r| < 1`, `∑ₙ rⁿ cos(nθ)/n = -log‖1 - r e^{iθ}‖`. Real part of brick 2a
    (`hasSum_pow_div_neg_log`) at `w = r e^{iθ}`, using Euler
    (`exp_ofReal_mul_I_re`) and `Complex.log_re`. (bean qou-smve) -/
theorem tsum_rpow_cos_div (θ : ℝ) {r : ℝ} (hr : |r| < 1) :
    ∑' n : ℕ, r ^ n * Real.cos ((n : ℝ) * θ) / n
      = -Real.log ‖1 - (r : ℂ) * Complex.exp ((θ : ℂ) * Complex.I)‖ := by
  have hnorm : ‖(r : ℂ) * Complex.exp ((θ : ℂ) * Complex.I)‖ < 1 := by
    rw [norm_mul, Complex.norm_exp_ofReal_mul_I, mul_one, Complex.norm_real, Real.norm_eq_abs]
    exact hr
  have hsummand : ∀ n : ℕ,
      (((r : ℂ) * Complex.exp ((θ : ℂ) * Complex.I)) ^ n / (n : ℂ)).re
        = r ^ n * Real.cos ((n : ℝ) * θ) / n := by
    intro n
    have heq : ((r : ℂ) * Complex.exp ((θ : ℂ) * Complex.I)) ^ n / (n : ℂ)
        = ((r ^ n / n : ℝ) : ℂ) * Complex.exp (((n : ℝ) * θ : ℝ) * Complex.I) := by
      rw [mul_pow, ← Complex.exp_nat_mul]
      push_cast
      ring
    rw [heq, Complex.re_ofReal_mul, Complex.exp_ofReal_mul_I_re]; ring
  have hs := Complex.hasSum_re (hasSum_pow_div_neg_log hnorm)
  simp only [hsummand] at hs
  rw [hs.tsum_eq, Complex.neg_re, Complex.log_re]


end QOU.Knot
