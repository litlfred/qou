import QOU.Transcendental.MassTheory.DirichletLChiMinus3DoubleIntegral.DirichletLEqDoubleIntegral
import QOU.Transcendental.MassTheory.DirichletLChiMinus3DoubleIntegral
import Mathlib.MeasureTheory.Integral.IntervalIntegral.Basic
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.MeasureTheory.Integral.Bochner.Basic
import QOU.Transcendental.MassTheory.FigureEightVolumeCDT.FigureEightVolumeIrrationalOfLOneIndepOverQSqrt3

/-!
# `DirichletLChiMinus3DoubleIntegral`, step 6 of 6: `volFigureEightSeries_eq_double_integral`

Split from `QOU.Transcendental.MassTheory.DirichletLChiMinus3DoubleIntegral` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 volFigureEightSeries_eq_double_integral
-/


namespace QOU.Transcendental.Volumes

open Real MeasureTheory intervalIntegral Set


/-- **`Vol(4₁) = (3√3/2) ∫₀¹∫₀¹ dx dy / (1 + xy + x²y²)`.** -/
theorem volFigureEightSeries_eq_double_integral :
    volFigureEightSeries = 3 * √3 / 2 *
      ∫ x in (0 : ℝ)..1, ∫ y in (0 : ℝ)..1, 1 / (1 + x * y + (x * y) ^ 2) := by
  rw [volFigureEightSeries_eq_L, dirichletL_eq_double_integral]


end QOU.Transcendental.Volumes
