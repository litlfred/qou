import QOU.Transcendental.MathlibExt.KhesinClosed.ChartTranslation.ContMDiffOnLine

/-!
# Moving a small set by a translation in a chart: `exists_comparable`

One step towards `exists_translation`; see `ChartTranslation.lean`.

Archimedean step: T2 exists_comparable
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff NNReal ENNReal
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]
variable [IsManifold I ∞ M]
variable [MeasurableSpace M] [BorelSpace M] {μ : ThreeForm I M} {ν : Measure M}

/-- On a compact set of a chart, `ν` and Lebesgue measure are comparable. -/
lemma exists_comparable (hμ : IsVolumeForm μ) (hν : IsVolumeMeasure μ ν) {x₀ : M} {K : Set E3}
    (hK : IsCompact K) (hKt : K ⊆ (extChartAt I x₀).target) :
    ∃ C : ℝ≥0∞, C ≠ ⊤ ∧ ∀ A ⊆ K, MeasurableSet A →
      ν ((extChartAt I x₀).source ∩ extChartAt I x₀ ⁻¹' A) ≤ C * volume A ∧
      volume A ≤ C * ν ((extChartAt I x₀).source ∩ extChartAt I x₀ ⁻¹' A) := by
  have hes : IsOpen (extChartAt I x₀).source := isOpen_extChartAt_source x₀
  have hm : ∀ A ⊆ K, MeasurableSet A → ν ((extChartAt I x₀).source ∩ extChartAt I x₀ ⁻¹' A) =
      ∫⁻ u in A, ENNReal.ofReal |density μ x₀ u| := by
    intro A hAK hA
    have h1 : ν ((extChartAt I x₀).source ∩ extChartAt I x₀ ⁻¹' A) =
        (ν.restrict (extChartAt I x₀).source).map (extChartAt I x₀) A := by
      rw [Measure.map_apply_of_aemeasurable ((continuousOn_extChartAt x₀).aemeasurable
        hes.measurableSet) hA, Measure.restrict_apply' hes.measurableSet, inter_comm]
    rw [h1, hν x₀, withDensity_apply _ hA, Measure.restrict_restrict hA,
      inter_eq_left.2 (hAK.trans hKt)]
    rfl
  have hc : ContinuousOn (fun u => |density μ x₀ u|) K :=
    ((hμ.smooth x₀ _ _ _).continuousOn.mono hKt).abs
  obtain ⟨C, hC⟩ := hK.exists_bound_of_continuousOn hc
  have hc' : ContinuousOn (fun u => |density μ x₀ u|⁻¹) K :=
    hc.inv₀ fun u hu => abs_ne_zero.2 (density_ne_zero hμ (hKt hu))
  obtain ⟨D, hD⟩ := hK.exists_bound_of_continuousOn hc'
  refine ⟨ENNReal.ofReal (max C D), ENNReal.ofReal_ne_top, fun A hAK hA => ⟨?_, ?_⟩⟩
  · rw [hm A hAK hA, ← setLIntegral_const]
    refine setLIntegral_mono' hA fun u hu => ENNReal.ofReal_le_ofReal ?_
    exact (le_abs_self _).trans ((hC u (hAK hu)).trans (le_max_left _ _))
  · rw [hm A hAK hA, ← lintegral_const_mul' _ _ ENNReal.ofReal_ne_top, ← setLIntegral_one]
    refine setLIntegral_mono' hA fun u hu => ?_
    have h1 : 0 < |density μ x₀ u| := abs_pos.2 (density_ne_zero hμ (hKt (hAK hu)))
    have h2 : |density μ x₀ u|⁻¹ ≤ max C D :=
      (le_abs_self _).trans ((hD u (hAK hu)).trans (le_max_right _ _))
    rw [← ENNReal.ofReal_mul ((inv_pos.2 h1).le.trans h2), ← ENNReal.ofReal_one]
    refine ENNReal.ofReal_le_ofReal ?_
    rwa [inv_le_iff_one_le_mul₀ h1] at h2

end

end MathlibExt.KhesinClosed
