import QOU.Transcendental.MassTheory.ZagierCaseCDifferentialEquation.HasDerivAtF1Z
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
# `ZagierCaseCDifferentialEquation`, step 12 of 14: `setIntegral_SQ_eq`

Split from `QOU.Transcendental.MassTheory.ZagierCaseCDifferentialEquation` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 setIntegral_SQ_eq
-/

set_option autoImplicit false


namespace QOU.Transcendental.Volumes.ZagierC

open Polynomial MeasureTheory intervalIntegral Set
noncomputable section
attribute [local irreducible] dAF dBF AF BF aF bF asF btF QsF QtF QF DxR

/-- `∫∫_{[0,1]²} g` as an iterated interval integral (`t` outer, `s` inner). -/
lemma setIntegral_SQ_eq {g : ℝ → ℝ → ℝ} (hg : IntegrableOn (fun p : ℝ × ℝ => g p.2 p.1) SQ) :
    ∫ p in SQ, g p.2 p.1 = ∫ t in (0 : ℝ)..1, ∫ s in (0 : ℝ)..1, g s t := by
  unfold SQ
  rw [Measure.volume_eq_prod, setIntegral_prod _ (by rwa [← Measure.volume_eq_prod]),
    integral_Icc_eq_integral_Ioc, ← intervalIntegral.integral_of_le zero_le_one]
  apply intervalIntegral.integral_congr
  intro t _
  simp only
  rw [integral_Icc_eq_integral_Ioc, ← intervalIntegral.integral_of_le zero_le_one]

end

end QOU.Transcendental.Volumes.ZagierC
