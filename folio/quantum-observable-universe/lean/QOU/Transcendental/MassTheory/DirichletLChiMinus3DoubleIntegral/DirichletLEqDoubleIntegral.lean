import QOU.Transcendental.MassTheory.DirichletLChiMinus3DoubleIntegral.InnerIntegralEq
import QOU.Transcendental.MassTheory.DirichletLChiMinus3DoubleIntegral
import Mathlib.MeasureTheory.Integral.IntervalIntegral.Basic
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.MeasureTheory.Integral.Bochner.Basic
import QOU.Transcendental.MassTheory.FigureEightVolumeCDT.FigureEightVolumeIrrationalOfLOneIndepOverQSqrt3

/-!
# `DirichletLChiMinus3DoubleIntegral`, step 5 of 6: `dirichletL_eq_double_integral`

Split from `QOU.Transcendental.MassTheory.DirichletLChiMinus3DoubleIntegral` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 dirichletL_eq_double_integral
-/


namespace QOU.Transcendental.Volumes

open Real MeasureTheory intervalIntegral Set


/-- **`L(2, χ₋₃) = ∫₀¹∫₀¹ dx dy / (1 + xy + x²y²)`.** -/
theorem dirichletL_eq_double_integral :
    dirichletLChiMinus3Two =
      ∫ x in (0 : ℝ)..1, ∫ y in (0 : ℝ)..1, 1 / (1 + x * y + (x * y) ^ 2) := by
  rw [intervalIntegral.integral_of_le zero_le_one, integral_Ioc_eq_integral_Ioo]
  have hcongr : ∫ x in Ioo (0 : ℝ) 1, ∫ y in (0 : ℝ)..1, 1 / (1 + x * y + (x * y) ^ 2) =
      ∫ x in Ioo (0 : ℝ) 1, ∑' k, hTerm k x := by
    apply setIntegral_congr_fun measurableSet_Ioo
    intro x hx
    exact inner_integral_eq x hx.1.le hx.2
  have hIoo : ∀ {f : ℝ → ℝ}, ∫ x in Ioo (0 : ℝ) 1, f x = ∫ x in (0 : ℝ)..1, f x := by
    intro f
    rw [intervalIntegral.integral_of_le zero_le_one, integral_Ioc_eq_integral_Ioo]
  have hcont : ∀ k, Continuous (hTerm k) := by
    intro k
    unfold hTerm
    fun_prop
  rw [hcongr, ← integral_tsum_of_summable_integral_norm]
  · unfold dirichletLChiMinus3Two
    congr 1; funext k
    rw [hIoo, integral_hTerm]
  · intro k
    exact (hcont k).integrableOn_Icc.mono_set Ioo_subset_Icc_self
  · have heq : ∀ k, ∫ x in Ioo (0 : ℝ) 1, ‖hTerm k x‖ =
        1 / ((3 * (k : ℝ) + 1) ^ 2) - 1 / ((3 * (k : ℝ) + 2) ^ 2) := by
      intro k
      rw [← integral_hTerm, ← hIoo]
      apply setIntegral_congr_fun measurableSet_Ioo
      intro x hx
      exact Real.norm_of_nonneg (hTerm_nonneg k hx.1.le hx.2.le)
    simp_rw [heq]
    exact summable_L_terms


end QOU.Transcendental.Volumes
