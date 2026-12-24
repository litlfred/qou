/-
# The 5₂ sum-rule integrand: the logarithm and the integral

Analytic half of `QOU.Nuclear.FiveTwoSumRuleIntegrand`, split off on the
transcendental boundary (epic `qou-dk7p`, strangler onto `[Coev E]`). The
algebraic and positivity skeleton (Vieta, `recipCubic_eq`, `recipCubic_pos`,
`1/2 ≤ P ≤ 1`, the disc `−23` resolvent) stays in that module; this file holds
what needs `Real.log`, `Complex.log`, interval integrals and `cLiTwoExt`:

* `abs_log_recipCubic_le` — `|log P(z)| ≤ 4z` on `[0,1]`;
* `intervalIntegrable_log_recipCubic_div` — Route 5's integral converges;
* `sum_re_log_one_sub_eq_log_recipCubic` — `Σⱼ Re Log(1 − yⱼz) = log P(z)`;
* `sum_re_cLiTwoExt_eq_integral` — `Σⱼ Re cLiTwoExt(yⱼ) = −∫₀¹ log P(z)/z dz`.

Declaration names and namespace are unchanged by the split.

-- Ref: [leitner2026] bean qou-0yqu Route 5; docs/coordination/1ppq-qbeta.md
-/
import Mathlib.Analysis.SpecialFunctions.Complex.Log
import Mathlib.MeasureTheory.Integral.IntervalIntegral.Basic
import QOU.Transcendental.QCalculus.ComplexDilogarithm
import QOU.Transcendental.QCalculus.ComplexDilogarithm.CLiTwoExtOneIm
import QOU.Nuclear.FiveTwoSumRuleIntegrand

namespace FiveTwo

/-! Archimedean step: T3 `abs_log_recipCubic_le`. The remaining 3 statement(s) of this file are one per module in the `FiveTwoSumRuleIntegrandReal/` chain; import `QOU.Transcendental.Nuclear.FiveTwoSumRuleIntegrandReal.SumReCLiTwoExtEqIntegral` for all of them. -/

open Complex

/-- **The integrand's numerator vanishes linearly at `0`**: `|log P(z)| ≤ 4z`
on `[0,1]`.

This is what removes the apparent singularity of `log P(z)/z` at the left
endpoint of Route 5's integral. -/
theorem abs_log_recipCubic_le {z : ℝ} (h0 : 0 ≤ z) (h1 : z ≤ 1) :
    |Real.log (1 - 2 * z + 3 * z ^ 2 - z ^ 3)| ≤ 4 * z := by
  have hpos : 0 < 1 - 2 * z + 3 * z ^ 2 - z ^ 3 := recipCubic_pos h0 h1
  have hle : 1 - 2 * z + 3 * z ^ 2 - z ^ 3 ≤ 1 := recipCubic_le_one h0 h1
  have hhalf : 1 / 2 ≤ 1 - 2 * z + 3 * z ^ 2 - z ^ 3 := recipCubic_ge_half h0 h1
  rw [abs_le]
  constructor
  · -- lower: `log P ≥ 1 − 1/P ≥ −4z`
    refine le_trans ?_ (Real.one_sub_inv_le_log_of_pos hpos)
    have hid : (1 : ℝ) - (1 - 2 * z + 3 * z ^ 2 - z ^ 3)⁻¹
        = ((1 - 2 * z + 3 * z ^ 2 - z ^ 3) - 1) / (1 - 2 * z + 3 * z ^ 2 - z ^ 3) := by
      rw [sub_div, div_self hpos.ne', one_div]
    rw [hid, le_div_iff₀ hpos]
    nlinarith [mul_nonneg h0 (sub_nonneg.2 h1), sq_nonneg z, sq_nonneg (z - 1 / 2),
      mul_nonneg (mul_nonneg h0 h0) (sub_nonneg.2 h1)]
  · -- upper: `log P ≤ P − 1 ≤ 0 ≤ 4z`
    refine le_trans (Real.log_le_sub_one_of_pos hpos) ?_
    nlinarith [mul_nonneg (mul_nonneg h0 (sub_nonneg.2 h1)) (by linarith : (0 : ℝ) ≤ 2 - z)]


end FiveTwo
