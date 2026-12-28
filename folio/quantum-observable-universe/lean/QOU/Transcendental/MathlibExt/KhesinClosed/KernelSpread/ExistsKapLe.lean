import QOU.Transcendental.MathlibExt.KhesinClosed.KernelSpread.MeasurableKap

/-!
# The kernel `1/r²` against a spread measure: `exists_kap_le`

One step towards `absGauss_cseg_le`; see `KernelSpread.lean`.

Archimedean step: T2 exists_kap_le
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal NNReal
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [TopologicalSpace M] [T2Space M] [ChartedSpace H M] [IsManifold I ∞ M]
  [MeasurableSpace M] [BorelSpace M] {μ : ThreeForm I M} {ν : Measure M}

omit [T2Space M] in
/-- **The kernel is bounded in the mean**, uniformly in the second point. -/
theorem exists_kap_le (hI : ∀ x : M, extChartAt I x x ∈ interior (range I))
    (hμ : IsVolumeForm μ) (hν : IsVolumeMeasure μ ν) {k : OpenPartialHomeomorph M R3}
    (hk : SmoothChart I k) (R : ℝ) :
    ∃ D : ℝ≥0∞, D ≠ ⊤ ∧ ∀ y, ∫⁻ x, kap k R x y ∂ν ≤ D := by
  obtain ⟨C, hC, h⟩ := exists_density_le hI hμ hν hk R
  have hcl : MeasurableSet {z : R3 | nrm z ≤ R} := measurableSet_le continuous_nrm.measurable
    measurable_const
  have hS : MeasurableSet (chartCBall k R) := measurableSet_chartCBall k R
  have hkm : AEMeasurable k (ν.restrict (chartCBall k R)) :=
    (k.continuousOn.mono inter_subset_left).aemeasurable hS
  have hvol : volume {z : R3 | nrm z ≤ R} ≠ ⊤ := by
    refine ((measure_mono ?_).trans_lt (measure_closedBall_lt_top (x := (0 : R3)) (r := R))).ne
    exact fun z hz => mem_closedBall_zero_iff.2 ((norm_le_nrm z).trans hz)
  have hle : (ν.restrict (chartCBall k R)).map k ≤ C • volume.restrict {z : R3 | nrm z ≤ R} := by
    refine Measure.le_iff.2 fun A hA => ?_
    rw [Measure.map_apply_of_aemeasurable hkm hA, Measure.restrict_apply' hS, Measure.smul_apply,
      Measure.restrict_apply hA, smul_eq_mul]
    refine (measure_mono fun x hx => ?_).trans (h _ (hA.inter hcl))
    exact ⟨hx.2.1, ⟨hx.1, hx.2.2⟩, hx.2.2⟩
  refine ⟨C * (1 + volume {z : R3 | nrm z ≤ R}),
    ENNReal.mul_ne_top hC (ENNReal.add_ne_top.2 ⟨by simp, hvol⟩), fun y => ?_⟩
  have hker : Measurable fun z => ENNReal.ofReal (ker (z - k y)) :=
    (measurable_ker.comp (measurable_id.sub_const _)).ennreal_ofReal
  calc ∫⁻ x, kap k R x y ∂ν
      ≤ ∫⁻ x, (chartCBall k R).indicator (fun x => ENNReal.ofReal (ker (k x - k y))) x ∂ν := by
        refine lintegral_mono fun x => ?_
        by_cases hx : x ∈ chartCBall k R
        · rw [indicator_of_mem hx, kap]
          refine mul_le_of_le_one_left' ?_
          exact mul_le_one' (indicator_le_self' (fun _ _ => zero_le _) _)
            (indicator_le_self' (fun _ _ => zero_le _) _)
        · change (chartCBall k R).indicator _ x * _ * _ ≤ _
          rw [indicator_of_notMem hx, zero_mul, zero_mul]; exact zero_le _
    _ = ∫⁻ x in chartCBall k R, ENNReal.ofReal (ker (k x - k y)) ∂ν := lintegral_indicator hS _
    _ = ∫⁻ z, ENNReal.ofReal (ker (z - k y)) ∂((ν.restrict (chartCBall k R)).map k) :=
        (lintegral_map' hker.aemeasurable hkm).symm
    _ ≤ ∫⁻ z, ENNReal.ofReal (ker (z - k y)) ∂(C • volume.restrict {z : R3 | nrm z ≤ R}) :=
        lintegral_mono' hle le_rfl
    _ = C * ∫⁻ z in {z : R3 | nrm z ≤ R}, ENNReal.ofReal (ker (z - k y)) := by
        rw [lintegral_smul_measure, smul_eq_mul]
    _ ≤ _ := mul_le_mul_right (lintegral_ker_le _ _) _

end

end MathlibExt.KhesinClosed
