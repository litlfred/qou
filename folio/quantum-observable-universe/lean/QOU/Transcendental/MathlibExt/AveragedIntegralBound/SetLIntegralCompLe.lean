import QOU.Transcendental.MathlibExt.AveragedIntegralBound.ExistsCompactConvexBetween

/-!
# The integrals over averaged simplices are continuous for local convergence in mean, step 3 of 8: `setLIntegral_comp_le`

The overview is in `QOU.Transcendental.MathlibExt.AveragedIntegralBound`.

Archimedean step: T3 `SmoothForms.setLIntegral_comp_le`
-/

namespace MathlibExt.SmoothForms

open AveragingZigzag HomotopyDescent Set TopologicalSpace Poincare MeasureTheory Filter
open scoped ContDiff Topology ENNReal NNReal

section

variable {E F P : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F]
  [NormedSpace ℝ F] {U : Opens E} [MeasurableSpace E] [BorelSpace E]
  [NormedAddCommGroup P] [NormedSpace ℝ P] [MeasurableSpace P] [BorelSpace P]
  {μ : Measure P} {ν : Measure E} {K : Set P} {C : Set E} {v : P →L[ℝ] E}

/-- A change of variables for a measure whose image has a bounded density. -/
theorem setLIntegral_comp_le (hC : MeasurableSet C) (hKC : MapsTo v K C) {c : ℝ≥0}
    (hc : μ.map v ≤ c • ν) {f : E → ℝ≥0∞} (hf : AEMeasurable f (ν.restrict C)) :
    ∫⁻ p in K, f (v p) ∂μ ≤ c * ∫⁻ y in C, f y ∂ν := by
  have h : (μ.restrict K).map v ≤ c • ν.restrict C := by
    refine Measure.le_iff.2 fun s hs => ?_
    rw [Measure.map_apply v.measurable hs, Measure.restrict_apply (v.measurable hs)]
    refine (measure_mono (t := v ⁻¹' (s ∩ C)) fun p hp => ⟨hp.1, hKC hp.2⟩).trans ?_
    rw [← Measure.map_apply v.measurable (hs.inter hC)]
    refine (hc _).trans_eq ?_
    rw [Measure.smul_apply, Measure.smul_apply, Measure.restrict_apply hs]
  have hf' : AEMeasurable f ((μ.restrict K).map v) := (hf.smul_measure c).mono_measure h
  rw [← lintegral_map' hf' v.measurable.aemeasurable]
  exact (lintegral_mono' h le_rfl).trans_eq (lintegral_smul_measure _ _)

end

end MathlibExt.SmoothForms
