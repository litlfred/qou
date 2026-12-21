import QOU.Transcendental.MassTheory.ZagierCaseCDifferentialEquation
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
# `ZagierCaseCDifferentialEquation`, step 2 of 14: `continuousOn_dBF`

Split from `QOU.Transcendental.MassTheory.ZagierCaseCDifferentialEquation` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 continuousOn_dBF
-/

set_option autoImplicit false


namespace QOU.Transcendental.Volumes.ZagierC

open Polynomial MeasureTheory intervalIntegral Set
noncomputable section

lemma continuousOn_dBF {x : ℝ} (hx : x < 1 / 9) :
    ContinuousOn (fun p : ℝ × ℝ => dBF p.1 p.2 x) (Icc (0 : ℝ) 1 ×ˢ Icc (0 : ℝ) 1) := by
  have cont_QtF (x : ℝ) : Continuous fun p : ℝ × ℝ => QtF p.1 p.2 x := by unfold QtF; fun_prop
  have cont_btF (x : ℝ) : Continuous fun p : ℝ × ℝ => btF p.1 p.2 x := by unfold btF; fun_prop
  have cont_bF (x : ℝ) : Continuous fun p : ℝ × ℝ => bF p.1 p.2 x := by unfold bF; fun_prop
  unfold dBF
  apply ContinuousOn.div
  · exact (((cont_btF x).mul (cont_QF x)).sub ((continuous_const.mul (cont_bF x)).mul
      (cont_QtF x))).continuousOn
  · exact (continuous_const.mul ((cont_QF x).pow 3)).continuousOn
  · rintro ⟨s, t⟩ ⟨hs, ht⟩
    exact mul_ne_zero (by norm_num) (pow_ne_zero _ (QF_pos hs ht hx).ne')

attribute [local irreducible] dAF dBF AF BF aF bF asF btF QsF QtF QF DxR


end

end QOU.Transcendental.Volumes.ZagierC
