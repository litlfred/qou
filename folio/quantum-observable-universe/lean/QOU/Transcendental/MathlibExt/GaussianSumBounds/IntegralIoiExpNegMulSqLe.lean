import Mathlib.Analysis.SpecialFunctions.Gaussian.GaussianIntegral
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.Analysis.SumIntegralComparisons
import QOU.Transcendental.MathlibExt.GaussianSumBounds.AntitoneOnExpNegMulSq
import QOU.Transcendental.MathlibExt.GaussianSumBounds.IntegralExpNegMulSqLeHalf
import QOU.Transcendental.MathlibExt.GaussianSumBounds.SumExpNegMulSuccSqLe

/-!
# `integral_Ioi_exp_neg_mul_sq_le`

One link of `QOU.Transcendental.MathlibExt.GaussianSumBounds`:
GaussianSumBounds.
Each module of `QOU/Transcendental/` carries one archimedean
statement (`qou-lean-rules` §7e, owner 2026-12-04), so the file is a chain of modules;
statement and proof are unchanged from the single-file version.

Archimedean step: T2 integral_Ioi_exp_neg_mul_sq_le
-/

namespace MathlibExt
open Real MeasureTheory Set

/-- The tail of the Gaussian integral: `∫_T^∞ e^{−a x²} ≤ e^{−a T²}/(a T)`. -/
theorem integral_Ioi_exp_neg_mul_sq_le {a T : ℝ} (ha : 0 < a) (hT : 0 < T) :
    ∫ x in Ioi T, Real.exp (-a * x ^ 2) ≤ Real.exp (-a * T ^ 2) / (a * T) := by
  have hc : -(a * T) < 0 := by nlinarith
  have hint1 : IntegrableOn (fun x : ℝ => Real.exp (-a * x ^ 2)) (Ioi T) :=
    (integrable_exp_neg_mul_sq ha).integrableOn
  have hint2 : IntegrableOn (fun x : ℝ => Real.exp (-(a * T) * x)) (Ioi T) :=
    integrableOn_exp_mul_Ioi hc T
  have hle : ∫ x in Ioi T, Real.exp (-a * x ^ 2)
      ≤ ∫ x in Ioi T, Real.exp (-(a * T) * x) := by
    refine setIntegral_mono_on hint1 hint2 measurableSet_Ioi fun x hx => ?_
    have hx : T < x := hx
    apply Real.exp_le_exp.mpr
    have : T * x ≤ x ^ 2 := by nlinarith
    nlinarith
  rw [integral_exp_mul_Ioi hc T] at hle
  have heq : -Real.exp (-(a * T) * T) / -(a * T) = Real.exp (-a * T ^ 2) / (a * T) := by
    rw [neg_div_neg_eq]; congr 1; ring_nf
  linarith [heq]

end MathlibExt
