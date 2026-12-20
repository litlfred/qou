import QOU.Transcendental.MassTheory.ZagierCaseCDifferentialEquation.ContRFOn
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
# `ZagierCaseCDifferentialEquation`, step 6 of 14: `cont_RxF_on`

Split from `QOU.Transcendental.MassTheory.ZagierCaseCDifferentialEquation` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 cont_RxF_on
-/

set_option autoImplicit false


namespace QOU.Transcendental.Volumes.ZagierC

open Polynomial MeasureTheory intervalIntegral Set
noncomputable section
attribute [local irreducible] dAF dBF AF BF aF bF asF btF QsF QtF QF DxR

lemma cont_RxF_on {x : ℝ} (hx : x < 1 / 9) : ContinuousOn (fun p : ℝ × ℝ => RxF p.2 p.1 x) SQ := by
  unfold RxF
  apply ContinuousOn.div
  · exact (Continuous.continuousOn (by unfold uF cF; fun_prop))
  · exact (((cont_QF x).comp (f := fun p : ℝ × ℝ => ((p.2, p.1) : ℝ × ℝ)) (by fun_prop)).pow 2).continuousOn
  · intro p hp; exact pow_ne_zero _ (QF_pos (mem_SQ hp).1 (mem_SQ hp).2 hx).ne'

end

end QOU.Transcendental.Volumes.ZagierC
