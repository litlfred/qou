import QOU.Transcendental.Observations.QCltEsseenSharpFourier
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.MeasureTheory.Measure.CharacteristicFunction.Basic
import Mathlib.MeasureTheory.Integral.Prod

/-!
# `QCltEsseenSharpFourier`, step 3 of 5: `integral_ee_mul_exp`

Split from `QOU.Transcendental.Observations.QCltEsseenSharpFourier` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 integral_ee_mul_exp
-/

namespace QOU.Observations.QCltEsseenSharpFourier
open MeasureTheory ProbabilityTheory Real Complex Set

theorem integral_ee_mul_exp (y : ℝ) {s : ℝ} (hs : s ≠ 0) :
    ∫ z : ℝ, (ee y z : ℂ) * cexp (s * z * I) = -(cexp (s * y * I) - 1) / (s * I) := by
  have hc : (s : ℂ) * I ≠ 0 := mul_ne_zero (by exact_mod_cast hs) I_ne_zero
  have hint : ∫ z in (0 : ℝ)..y, cexp (s * z * I) = (cexp (s * y * I) - 1) / (s * I) := by
    have := integral_exp_mul_complex (a := 0) (b := y) hc
    simp only [ofReal_zero, mul_zero, Complex.exp_zero] at this
    have e : ∀ z : ℝ, cexp (s * z * I) = cexp (s * I * z) := fun z => by ring_nf
    simp_rw [e]; exact this
  rw [neg_div, ← hint]
  rcases le_or_gt 0 y with hy | hy
  · rw [ee_of_nonneg hy, intervalIntegral.integral_of_le hy, integral_Ioc_eq_integral_Ioo,
      ← integral_Ico_eq_integral_Ioo,
      ← integral_neg, ← integral_indicator measurableSet_Ico]
    congr 1; funext z
    simp only [Pi.neg_apply, indicator]
    split_ifs <;> simp
  · rw [ee_of_neg hy, intervalIntegral.integral_symm, intervalIntegral.integral_of_le hy.le,
      integral_Ioc_eq_integral_Ioo, ← integral_Ico_eq_integral_Ioo, neg_neg,
      ← integral_indicator measurableSet_Ico]
    congr 1; funext z
    simp only [indicator]
    split_ifs <;> simp
end QOU.Observations.QCltEsseenSharpFourier
