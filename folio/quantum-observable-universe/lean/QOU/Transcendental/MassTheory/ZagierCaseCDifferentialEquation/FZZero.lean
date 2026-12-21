import QOU.Transcendental.MassTheory.ZagierCaseCDifferentialEquation.ZagierCOde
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
# `ZagierCaseCDifferentialEquation`, step 14 of 14: `FZ_zero`

Split from `QOU.Transcendental.MassTheory.ZagierCaseCDifferentialEquation` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 FZ_zero
-/

set_option autoImplicit false


namespace QOU.Transcendental.Volumes.ZagierC

open Polynomial MeasureTheory intervalIntegral Set
noncomputable section
attribute [local irreducible] dAF dBF AF BF aF bF asF btF QsF QtF QF DxR

/-- **`F(0) = L(2, χ₋₃)`**: the family starts at the Dirichlet value. -/
theorem FZ_zero : FZ 0 = QOU.Transcendental.Volumes.dirichletLChiMinus3Two := by
  rw [QOU.Transcendental.Volumes.dirichletL_eq_double_integral]
  unfold FZ
  rw [setIntegral_SQ_eq (g := fun s t => RF s t 0) ((cont_RF_on (by norm_num)).integrableOn_compact
    (μ := volume) isCompact_SQ)]
  apply intervalIntegral.integral_congr
  intro t _
  apply intervalIntegral.integral_congr
  intro s _
  have h : 0 < 1 + uF s t := by
    have : 0 < 1 + s * t + (s * t) ^ 2 := by nlinarith [sq_nonneg (s * t + 1 / 2)]
    unfold uF; nlinarith
  simp only [RF, QF, mul_zero, sub_zero]
  rw [pow_two, div_mul_cancel_left₀ h.ne']
  unfold uF
  rw [one_div]
  ring_nf

end



end QOU.Transcendental.Volumes.ZagierC
