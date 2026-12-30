import QOU.Transcendental.MassTheory.HyperbolicMetric.DerivCoord
import Mathlib.MeasureTheory.Integral.Lebesgue.Basic
import Mathlib.MeasureTheory.Measure.Lebesgue.Basic
import Mathlib.MeasureTheory.Function.JacobianOneDim
import Mathlib.Analysis.InnerProductSpace.PiL2
import Mathlib.Analysis.Calculus.Deriv.Comp
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import Mathlib.Analysis.Calculus.FDeriv.Measurable
import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Analysis.Normed.Lp.MeasurableSpace

/-!
# `HyperbolicMetric`, step 33 of 35: `pathLenH_ge_logHeight`

Split from `QOU.Transcendental.MassTheory.HyperbolicMetric` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 pathLenH_ge_logHeight
-/

set_option autoImplicit false

namespace QOU.Archimedean.HyperbolicMetric

open MeasureTheory Set
open scoped ENNReal

/-- **z-component length lower bound.**  Every admissible path from `x` to `y`
has hyperbolic length at least `|log (y₂/x₂)|` — the vertical drop is a lower
bound for the hyperbolic length, via the FTC applied to `t ↦ log (γ(t)₂)`
(finite length ⇒ the derivative is integrable, defeating the Cantor obstruction).
Unconditional (no geodesic-uniqueness hypothesis). -/
theorem pathLenH_ge_logHeight {γ : ℝ → E} {x y : E} (hγ : AdmissiblePath γ x y) :
    ENNReal.ofReal |Real.log ((y) 2) - Real.log ((x) 2)| ≤ pathLenH γ 0 1 := by
  by_cases hL : pathLenH γ 0 1 = ∞
  · rw [hL]; exact le_top
  -- finite length
  set g : ℝ → ℝ := fun t => ‖deriv γ t‖ / (γ t) 2 with hg
  set φ' : ℝ → ℝ := fun t => (deriv γ t) 2 / (γ t) 2 with hφ'
  set φ : ℝ → ℝ := fun t => Real.log ((γ t) 2) with hφ
  have hLlt : ∫⁻ t in Set.Icc (0:ℝ) 1, ENNReal.ofReal (g t) < ∞ := lt_top_iff_ne_top.mpr hL
  -- continuity of γ on Icc, hence of the height coordinate
  have hγc : ContinuousOn γ (Set.Icc (0:ℝ) 1) :=
    fun t ht => (hγ.diff t ht).continuousAt.continuousWithinAt
  have hheightC : ContinuousOn (fun t => (γ t) 2) (Set.Icc (0:ℝ) 1) :=
    (coordCLM 2).continuous.comp_continuousOn hγc
  -- measurability of g and φ'
  have hnumNorm : AEStronglyMeasurable (fun t => ‖deriv γ t‖) (volume.restrict (Set.Icc (0:ℝ) 1)) :=
    ((measurable_deriv γ).norm).aestronglyMeasurable
  have hnumCoord : AEStronglyMeasurable (fun t => (deriv γ t) 2) (volume.restrict (Set.Icc (0:ℝ) 1)) :=
    (((coordCLM 2).measurable.comp (measurable_deriv γ)).aestronglyMeasurable)
  have hden : AEStronglyMeasurable (fun t => (γ t) 2) (volume.restrict (Set.Icc (0:ℝ) 1)) :=
    hheightC.aestronglyMeasurable measurableSet_Icc
  have hgm : AEStronglyMeasurable g (volume.restrict (Set.Icc (0:ℝ) 1)) :=
    (hnumNorm.aemeasurable.div hden.aemeasurable).aestronglyMeasurable
  have hφ'm : AEStronglyMeasurable φ' (volume.restrict (Set.Icc (0:ℝ) 1)) :=
    (hnumCoord.aemeasurable.div hden.aemeasurable).aestronglyMeasurable
  -- g ≥ 0 a.e. on Icc
  have hgnn : 0 ≤ᵐ[volume.restrict (Set.Icc (0:ℝ) 1)] g :=
    (ae_restrict_iff' measurableSet_Icc).mpr
      (ae_of_all _ (fun t ht => div_nonneg (norm_nonneg _) (le_of_lt (hγ.mem t ht))))
  -- g integrable on Icc
  have hgint : IntegrableOn g (Set.Icc (0:ℝ) 1) := by
    refine ⟨hgm, ?_⟩
    rw [hasFiniteIntegral_iff_ofReal hgnn]
    exact hLlt
  -- |φ' t| ≤ g t on Icc
  have hbound : ∀ t ∈ Set.Icc (0:ℝ) 1, ‖φ' t‖ ≤ g t := by
    intro t ht
    have hz : 0 < (γ t) 2 := hγ.mem t ht
    rw [hg, hφ', Real.norm_eq_abs, abs_div, abs_of_pos hz, div_le_div_iff_of_pos_right hz]
    exact abs_coord_le_norm _ 2
  -- φ' integrable on Icc (dominated by g)
  have hφ'int : IntegrableOn φ' (Set.Icc (0:ℝ) 1) := by
    refine Integrable.mono' hgint hφ'm ?_
    exact (ae_restrict_iff' measurableSet_Icc).mpr (ae_of_all _ hbound)
  -- FTC
  have hderiv : ∀ t ∈ Set.uIcc (0:ℝ) 1, HasDerivAt φ (φ' t) t := by
    intro t ht
    rw [Set.uIcc_of_le (by norm_num)] at ht
    exact (deriv_coord (hγ.diff t ht) 2).log (ne_of_gt (hγ.mem t ht))
  have hii : IntervalIntegrable φ' volume 0 1 := by
    rw [intervalIntegrable_iff_integrableOn_Icc_of_le (by norm_num)]
    exact hφ'int
  have hftc : ∫ t in (0:ℝ)..1, φ' t = φ 1 - φ 0 :=
    intervalIntegral.integral_eq_sub_of_hasDerivAt hderiv hii
  -- |φ 1 - φ 0| ≤ ∫_Ioc g
  have hIoc : ∫ t in (0:ℝ)..1, φ' t = ∫ t in Set.Ioc (0:ℝ) 1, φ' t :=
    intervalIntegral.integral_of_le (by norm_num)
  have hgintIoc : IntegrableOn g (Set.Ioc (0:ℝ) 1) :=
    hgint.mono_set Set.Ioc_subset_Icc_self
  have hφ'intIoc : IntegrableOn φ' (Set.Ioc (0:ℝ) 1) :=
    hφ'int.mono_set Set.Ioc_subset_Icc_self
  have habs : |φ 1 - φ 0| ≤ ∫ t in Set.Ioc (0:ℝ) 1, g t := by
    rw [← hftc, hIoc, ← Real.norm_eq_abs]
    calc ‖∫ t in Set.Ioc (0:ℝ) 1, φ' t‖ ≤ ∫ t in Set.Ioc (0:ℝ) 1, ‖φ' t‖ :=
          norm_integral_le_integral_norm _
      _ ≤ ∫ t in Set.Ioc (0:ℝ) 1, g t := by
          refine setIntegral_mono_on hφ'intIoc.norm hgintIoc measurableSet_Ioc (fun t ht => ?_)
          exact hbound t (Set.Ioc_subset_Icc_self ht)
  -- bridge real integral to lintegral
  have hgnnIoc : 0 ≤ᵐ[volume.restrict (Set.Ioc (0:ℝ) 1)] g :=
    (ae_restrict_iff' measurableSet_Ioc).mpr
      (ae_of_all _ (fun t ht => div_nonneg (norm_nonneg _)
        (le_of_lt (hγ.mem t (Set.Ioc_subset_Icc_self ht)))))
  have hbridge : ENNReal.ofReal (∫ t in Set.Ioc (0:ℝ) 1, g t)
      = ∫⁻ t in Set.Icc (0:ℝ) 1, ENNReal.ofReal (g t) := by
    rw [ofReal_integral_eq_lintegral_ofReal hgintIoc hgnnIoc]
    exact MeasureTheory.setLIntegral_congr Ioc_ae_eq_Icc
  -- assemble
  have : ENNReal.ofReal |φ 1 - φ 0| ≤ ENNReal.ofReal (∫ t in Set.Ioc (0:ℝ) 1, g t) :=
    ENNReal.ofReal_le_ofReal habs
  rw [hbridge] at this
  have hφ1 : φ 1 = Real.log ((y) 2) := by rw [hφ]; simp only []; rw [hγ.target]
  have hφ0 : φ 0 = Real.log ((x) 2) := by rw [hφ]; simp only []; rw [hγ.source]
  rw [hφ1, hφ0] at this
  exact this



end QOU.Archimedean.HyperbolicMetric
