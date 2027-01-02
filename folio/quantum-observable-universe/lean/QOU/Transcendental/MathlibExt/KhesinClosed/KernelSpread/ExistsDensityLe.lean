import QOU.Transcendental.MathlibExt.KhesinClosed.KernelSpread.VolumeImageLePrime

/-!
# The kernel `1/r²` against a spread measure: `exists_density_le`

One step towards `absGauss_cseg_le`; see `KernelSpread.lean`.

Archimedean step: T2 exists_density_le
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

/-- The closed ball of a chart. -/
def chartCBall (k : OpenPartialHomeomorph M R3) (R : ℝ) : Set M := k.source ∩ k ⁻¹' {z | nrm z ≤ R}

omit [T2Space M] in
/-- In a ball of a smooth chart, `ν` is at most a constant times Lebesgue measure. -/
theorem exists_density_le (hI : ∀ x : M, extChartAt I x x ∈ interior (range I))
    (hμ : IsVolumeForm μ) (hν : IsVolumeMeasure μ ν) {k : OpenPartialHomeomorph M R3}
    (hk : SmoothChart I k) (R : ℝ) : ∃ C : ℝ≥0∞, C ≠ ⊤ ∧ ∀ A : Set R3, MeasurableSet A →
      ν (k.source ∩ k ⁻¹' (A ∩ {z | nrm z ≤ R})) ≤ C * volume A := by
  have hK : IsCompact {z : R3 | nrm z ≤ R} := by
    refine Metric.isCompact_of_isClosed_isBounded
      (isClosed_le continuous_nrm continuous_const) ?_
    exact (Metric.isBounded_closedBall (x := (0 : R3)) (r := R)).subset fun z hz =>
      mem_closedBall_zero_iff.2 ((norm_le_nrm z).trans hz)
  refine hK.induction_on (p := fun S => ∃ C : ℝ≥0∞, C ≠ ⊤ ∧ ∀ A : Set R3, MeasurableSet A →
    ν (k.source ∩ k ⁻¹' (A ∩ S)) ≤ C * volume A) ⟨0, by simp, by simp⟩ ?_ ?_ ?_
  · rintro s t hst ⟨C, hC, h⟩
    refine ⟨C, hC, fun A hA => (measure_mono ?_).trans (h A hA)⟩
    exact inter_subset_inter_right _ (preimage_mono (inter_subset_inter_right _ hst))
  · rintro s t ⟨C, hC, h⟩ ⟨D, hD, h'⟩
    refine ⟨C + D, ENNReal.add_ne_top.2 ⟨hC, hD⟩, fun A hA => ?_⟩
    rw [inter_union_distrib_left, preimage_union, inter_union_distrib_left, add_mul]
    exact (measure_union_le _ _).trans (add_le_add (h A hA) (h' A hA))
  · intro z₀ _
    haveI : IsManifold I 1 M := IsManifold.of_le (n := ∞) (one_le_two.trans two_le_infty)
    let x₀ := k.symm z₀
    let e := extChartAt I x₀
    have ht : e.target ∈ 𝓝 (e x₀) := target_mem_nhds (hI x₀)
    have hs : e.source ∈ 𝓝 x₀ := extChartAt_source_mem_nhds (I := I) x₀
    obtain ⟨r, hr, hrt⟩ := Metric.nhds_basis_closedBall.mem_iff.1 ht
    obtain ⟨C, hC, hcmp⟩ := exists_comparable hμ hν (isCompact_closedBall (e x₀) r) hrt
    have he : ContMDiffAt I 𝓘(ℝ, KhesinCorrected.E3) 1 e x₀ := contMDiffAt_extChartAt (I := I)
    have hf : ContDiffAt ℝ 1 (fun z => e (k.symm z)) z₀ :=
      contMDiffAt_iff_contDiffAt.1 (he.comp z₀ hk.smooth_symm.contMDiffAt)
    obtain ⟨L, t, ht', hL⟩ := hf.exists_lipschitzOnWith
    have h1 := hk.smooth_symm.continuous.continuousAt.eventually hs
    have h2 := hf.continuousAt.eventually (Metric.closedBall_mem_nhds (e x₀) hr)
    let U : Set R3 := t ∩ {z | k.symm z ∈ e.source ∧ e (k.symm z) ∈ Metric.closedBall (e x₀) r}
    have hU : U ∈ 𝓝 z₀ := inter_mem ht' (h1.and h2)
    refine ⟨U, mem_nhdsWithin_of_mem_nhds hU, C * (L : ℝ≥0∞) ^ 3,
      ENNReal.mul_ne_top hC (by simp), fun A hA => ?_⟩
    let h := fun z => e (k.symm z)
    let B := toMeasurable volume (h '' (A ∩ U)) ∩ Metric.closedBall (e x₀) r
    have hB : MeasurableSet B :=
      (measurableSet_toMeasurable _ _).inter Metric.isClosed_closedBall.measurableSet
    calc ν (k.source ∩ k ⁻¹' (A ∩ U)) ≤ ν (e.source ∩ e ⁻¹' B) := by
          refine measure_mono fun x hx => ?_
          have h3 : k.symm (k x) = x := k.left_inv hx.1
          have h4 := hx.2.2.2
          have h5 : h (k x) = e x := by simp only [h, h3]
          refine ⟨h3 ▸ h4.1, subset_toMeasurable _ _ ⟨k x, hx.2, h5⟩, ?_⟩
          rw [← h3]; exact h4.2
      _ ≤ C * volume B := (hcmp B inter_subset_right hB).1
      _ ≤ C * volume (h '' (A ∩ U)) := by
          rw [← measure_toMeasurable (h '' (A ∩ U))]
          exact mul_le_mul_right (measure_mono inter_subset_left) _
      _ ≤ C * ((L : ℝ≥0∞) ^ 3 * volume A) := by
          refine mul_le_mul_right ((volume_image_le (hL.mono fun z hz => hz.2.1)).trans ?_) _
          exact mul_le_mul_right (measure_mono inter_subset_left) _
      _ = _ := (mul_assoc _ _ _).symm

end

end MathlibExt.KhesinClosed
