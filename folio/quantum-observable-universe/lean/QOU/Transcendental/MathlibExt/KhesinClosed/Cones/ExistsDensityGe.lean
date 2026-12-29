import QOU.Transcendental.MathlibExt.KhesinClosed.Cones.SpeedCseg

/-!
# Cones over spread points: `exists_density_ge`

One step towards `fam_cone`; see `Cones.lean`.

Archimedean step: T2 exists_density_ge
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal NNReal
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}

section

variable {M : Type*} [TopologicalSpace M] [ChartedSpace H M]
variable [IsManifold I ∞ M] [MeasurableSpace M] [BorelSpace M] {μ : ThreeForm I M} {ν : Measure M}

/-- In a ball of a smooth chart, Lebesgue measure is at most a constant times `ν`. -/
theorem exists_density_ge (hI : ∀ x : M, extChartAt I x x ∈ interior (range I))
    (hμ : IsVolumeForm μ) (hν : IsVolumeMeasure μ ν) {k : OpenPartialHomeomorph M R3}
    (hk : SmoothChart I k) (R : ℝ) : ∃ C : ℝ≥0∞, C ≠ ⊤ ∧ ∀ A : Set M, MeasurableSet A →
      volume (k.symm ⁻¹' A ∩ {z | nrm z ≤ R}) ≤ C * ν A := by
  obtain ⟨D, hD, hDi⟩ := volume_image_le'
  refine (isCompact_nrm_le R).induction_on (p := fun S => ∃ C : ℝ≥0∞, C ≠ ⊤ ∧ ∀ A : Set M,
    MeasurableSet A → volume (k.symm ⁻¹' A ∩ S) ≤ C * ν A) ⟨0, by simp, by simp⟩ ?_ ?_ ?_
  · rintro s t hst ⟨C, hC, h⟩
    exact ⟨C, hC, fun A hA => (measure_mono (inter_subset_inter_right _ hst)).trans (h A hA)⟩
  · rintro s t ⟨C, hC, h⟩ ⟨D, hD, h'⟩
    refine ⟨C + D, ENNReal.add_ne_top.2 ⟨hC, hD⟩, fun A hA => ?_⟩
    rw [inter_union_distrib_left, add_mul]
    exact (measure_union_le _ _).trans (add_le_add (h A hA) (h' A hA))
  · intro z₀ _
    haveI : IsManifold I 1 M := IsManifold.of_le (n := ∞) (one_le_two.trans two_le_infty)
    let x₀ := k.symm z₀
    let e := extChartAt I x₀
    have ht : e.target ∈ 𝓝 (e x₀) := target_mem_nhds (hI x₀)
    have hs : e.source ∈ 𝓝 x₀ := extChartAt_source_mem_nhds (I := I) x₀
    have hx : k (e.symm (e x₀)) = z₀ := by
      rw [e.left_inv (mem_of_mem_nhds hs)]; exact hk.right_inv z₀
    -- the change of charts from the extended chart
    have hsymm : ContMDiffAt 𝓘(ℝ, KhesinCorrected.E3) I 1 e.symm (e x₀) :=
      (contMDiffOn_extChartAt_symm x₀).contMDiffAt ht
    have hks : e.symm (e x₀) ∈ k.source := by
      rw [e.left_inv (mem_of_mem_nhds hs)]; exact hk.symm_mem z₀
    have hf : ContDiffAt ℝ 1 (fun u => k (e.symm u)) (e x₀) :=
      contMDiffAt_iff_contDiffAt.1 ((hk.smooth.contMDiffAt (k.open_source.mem_nhds hks)).comp _
        hsymm)
    obtain ⟨L, t, ht', hL⟩ := hf.exists_lipschitzOnWith
    obtain ⟨r, hr, hrt⟩ := Metric.nhds_basis_closedBall.mem_iff.1 (inter_mem ht ht')
    obtain ⟨C, hC, hcmp⟩ := exists_comparable hμ hν (isCompact_closedBall (e x₀) r)
      (hrt.trans inter_subset_left)
    have hcont : ContinuousAt (fun z => e (k.symm z)) z₀ :=
      ContinuousAt.comp (g := e) (f := k.symm) (continuousAt_extChartAt (I := I) x₀)
        hk.smooth_symm.continuous.continuousAt
    let U : Set R3 := {z | k.symm z ∈ e.source ∧ e (k.symm z) ∈ Metric.closedBall (e x₀) r}
    have hU : U ∈ 𝓝 z₀ := (hk.smooth_symm.continuous.continuousAt.eventually hs).and
      (hcont.eventually (Metric.closedBall_mem_nhds (e x₀) hr))
    refine ⟨U, mem_nhdsWithin_of_mem_nhds hU, D * (L : ℝ≥0∞) ^ 3 * C,
      ENNReal.mul_ne_top (ENNReal.mul_ne_top hD (by simp)) hC, fun A hA => ?_⟩
    let S := Metric.closedBall (e x₀) r
    let B : Set KhesinCorrected.E3 := S ∩ e.symm ⁻¹' A
    have hB : MeasurableSet B := by
      have h1 : Measurable (S.restrict e.symm) := (((contMDiffOn_extChartAt_symm (n := 1)
        x₀).continuousOn).mono (hrt.trans inter_subset_left)).restrict.measurable
      have h2 := (MeasurableEmbedding.subtype_coe
        Metric.isClosed_closedBall.measurableSet).measurableSet_image.2 (h1 hA)
      convert h2 using 1
      ext u
      simp only [B, S, mem_inter_iff, mem_preimage, mem_image, Subtype.exists, restrict_apply]
      constructor
      · rintro ⟨a, b⟩; exact ⟨u, a, b, rfl⟩
      · rintro ⟨w, a, b, rfl⟩; exact ⟨a, b⟩
    calc volume (k.symm ⁻¹' A ∩ U) ≤ volume ((fun u => k (e.symm u)) '' B) := by
          refine measure_mono fun z hz => ⟨e (k.symm z), ⟨hz.2.2, ?_⟩, ?_⟩
          · rw [mem_preimage, e.left_inv hz.2.1]; exact hz.1
          · beta_reduce; rw [e.left_inv hz.2.1, hk.right_inv]
      _ ≤ D * (L : ℝ≥0∞) ^ 3 * volume B :=
          hDi _ _ _ (hL.mono fun u hu => (hrt hu.1).2)
      _ ≤ D * (L : ℝ≥0∞) ^ 3 * (C * ν A) := by
          refine mul_le_mul_right ((hcmp B inter_subset_left hB).2.trans ?_) _
          refine mul_le_mul_right (measure_mono fun x hx => ?_) _
          have := hx.2.2
          rwa [mem_preimage, e.left_inv hx.1] at this
      _ = _ := (mul_assoc _ _ _).symm

end

end

end MathlibExt.KhesinClosed
