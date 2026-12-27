import QOU.Transcendental.MathlibExt.KhesinClosed.RungMean
import QOU.Transcendental.MathlibExt.KhesinClosed.Cones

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

/-- The coordinates of a point in the ball of radius `ρ` of the chart, and `0` off the ball. -/
def coo {M : Type*} [TopologicalSpace M] (k : OpenPartialHomeomorph M R3) (ρ : ℝ) (x : M) : R3 :=
  (chartCBall k ρ).indicator k x

section

variable {M : Type*} [TopologicalSpace M] {k : OpenPartialHomeomorph M R3} {ρ : ℝ}

lemma coo_of_mem {x : M} (h : x ∈ chartCBall k ρ) : coo k ρ x = k x := indicator_of_mem h _

lemma nrm_coo (h : 0 ≤ ρ) (x : M) : nrm (coo k ρ x) ≤ ρ := by
  by_cases hx : x ∈ chartCBall k ρ
  · rw [coo_of_mem hx]; exact hx.2
  · rw [coo, indicator_of_notMem hx]
    have : nrm (0 : R3) = 0 := by simp [nrm]
    rw [this]; exact h

lemma symm_coo {x : M} (h : x ∈ chartCBall k ρ) : k.symm (coo k ρ x) = x := by
  rw [coo_of_mem h, k.left_inv h.1]

lemma measurable_coo [MeasurableSpace M] [BorelSpace M] : Measurable (coo k ρ) :=
  measurable_indicator_chart k ρ

end

/-- A measure in a ball of a chart that is at most `c` times the volume. -/
structure Rand {M : Type*} [TopologicalSpace M] [MeasurableSpace M] (ν : Measure M)
    (k : OpenPartialHomeomorph M R3) (ρ : ℝ) (c : ℝ≥0∞) (π : Measure M) : Prop where
  le : ∀ A, MeasurableSet A → π A ≤ c * ν A
  ball : ∀ᵐ x ∂π, x ∈ chartCBall k ρ

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [TopologicalSpace M] [T2Space M] [ChartedSpace H M] [IsManifold I ∞ M]
  [MeasurableSpace M] [BorelSpace M] {μ : ThreeForm I M} {ν : Measure M}

omit [T2Space M] in
/-- **The density of a random point in the chart.** -/
theorem map_coord_le (hI : ∀ x : M, extChartAt I x x ∈ interior (range I))
    (hμ : IsVolumeForm μ) (hν : IsVolumeMeasure μ ν) {k : OpenPartialHomeomorph M R3}
    (hk : SmoothChart I k) (ρ : ℝ) {c : ℝ≥0∞} (hc : c ≠ ⊤) : ∃ C : ℝ≥0∞, C ≠ ⊤ ∧
      ∀ π : Measure M, Rand ν k ρ c π → ∀ r, ρ ≤ r →
        π.map (coo k ρ) ≤ C • volume.restrict (Metric.closedBall 0 r) := by
  obtain ⟨C, hC, h⟩ := exists_density_le hI hμ hν hk ρ
  refine ⟨c * C, ENNReal.mul_ne_top hc hC, fun π hπ r hr => Measure.le_iff.2 fun A hA => ?_⟩
  rw [Measure.map_apply measurable_coo hA, Measure.smul_apply, Measure.restrict_apply hA,
    smul_eq_mul]
  have hB : MeasurableSet (A ∩ Metric.closedBall (0 : R3) r) :=
    hA.inter Metric.isClosed_closedBall.measurableSet
  have h1 := measurableSet_chart_preimage k ρ hB
  have h2 : π (coo k ρ ⁻¹' A) ≤
      π (k.source ∩ k ⁻¹' ((A ∩ Metric.closedBall (0 : R3) r) ∩ {z | nrm z ≤ ρ})) := by
    refine measure_mono_ae ?_
    filter_upwards [hπ.ball] with x hx hxA
    have h3 : coo k ρ x ∈ A := hxA
    rw [coo_of_mem hx] at h3
    refine ⟨hx.1, ⟨h3, ?_⟩, hx.2⟩
    rw [mem_closedBall_zero_iff]
    exact (norm_le_nrm _).trans (le_trans hx.2 hr)
  refine h2.trans ((hπ.le _ h1).trans ?_)
  rw [mul_assoc]
  exact mul_le_mul_left' (h _ hB) _

omit [T2Space M] in
/-- The points of a random segment, near its random end. -/
lemma map_edge_le (hI : ∀ x : M, extChartAt I x x ∈ interior (range I))
    (hμ : IsVolumeForm μ) (hν : IsVolumeMeasure μ ν) {k : OpenPartialHomeomorph M R3}
    (hk : SmoothChart I k) {ρ : ℝ} (hρ : 0 ≤ ρ) {c : ℝ≥0∞} (hc : c ≠ ⊤) : ∃ C : ℝ≥0∞, C ≠ ⊤ ∧
      ∀ π : Measure M, Rand ν k ρ c π → ∀ z₁, nrm z₁ ≤ ρ → ∀ t ∈ Icc (0 : ℝ) (1 / 2),
        π.map (fun x => cseg k (coo k ρ x) z₁ t) ≤ C • ν := by
  obtain ⟨C, hC, h⟩ := map_coord_le hI hμ hν hk ρ hc
  obtain ⟨D, hD, h2⟩ := exists_density_ge hI hμ hν hk ρ
  have hcs := hk.smooth_symm.continuous
  refine ⟨C * (ENNReal.ofReal 8 * D), by finiteness, fun π hπ z₁ hz₁ t ht =>
    Measure.le_iff.2 fun A hA => ?_⟩
  have ht1 : 1 / 2 ≤ 1 - t := by linarith [ht.2]
  have hm : Measurable fun x => cseg k (coo k ρ x) z₁ t :=
    hcs.measurable.comp (measurable_coo.add ((measurable_const.sub measurable_coo).const_smul t))
  rw [Measure.map_apply hm hA, Measure.smul_apply, smul_eq_mul]
  let φ : R3 → R3 := fun z => z + t • (z₁ - z)
  have hφ : Continuous φ := by fun_prop
  let Z : Set R3 := φ ⁻¹' (k.symm ⁻¹' A) ∩ {z | nrm z ≤ ρ}
  have hZ : MeasurableSet Z := ((hcs.comp hφ).measurable hA).inter
    (measurableSet_le continuous_nrm.measurable measurable_const)
  calc π ((fun x => cseg k (coo k ρ x) z₁ t) ⁻¹' A)
      ≤ π (coo k ρ ⁻¹' Z) := measure_mono fun x hx => ⟨hx, nrm_coo hρ x⟩
    _ = π.map (coo k ρ) Z := (Measure.map_apply measurable_coo hZ).symm
    _ ≤ C * volume Z := by
        refine (h π hπ ρ le_rfl Z).trans ?_
        rw [Measure.smul_apply, smul_eq_mul]
        exact mul_le_mul_left' (Measure.restrict_apply_le _ _) _
    _ ≤ C * (ENNReal.ofReal ((1 - t) ^ 3)⁻¹ * (D * ν A)) := by
        refine mul_le_mul_left' (le_trans ?_ (mul_le_mul_left' (h2 A hA) _)) _
        rw [← volume_homothety (by linarith) z₁]
        exact measure_mono fun z hz => ⟨hz.1, nrm_segment_le hz.2 hz₁ ⟨ht.1, by linarith [ht.2]⟩⟩
    _ ≤ C * (ENNReal.ofReal 8 * (D * ν A)) := by
        refine mul_le_mul_left' (mul_le_mul_right' (ENNReal.ofReal_le_ofReal ?_) _) _
        rw [show (8 : ℝ) = ((1 / 2 : ℝ) ^ 3)⁻¹ by norm_num]
        exact inv_anti₀ (by positivity) (pow_le_pow_left₀ (by norm_num) ht1 3)
    _ = _ := by ring

omit [T2Space M] [MeasurableSpace M] [BorelSpace M] [ChartedSpace H M] [IsManifold I ∞ M] in
lemma cseg_swap (k : OpenPartialHomeomorph M R3) (p q : R3) (t : ℝ) :
    cseg k p q t = cseg k q p (1 - t) := by
  rw [cseg, cseg]; congr 1
  ext i
  simp only [Pi.add_apply, Pi.smul_apply, Pi.sub_apply, smul_eq_mul]; ring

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
