import QOU.Transcendental.MassTheory.HyperbolicMetricSeparation.RealLenEqIntegral

/-!
# `HyperbolicMetricSeparation`, step 6 of 10: `height_le`

Split from `QOU.Transcendental.MassTheory.HyperbolicMetricSeparation` so that each module carries one archimedean step
(issue #12834). The file's overview is in `HyperbolicMetricSeparation.lean`.

Archimedean step: T3 height_le
-/

namespace QOU.Archimedean.HyperbolicMetric

open MeasureTheory Set
open scoped ENNReal

/-- **Height ceiling (upper companion of `dH_ge_logHeight`).**  On a finite-length
admissible path, the height stays below `x₂ · e^L`: `(γ s)₂ ≤ (x)₂ · exp (realLen γ)`
for every `s ∈ [0,1]`.  Proof: FTC on `[0,s]` for `log∘z` gives
`log z(s) − log z(0) = ∫₀ˢ z'/z ≤ ∫₀ˢ ‖γ'‖/z ≤ ∫₀¹ g = L`, then exponentiate. -/
theorem height_le {γ : ℝ → E} {x y : E} (hγ : AdmissiblePath γ x y)
    (hL : pathLenH γ 0 1 ≠ ∞) {s : ℝ} (hs : s ∈ Set.Icc (0:ℝ) 1) :
    (γ s) 2 ≤ (x) 2 * Real.exp (realLen γ) := by
  set g : ℝ → ℝ := speedFn γ with hg
  set φ' : ℝ → ℝ := fun t => (deriv γ t) 2 / (γ t) 2 with hφ'
  set φ : ℝ → ℝ := fun t => Real.log ((γ t) 2) with hφ
  have hs0 : 0 ≤ s := hs.1
  have hs1 : s ≤ 1 := hs.2
  have hx2 : 0 < (x) 2 := by have := hγ.mem 0 ⟨le_refl _, by norm_num⟩; rwa [hγ.source] at this
  -- integrable pieces on Icc 0 1
  have hgint : IntegrableOn g (Set.Icc (0:ℝ) 1) := speedFn_integrableOn hγ hL
  -- φ' measurability + domination |φ'| ≤ g
  have hnumCoord : AEStronglyMeasurable (fun t => (deriv γ t) 2)
      (volume.restrict (Set.Icc (0:ℝ) 1)) :=
    (((coordCLM 2).measurable.comp (measurable_deriv γ)).aestronglyMeasurable)
  have hγc : ContinuousOn γ (Set.Icc (0:ℝ) 1) :=
    fun t ht => (hγ.diff t ht).continuousAt.continuousWithinAt
  have hden : AEStronglyMeasurable (fun t => (γ t) 2)
      (volume.restrict (Set.Icc (0:ℝ) 1)) :=
    ((coordCLM 2).continuous.comp_continuousOn hγc).aestronglyMeasurable measurableSet_Icc
  have hφ'm : AEStronglyMeasurable φ' (volume.restrict (Set.Icc (0:ℝ) 1)) :=
    (hnumCoord.aemeasurable.div hden.aemeasurable).aestronglyMeasurable
  have hbound : ∀ t ∈ Set.Icc (0:ℝ) 1, ‖φ' t‖ ≤ g t := by
    intro t ht
    have hz : 0 < (γ t) 2 := hγ.mem t ht
    rw [hg, speedFn, hφ', Real.norm_eq_abs, abs_div, abs_of_pos hz, div_le_div_iff_of_pos_right hz]
    exact abs_coord_le_norm _ 2
  have hφ'int : IntegrableOn φ' (Set.Icc (0:ℝ) 1) :=
    Integrable.mono' hgint hφ'm
      ((ae_restrict_iff' measurableSet_Icc).mpr (ae_of_all _ hbound))
  -- restrict to Icc 0 s
  have hsub : Set.Icc (0:ℝ) s ⊆ Set.Icc (0:ℝ) 1 := Set.Icc_subset_Icc_right hs1
  have hφ'intS : IntegrableOn φ' (Set.Icc (0:ℝ) s) := hφ'int.mono_set hsub
  -- FTC on [0,s]
  have hderiv : ∀ t ∈ Set.uIcc (0:ℝ) s, HasDerivAt φ (φ' t) t := by
    intro t ht
    rw [Set.uIcc_of_le hs0] at ht
    exact (deriv_coord (hγ.diff t (hsub ht)) 2).log (ne_of_gt (hγ.mem t (hsub ht)))
  have hii : IntervalIntegrable φ' volume 0 s := by
    rw [intervalIntegrable_iff_integrableOn_Icc_of_le hs0]; exact hφ'intS
  have hftc : ∫ t in (0:ℝ)..s, φ' t = φ s - φ 0 :=
    intervalIntegral.integral_eq_sub_of_hasDerivAt hderiv hii
  -- ∫_0^s φ' = ∫_{Ioc 0 s} φ' ≤ ∫_{Ioc 0 s} g ≤ ∫_{Ioc 0 1} g = L
  have hIoc : ∫ t in (0:ℝ)..s, φ' t = ∫ t in Set.Ioc (0:ℝ) s, φ' t :=
    intervalIntegral.integral_of_le hs0
  have hgintIocS : IntegrableOn g (Set.Ioc (0:ℝ) s) :=
    hgint.mono_set (Set.Ioc_subset_Icc_self.trans hsub)
  have hφ'intIocS : IntegrableOn φ' (Set.Ioc (0:ℝ) s) :=
    hφ'intS.mono_set Set.Ioc_subset_Icc_self
  have hgintIoc1 : IntegrableOn g (Set.Ioc (0:ℝ) 1) :=
    hgint.mono_set Set.Ioc_subset_Icc_self
  have hstep1 : ∫ t in Set.Ioc (0:ℝ) s, φ' t ≤ ∫ t in Set.Ioc (0:ℝ) s, g t := by
    refine setIntegral_mono_on hφ'intIocS hgintIocS measurableSet_Ioc (fun t ht => ?_)
    have := hbound t (Set.Ioc_subset_Icc_self.trans hsub ht)
    calc φ' t ≤ |φ' t| := le_abs_self _
      _ = ‖φ' t‖ := (Real.norm_eq_abs _).symm
      _ ≤ g t := this
  have hstep2 : ∫ t in Set.Ioc (0:ℝ) s, g t ≤ ∫ t in Set.Ioc (0:ℝ) 1, g t := by
    refine setIntegral_mono_set hgintIoc1 ?_ ?_
    · exact (ae_restrict_iff' measurableSet_Ioc).mpr
        (ae_of_all _ (fun t ht => speedFn_nonneg hγ (Set.Ioc_subset_Icc_self ht)))
    · exact (Set.Ioc_subset_Ioc_right hs1).eventuallyLE
  have hLr : ∫ t in Set.Ioc (0:ℝ) 1, g t = realLen γ := (realLen_eq_integral hγ hL).symm
  have hchain : φ s - φ 0 ≤ realLen γ := by
    rw [← hftc, hIoc, ← hLr]; exact le_trans hstep1 hstep2
  -- exponentiate: log z(s) ≤ log x₂ + L
  have hφ0 : φ 0 = Real.log ((x) 2) := by rw [hφ]; simp only []; rw [hγ.source]
  have hlogle : Real.log ((γ s) 2) ≤ Real.log ((x) 2) + realLen γ := by
    have : φ s ≤ φ 0 + realLen γ := by linarith [hchain]
    rw [hφ0] at this; exact this
  have hzs : 0 < (γ s) 2 := hγ.mem s hs
  calc (γ s) 2 = Real.exp (Real.log ((γ s) 2)) := (Real.exp_log hzs).symm
    _ ≤ Real.exp (Real.log ((x) 2) + realLen γ) := Real.exp_le_exp.mpr hlogle
    _ = Real.exp (Real.log ((x) 2)) * Real.exp (realLen γ) := Real.exp_add _ _
    _ = (x) 2 * Real.exp (realLen γ) := by rw [Real.exp_log hx2]

/-! ### The horizontal displacement bound -/

end QOU.Archimedean.HyperbolicMetric
