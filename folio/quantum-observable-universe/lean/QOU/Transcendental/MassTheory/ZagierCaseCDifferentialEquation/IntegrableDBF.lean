import QOU.Transcendental.MassTheory.ZagierCaseCDifferentialEquation.ContinuousOnDBF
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
# `ZagierCaseCDifferentialEquation`, step 3 of 14: `integrable_dBF`

Split from `QOU.Transcendental.MassTheory.ZagierCaseCDifferentialEquation` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 integrable_dBF
-/

set_option autoImplicit false


namespace QOU.Transcendental.Volumes.ZagierC

open Polynomial MeasureTheory intervalIntegral Set
noncomputable section
attribute [local irreducible] dAF dBF AF BF aF bF asF btF QsF QtF QF DxR

lemma integrable_dBF {x : ℝ} (hx : x < 1 / 9) :
    Integrable (Function.uncurry fun t s => dBF s t x)
      ((volume.restrict (uIoc (0 : ℝ) 1)).prod (volume.restrict (Ioc (0 : ℝ) 1))) := by
  rw [uIoc_of_le zero_le_one, Measure.prod_restrict, ← Measure.volume_eq_prod]
  have hc : ContinuousOn (Function.uncurry fun t s => dBF s t x) (Icc (0 : ℝ) 1 ×ˢ Icc (0 : ℝ) 1) := by
    have := continuousOn_dBF hx
    exact this.comp (Continuous.continuousOn (f := fun p : ℝ × ℝ => ((p.2, p.1) : ℝ × ℝ)) (by fun_prop))
      (fun p (hp : p ∈ Icc (0 : ℝ) 1 ×ˢ Icc (0 : ℝ) 1) => ⟨hp.2, hp.1⟩)
  exact (hc.integrableOn_compact (isCompact_Icc.prod isCompact_Icc)).mono_set
    (prod_mono Ioc_subset_Icc_self Ioc_subset_Icc_self)

end

end QOU.Transcendental.Volumes.ZagierC
