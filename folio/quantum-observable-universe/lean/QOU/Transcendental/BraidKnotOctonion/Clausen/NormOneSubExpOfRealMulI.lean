import QOU.Transcendental.BraidKnotOctonion.Clausen.TsumRpowCosDiv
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
# `Clausen`, step 9 of 50: `norm_one_sub_exp_ofReal_mul_I`

Split from `QOU.Transcendental.BraidKnotOctonion.Clausen` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 norm_one_sub_exp_ofReal_mul_I
-/

set_option autoImplicit false


namespace QOU.Knot

export QOU.Core.PolylogArgumentAlgebra (sum_Icc_succ_eq_sum_Ico sum_Ico_eq_add_sum_Icc_sub)
open Real intervalIntegral MeasureTheory Filter Topology

/-- **Assembly brick 3 (sorry-free)** — the boundary norm identity. For every θ,
    `‖1 - e^{iθ}‖ = 2 |sin(θ/2)|`. Hence the `r→1⁻` limit of brick 2b's closed
    form `-log‖1 - r e^{iθ}‖` is `-log(2 sin(θ/2))` on `(0,2π)` (where
    `sin(θ/2) > 0`) — the boundary log value the atom needs. (bean qou-cdxw) -/
theorem norm_one_sub_exp_ofReal_mul_I (θ : ℝ) :
    ‖1 - Complex.exp ((θ : ℂ) * Complex.I)‖ = 2 * |Real.sin (θ / 2)| := by
  have hc : Real.cos θ = 2 * Real.cos (θ / 2) ^ 2 - 1 := by
    have h := Real.cos_two_mul (θ / 2)
    rw [show 2 * (θ / 2) = θ by ring] at h; linarith
  have hnn : (0 : ℝ) ≤ 2 * |Real.sin (θ / 2)| := by positivity
  have hnormsq : ‖1 - Complex.exp ((θ : ℂ) * Complex.I)‖ ^ 2
      = (2 * |Real.sin (θ / 2)|) ^ 2 := by
    rw [Complex.sq_norm, Complex.normSq_apply, Complex.sub_re, Complex.sub_im,
      Complex.one_re, Complex.one_im, Complex.exp_ofReal_mul_I_re, Complex.exp_ofReal_mul_I_im,
      mul_pow, sq_abs]
    nlinarith [Real.sin_sq_add_cos_sq θ, Real.sin_sq_add_cos_sq (θ / 2), hc]
  rw [← Real.sqrt_sq (norm_nonneg _), hnormsq, Real.sqrt_sq hnn]


end QOU.Knot
