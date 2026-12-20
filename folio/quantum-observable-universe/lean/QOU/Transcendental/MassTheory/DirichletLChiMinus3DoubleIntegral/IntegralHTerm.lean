import QOU.Transcendental.MassTheory.DirichletLChiMinus3DoubleIntegral
import Mathlib.MeasureTheory.Integral.IntervalIntegral.Basic
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.MeasureTheory.Integral.Bochner.Basic
import QOU.Transcendental.MassTheory.FigureEightVolumeCDT.FigureEightVolumeIrrationalOfLOneIndepOverQSqrt3

/-!
# `DirichletLChiMinus3DoubleIntegral`, step 2 of 6: `integral_hTerm`

Split from `QOU.Transcendental.MassTheory.DirichletLChiMinus3DoubleIntegral` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 integral_hTerm
-/


namespace QOU.Transcendental.Volumes

open Real MeasureTheory intervalIntegral Set


lemma integral_hTerm (k : ℕ) :
    ∫ x in (0 : ℝ)..1, hTerm k x = 1 / ((3 * (k : ℝ) + 1) ^ 2) - 1 / ((3 * (k : ℝ) + 2) ^ 2) := by
  simp only [hTerm, div_eq_mul_inv]
  rw [intervalIntegral.integral_sub, intervalIntegral.integral_mul_const,
    intervalIntegral.integral_mul_const, integral_pow, integral_pow]
  · push_cast
    have h1 : (3 * (k : ℝ) + 1) ≠ 0 := by positivity
    have h2 : (3 * (k : ℝ) + 2) ≠ 0 := by positivity
    field_simp
    ring
  · exact ((continuous_pow _).mul continuous_const).intervalIntegrable _ _
  · exact ((continuous_pow _).mul continuous_const).intervalIntegrable _ _


end QOU.Transcendental.Volumes
