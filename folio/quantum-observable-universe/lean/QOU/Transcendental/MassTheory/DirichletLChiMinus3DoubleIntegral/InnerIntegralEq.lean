import QOU.Transcendental.MassTheory.DirichletLChiMinus3DoubleIntegral.RestrictIntegralEqInterval
import QOU.Transcendental.MassTheory.DirichletLChiMinus3DoubleIntegral
import Mathlib.MeasureTheory.Integral.IntervalIntegral.Basic
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.MeasureTheory.Integral.Bochner.Basic
import QOU.Transcendental.MassTheory.FigureEightVolumeCDT.FigureEightVolumeIrrationalOfLOneIndepOverQSqrt3

/-!
# `DirichletLChiMinus3DoubleIntegral`, step 4 of 6: `inner_integral_eq`

Split from `QOU.Transcendental.MassTheory.DirichletLChiMinus3DoubleIntegral` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 inner_integral_eq
-/


namespace QOU.Transcendental.Volumes

open Real MeasureTheory intervalIntegral Set


/-- For `0 ≤ x < 1`: `∫₀¹ dy/(1+xy+x²y²) = ∑ hTerm k x`. -/
lemma inner_integral_eq (x : ℝ) (h0 : 0 ≤ x) (h1 : x < 1) :
    ∫ y in (0 : ℝ)..1, 1 / (1 + x * y + (x * y) ^ 2) = ∑' k, hTerm k x := by
  rw [intervalIntegral.integral_of_le zero_le_one]
  have hcongr : ∫ y in Ioc (0 : ℝ) 1, 1 / (1 + x * y + (x * y) ^ 2) =
      ∫ y in Ioc (0 : ℝ) 1, ∑' k, lTerm k (x * y) := by
    apply setIntegral_congr_fun measurableSet_Ioc
    intro y hy
    have ht0 : 0 ≤ x * y := mul_nonneg h0 hy.1.le
    have ht1 : x * y < 1 := by nlinarith [hy.1, hy.2]
    exact ((hasSum_lTerm ht0 ht1).tsum_eq).symm
  rw [hcongr, ← integral_tsum_of_summable_integral_norm]
  · congr 1; funext k
    rw [restrict_integral_eq_interval, integral_lTerm_y]
  · intro k
    exact ((continuous_const.sub (continuous_const.mul continuous_id)).mul
      ((continuous_const.mul continuous_id).pow _)).integrableOn_Icc.mono_set Ioc_subset_Icc_self
  · have heq : ∀ k, ∫ y in Ioc (0 : ℝ) 1, ‖lTerm k (x * y)‖ = hTerm k x := by
      intro k
      rw [← integral_lTerm_y, ← restrict_integral_eq_interval]
      apply setIntegral_congr_fun measurableSet_Ioc
      intro y hy
      exact Real.norm_of_nonneg (lTerm_nonneg k (mul_nonneg h0 hy.1.le) (by nlinarith [hy.1, hy.2]))
    simp_rw [heq]
    exact Summable.of_nonneg_of_le (fun k => hTerm_nonneg k h0 h1.le)
      (fun k => hTerm_le k h0 h1.le)
      (summable_geometric_of_lt_one (pow_nonneg h0 3) (pow_lt_one₀ h0 h1 (by norm_num)))


end QOU.Transcendental.Volumes
