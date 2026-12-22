import QOU.Transcendental.MassTheory.DirichletLChiMinus3DoubleIntegral.IntegralHTerm
import QOU.Transcendental.MassTheory.DirichletLChiMinus3DoubleIntegral
import Mathlib.MeasureTheory.Integral.IntervalIntegral.Basic
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.MeasureTheory.Integral.Bochner.Basic
import QOU.Transcendental.MassTheory.FigureEightVolumeCDT.FigureEightVolumeIrrationalOfLOneIndepOverQSqrt3

/-!
# `DirichletLChiMinus3DoubleIntegral`, step 3 of 6: `restrict_integral_eq_interval`

Split from `QOU.Transcendental.MassTheory.DirichletLChiMinus3DoubleIntegral` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 restrict_integral_eq_interval
-/


namespace QOU.Transcendental.Volumes

open Real MeasureTheory intervalIntegral Set


lemma restrict_integral_eq_interval {f : ℝ → ℝ} :
    ∫ y in Ioc (0 : ℝ) 1, f y = ∫ y in (0 : ℝ)..1, f y :=
  (intervalIntegral.integral_of_le zero_le_one).symm


end QOU.Transcendental.Volumes
