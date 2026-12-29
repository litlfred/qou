import QOU.Transcendental.MathlibExt.KhesinClosed.RandomVertex.CsegSwap

/-!
# Random points of a chart

Let `π` be a measure on the ball of a smooth chart that is at most a constant times the volume. In
the coordinates of the chart it has a bounded density (`map_coord_le`). The points of the segment
between two independent random points have a bounded density, uniformly in the time, so the mean of
the kernel `1/r²` along such a segment is bounded (`mean_kap_edge`).

Archimedean step: T1 a homothety scales volumes
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [TopologicalSpace M] [T2Space M] [ChartedSpace H M] [IsManifold I ∞ M]
  [MeasurableSpace M] [BorelSpace M] {μ : ThreeForm I M} {ν : Measure M}

omit [T2Space M] in
/-- **The mean of the kernel along a segment with random ends.** -/
theorem mean_kap_edge (hI : ∀ x : M, extChartAt I x x ∈ interior (range I))
    (hμ : IsVolumeForm μ) (hν : IsVolumeMeasure μ ν) {l : OpenPartialHomeomorph M R3}
    (hl : SmoothChart I l) {ρ : ℝ} (hρ : 0 ≤ ρ) {c : ℝ≥0∞} (hc : c ≠ ⊤)
    {k : OpenPartialHomeomorph M R3} (hk : SmoothChart I k) (R : ℝ) : ∃ D : ℝ≥0∞, D ≠ ⊤ ∧
      ∀ π π' : Measure M, IsProbabilityMeasure π → IsProbabilityMeasure π' →
        Rand ν l ρ c π → Rand ν l ρ c π' → ∀ p : M, ∀ t ∈ Icc (0 : ℝ) 1,
          ∫⁻ v, kap k R (cseg l (coo l ρ v.1) (coo l ρ v.2) t) p ∂(π.prod π') ≤ D := by
  obtain ⟨C, hC, h⟩ := map_edge_le hI hμ hν hl hρ hc
  obtain ⟨D, hD, h2⟩ := exists_kap_le hI hμ hν hk R
  have hkm : ∀ p, Measurable fun x => kap k R x p := fun p =>
    (measurable_kap k R).comp (measurable_id.prodMk measurable_const)
  have hcs := hl.smooth_symm.continuous
  have hm : ∀ (t : ℝ), Measurable fun v : M × M => cseg l (coo l ρ v.1) (coo l ρ v.2) t :=
    fun t => hcs.measurable.comp ((measurable_coo.comp measurable_fst).add
      (((measurable_coo.comp measurable_snd).sub (measurable_coo.comp measurable_fst)).const_smul
          t))
  have hone : ∀ π : Measure M, Rand ν l ρ c π → ∀ z₁, nrm z₁ ≤ ρ → ∀ t ∈ Icc (0 : ℝ) (1 / 2),
      ∀ p, ∫⁻ x, kap k R (cseg l (coo l ρ x) z₁ t) p ∂π ≤ C * D := fun π hπ z₁ hz t ht p => by
    have hm1 : Measurable fun x => cseg l (coo l ρ x) z₁ t :=
      hcs.measurable.comp (measurable_coo.add ((measurable_const.sub measurable_coo).const_smul t))
    calc _ = ∫⁻ x, kap k R x p ∂(π.map fun x => cseg l (coo l ρ x) z₁ t) :=
          (lintegral_map (hkm p) hm1).symm
      _ ≤ ∫⁻ x, kap k R x p ∂(C • ν) := lintegral_mono' (h π hπ z₁ hz t ht) le_rfl
      _ = C * ∫⁻ x, kap k R x p ∂ν := by rw [lintegral_smul_measure, smul_eq_mul]
      _ ≤ _ := mul_le_mul_left' (h2 p) _
  refine ⟨C * D, ENNReal.mul_ne_top hC hD, fun π π' _ _ hπ hπ' p t ht => ?_⟩
  have hm2 : Measurable fun v : M × M => kap k R (cseg l (coo l ρ v.1) (coo l ρ v.2) t) p :=
    (hkm p).comp (hm t)
  rcases le_or_gt t (1 / 2) with h3 | h3
  · rw [lintegral_prod_symm' _ hm2]
    refine (lintegral_mono fun y => hone π hπ _ (nrm_coo hρ y) t ⟨ht.1, h3⟩ p).trans ?_
    simp
  · rw [lintegral_prod _ hm2.aemeasurable]
    refine (lintegral_mono fun x => ?_).trans (b := ∫⁻ _, C * D ∂π) (by simp)
    simp_rw [cseg_swap l (coo l ρ x)]
    exact hone π' hπ' _ (nrm_coo hρ x) (1 - t) ⟨by linarith [ht.2], by linarith⟩ p

end

end MathlibExt.KhesinClosed
