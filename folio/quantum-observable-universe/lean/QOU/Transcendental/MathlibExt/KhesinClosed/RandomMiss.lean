import QOU.Transcendental.MathlibExt.KhesinClosed.RandomVertex
import QOU.Transcendental.MathlibExt.KhesinClosed.Polygon
import QOU.Transcendental.MathlibExt.KhesinClosed.LinkMeasurable

/-!
# Random segments miss a curve

A random point of a chart is not on a given piecewise `C¹` curve, the segment from a point off the
curve to a random point misses the curve (`ae_rung_miss`), and so does the segment between two
independent random points (`ae_edge_miss`).

Archimedean step: T2 the cone over a curve is a null set
-/

set_option autoImplicit false

open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}

section

variable {M : Type*} [MetricSpace M] [ChartedSpace H M] [IsManifold I ∞ M]

omit [IsManifold I ∞ M] in
/-- Almost no point of a chart is on a curve. -/
lemma ae_coo_off {k : OpenPartialHomeomorph M R3} (hk : SmoothChart I k) {c : ℝ → M}
    (hc : PiecewiseC1 I c 1) : ∀ᵐ m : R3, ∀ t ∈ Icc (0 : ℝ) 1, c t ≠ k.symm m := by
  obtain ⟨C, hC, hCd⟩ := exists_countable_mdiff hc
  let S : Set ℝ := {t | t ∈ Icc (0 : ℝ) 1 ∧ c t ∈ k.source}
  have h1 : volume {m : R3 | ∃ t ∈ S, ∃ l : ℝ, m = 0 + l • (k (c t) - 0)} = 0 :=
    volume_cone 0 (γ := fun t => k (c t)) hC fun t ht => mdifferentiableAt_iff_differentiableAt.1
      ((hk.mdiff ht.1.2).comp t (hCd t ⟨ht.1.1, ht.2⟩))
  filter_upwards [measure_eq_zero_iff_ae_notMem.1 h1] with m hm t ht h
  refine hm ⟨t, ⟨ht, by rw [h]; exact hk.symm_mem _⟩, 1, ?_⟩
  rw [h, hk.right_inv]; simp

omit [IsManifold I ∞ M] in
/-- Almost all segments from a point off a curve miss the curve. -/
lemma ae_seg_miss {k : OpenPartialHomeomorph M R3} (hk : SmoothChart I k) {c : ℝ → M}
    (hc : PiecewiseC1 I c 1) {p : R3} (hp : ∀ t ∈ Icc (0 : ℝ) 1, c t ≠ k.symm p) :
    ∀ᵐ m : R3, Apart c (cseg k p m) := by
  have h1 := ae_avoid hk hc hp hp
  filter_upwards [h1] with m hm s hs t ht h
  refine hm (t / 2) s hs (Eq.trans ?_ h.symm)
  rw [bent_of_le (by linarith [ht.2]), cseg]
  congr 3; ring

end

variable {M : Type*} [MetricSpace M] [CompactSpace M] [ChartedSpace H M] [IsManifold I ∞ M]
  [MeasurableSpace M] [BorelSpace M] {μ : ThreeForm I M} {ν : Measure M}

omit [CompactSpace M] in
/-- A property of almost all points of the chart holds for almost all random points. -/
lemma ae_coo (hI : ∀ x : M, extChartAt I x x ∈ interior (range I))
    (hμ : IsVolumeForm μ) (hν : IsVolumeMeasure μ ν) {k : OpenPartialHomeomorph M R3}
    (hk : SmoothChart I k) {ρ : ℝ} {c : ℝ≥0∞} (hc : c ≠ ⊤) {π : Measure M} (hπ : Rand ν k ρ c π)
    {Q : R3 → Prop} (hQ : ∀ᵐ z : R3, Q z) : ∀ᵐ x ∂π, Q (coo k ρ x) := by
  obtain ⟨C, -, h⟩ := map_coord_le hI hμ hν hk ρ hc
  have h1 : ∀ᵐ z ∂(π.map (coo k ρ)), Q z := by
    have h2 : π.map (coo k ρ) ≪ (volume : Measure R3) :=
      (Measure.absolutelyContinuous_of_le (h π hπ ρ le_rfl)).trans
        ((Measure.smul_absolutelyContinuous).trans Measure.absolutelyContinuous_restrict)
    exact h2.ae_le hQ
  exact ae_of_ae_map measurable_coo.aemeasurable h1

omit [CompactSpace M] in
/-- **Random rungs miss a curve.** -/
lemma ae_rung_miss (hI : ∀ x : M, extChartAt I x x ∈ interior (range I))
    (hμ : IsVolumeForm μ) (hν : IsVolumeMeasure μ ν) {k : OpenPartialHomeomorph M R3}
    (hk : SmoothChart I k) {ρ : ℝ} {c : ℝ≥0∞} (hc : c ≠ ⊤) {π : Measure M} (hπ : Rand ν k ρ c π)
    {e : ℝ → M} (he : PiecewiseC1 I e 1) {p : R3} (hp : ∀ t ∈ Icc (0 : ℝ) 1, e t ≠ k.symm p) :
    ∀ᵐ x ∂π, Apart e (cseg k p (coo k ρ x)) :=
  ae_coo hI hμ hν hk hc hπ (ae_seg_miss hk he hp)

omit [CompactSpace M] [IsManifold I ∞ M] in
lemma measurable_edge {k : OpenPartialHomeomorph M R3} (hk : SmoothChart I k) (ρ : ℝ) :
    Measurable fun p : (M × M) × ℝ => cseg k (coo k ρ p.1.1) (coo k ρ p.1.2) p.2 := by
  have h1 : Measurable fun p : (M × M) × ℝ => coo k ρ p.1.1 :=
    measurable_coo.comp (measurable_fst.comp measurable_fst)
  have h2 : Measurable fun p : (M × M) × ℝ => coo k ρ p.1.2 :=
    measurable_coo.comp (measurable_snd.comp measurable_fst)
  exact hk.smooth_symm.continuous.measurable.comp
    (h1.add (measurable_snd.smul (h2.sub h1)))

/-- **Random edges miss a curve.** -/
theorem ae_edge_miss (hI : ∀ x : M, extChartAt I x x ∈ interior (range I))
    (hμ : IsVolumeForm μ) (hν : IsVolumeMeasure μ ν) {k : OpenPartialHomeomorph M R3}
    (hk : SmoothChart I k) {ρ : ℝ} {c : ℝ≥0∞} (hc : c ≠ ⊤) {π π' : Measure M}
    [IsProbabilityMeasure π] [IsProbabilityMeasure π'] (hπ : Rand ν k ρ c π)
    (hπ' : Rand ν k ρ c π') {e : ℝ → M} (he : PiecewiseC1 I e 1) :
    ∀ᵐ v ∂(π.prod π'), Apart e (cseg k (coo k ρ v.1) (coo k ρ v.2)) := by
  have hm := measurable_edge hk ρ
  have hS : MeasurableSet {v : M × M | Apart e (cseg k (coo k ρ v.1) (coo k ρ v.2))} :=
    measurableSet_apart (X := fun _ => e) (Y := fun v : M × M =>
      cseg k (coo k ρ v.1) (coo k ρ v.2)) (fun _ _ => measurable_const)
      (fun t _ => hm.comp (measurable_id.prodMk measurable_const))
      (fun _ => continuousOn_of_piecewise he) fun v =>
        (contMDiff_cseg hk _ _).continuous.continuousOn
  refine (Measure.ae_prod_mem_iff_ae_ae_mem hS).2 ?_
  filter_upwards [ae_coo hI hμ hν hk hc hπ (ae_coo_off hk he)] with x hx
  exact ae_rung_miss hI hμ hν hk hc hπ' he hx

end

end MathlibExt.KhesinClosed
