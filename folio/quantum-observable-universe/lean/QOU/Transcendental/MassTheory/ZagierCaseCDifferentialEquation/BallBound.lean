import QOU.Transcendental.MassTheory.ZagierCaseCDifferentialEquation.IsCompactSQ
import Mathlib.MeasureTheory.Integral.Prod
import Mathlib.MeasureTheory.Integral.IntervalIntegral.Basic
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import Mathlib.Analysis.Calculus.Deriv.Polynomial
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.Analysis.Calculus.ParametricIntegral
import QOU.Transcendental.MassTheory.DirichletLChiMinus3DoubleIntegral
import QOU.Transcendental.MassTheory.DirichletLChiMinus3DoubleIntegral.VolFigureEightSeriesEqDoubleIntegral
import QOU.Core.ZagierCaseCCertificate

/-!
# `ZagierCaseCDifferentialEquation`, step 9 of 14: `ball_bound`

Split from `QOU.Transcendental.MassTheory.ZagierCaseCDifferentialEquation` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 ball_bound
-/

set_option autoImplicit false


namespace QOU.Transcendental.Volumes.ZagierC

open Polynomial MeasureTheory intervalIntegral Set
noncomputable section
attribute [local irreducible] dAF dBF AF BF aF bF asF btF QsF QtF QF DxR

lemma ball_bound {x₀ x : ℝ} (_hx₀ : x₀ < 1 / 9) (hx : x ∈ Metric.ball x₀ (min ((1 / 9 - x₀) / 2) (1 / 18))) :
    x ≤ 1 / 9 - min ((1 / 9 - x₀) / 2) (1 / 18) := by
  rw [Metric.mem_ball, Real.dist_eq] at hx
  have h1 := min_le_left ((1 / 9 - x₀) / 2) (1 / 18)
  have := (abs_lt.mp hx).2
  linarith

end

end QOU.Transcendental.Volumes.ZagierC
