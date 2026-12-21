import QOU.Transcendental.Nuclear.FiveTwoSumRuleIntegrandReal.SumReLogOneSubEqLogRecipCubic
import Mathlib.Analysis.SpecialFunctions.Complex.Log
import Mathlib.MeasureTheory.Integral.IntervalIntegral.Basic
import QOU.Transcendental.QCalculus.ComplexDilogarithm
import QOU.Transcendental.QCalculus.ComplexDilogarithm.CLiTwoExtOneIm
import QOU.Nuclear.FiveTwoSumRuleIntegrand

/-!
# `FiveTwoSumRuleIntegrandReal`, step 4 of 4: `sum_re_cLiTwoExt_eq_integral`

Split from `QOU.Transcendental.Nuclear.FiveTwoSumRuleIntegrandReal` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 sum_re_cLiTwoExt_eq_integral
-/


namespace FiveTwo

open Complex


/-! ### The three-root sum collapses to ONE real integral

The assembly step. With the pointwise identity above, plus linearity of the
integral and the fact that `Re` commutes with it, the three separate
dilogarithm-integrals over the roots become a single integral of a real
polynomial's logarithm:

    Σⱼ Re Li₂(yⱼ) = −∫₀¹ log(1 − 2z + 3z² − z³)/z dz

with `Li₂` the integral-defined `QOU.MathlibExt.cLiTwoExt`, which is the object
that makes sense at `‖y₁‖ = 1.52` where the series does not.

One integrability hypothesis per root, and only for the complex-valued
integrand — the real-part versions are derived (`Integrable.re`). For the 5₂
roots the three hypotheses are discharged by
`QOU.MathlibExt.intervalIntegrable_log_one_sub_div`, which needs
`Re(1 − yz) > 0` on `[0,1]` — true for all three.

**This does not prove the sum rule.** It makes Route 5's identity a theorem
about `cLiTwoExt`; what remains is (i) identifying `cLiTwoExt` with the `Li₂` of
the sum rule off the disc — i.e. proving it is the analytic continuation, still
open — and (ii) evaluating the resulting real integral in closed form, which is
untouched. Bean `qou-0yqu`. -/

open MeasureTheory in
/-- **`Σⱼ Re cLiTwoExt(yⱼ) = −∫₀¹ log P(z)/z dz`.** -/
theorem sum_re_cLiTwoExt_eq_integral {y₁ y₂ y₃ : ℂ}
    (e1 : y₁ + y₂ + y₃ = 2) (e2 : y₁ * y₂ + y₁ * y₃ + y₂ * y₃ = 3)
    (e3 : y₁ * y₂ * y₃ = 1)
    (h₁ : IntervalIntegrable (fun z : ℝ => Complex.log (1 - y₁ * (z : ℂ)) / (z : ℂ))
      volume 0 1)
    (h₂ : IntervalIntegrable (fun z : ℝ => Complex.log (1 - y₂ * (z : ℂ)) / (z : ℂ))
      volume 0 1)
    (h₃ : IntervalIntegrable (fun z : ℝ => Complex.log (1 - y₃ * (z : ℂ)) / (z : ℂ))
      volume 0 1) :
    (QOU.MathlibExt.cLiTwoExt y₁).re + (QOU.MathlibExt.cLiTwoExt y₂).re
        + (QOU.MathlibExt.cLiTwoExt y₃).re
      = -∫ z in (0 : ℝ)..1, Real.log (1 - 2 * z + 3 * z ^ 2 - z ^ 3) / z := by
  have hdiv : ∀ (w : ℂ) (r : ℝ), (w / (r : ℂ)).re = w.re / r := by
    intro w r
    rw [div_eq_mul_inv, ← Complex.ofReal_inv, Complex.mul_re, Complex.ofReal_re,
      Complex.ofReal_im, mul_zero, sub_zero, div_eq_mul_inv]
  have hre : ∀ y : ℂ,
      IntervalIntegrable (fun z : ℝ => Complex.log (1 - y * (z : ℂ)) / (z : ℂ)) volume 0 1 →
      IntervalIntegrable (fun z : ℝ => (Complex.log (1 - y * (z : ℂ))).re / z) volume 0 1 := by
    intro y h
    have hb : IntervalIntegrable
        (fun z : ℝ => (Complex.log (1 - y * (z : ℂ)) / (z : ℂ)).re) volume 0 1 :=
      ⟨h.1.re, h.2.re⟩
    have heq : (fun z : ℝ => (Complex.log (1 - y * (z : ℂ)) / (z : ℂ)).re)
        = fun z : ℝ => (Complex.log (1 - y * (z : ℂ))).re / z := by
      funext z
      exact hdiv (Complex.log (1 - y * (z : ℂ))) z
    rwa [heq] at hb
  have r₁ := hre y₁ h₁
  have r₂ := hre y₂ h₂
  have r₃ := hre y₃ h₃
  have key : ∀ (y : ℂ),
      IntervalIntegrable (fun z : ℝ => Complex.log (1 - y * (z : ℂ)) / (z : ℂ)) volume 0 1 →
      (QOU.MathlibExt.cLiTwoExt y).re
        = -∫ z in (0 : ℝ)..1, (Complex.log (1 - y * (z : ℂ))).re / z := by
    intro y h
    rw [QOU.MathlibExt.cLiTwoExt, Complex.neg_re]
    congr 1
    have hcomm := Complex.reCLM.intervalIntegral_comp_comm
      (μ := volume) (a := (0 : ℝ)) (b := 1) h
    rw [show ((∫ z in (0 : ℝ)..1, Complex.log (1 - y * (z : ℂ)) / (z : ℂ)).re)
        = Complex.reCLM (∫ z in (0 : ℝ)..1, Complex.log (1 - y * (z : ℂ)) / (z : ℂ))
      from rfl, ← hcomm]
    refine intervalIntegral.integral_congr fun z _ => ?_
    exact hdiv (Complex.log (1 - y * (z : ℂ))) z
  rw [key y₁ h₁, key y₂ h₂, key y₃ h₃, ← neg_add, ← neg_add,
    ← intervalIntegral.integral_add r₁ r₂,
    ← intervalIntegral.integral_add (r₁.add r₂) r₃]
  congr 1
  refine intervalIntegral.integral_congr fun z hz => ?_
  rw [Set.uIcc_of_le (by norm_num : (0 : ℝ) ≤ 1)] at hz
  rw [← add_div, ← add_div,
    sum_re_log_one_sub_eq_log_recipCubic e1 e2 e3 hz.1 hz.2]


end FiveTwo
