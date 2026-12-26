import QOU.Transcendental.MathlibExt.KhesinClosed.FixedLoop

/-!
# Short segments to a fixed point

Let `u` be a map into a small chart that is spread out near the point `m`, and let `p ≠ m` be a point
of the chart. Then the segments of the chart from `u(y)` to `p` are spread out near `m`
(`offFam_rung`), and for almost every `y` they do not meet `m` (`rung_misses`).

Archimedean step: T2 volume under a homothety
-/

set_option autoImplicit false

open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal NNReal
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking
  MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M] [IsManifold I ∞ M] [CompactSpace M]
  [MeasurableSpace M] [BorelSpace M] {ν : Measure M} {Q : Type*} {m : M} {μ : ThreeForm I M}

omit [CompactSpace M] [IsManifold I ∞ M] [ChartedSpace H M] in
lemma measurable_chart_comp {k : OpenPartialHomeomorph M R3} {ρ : ℝ} {u : M → M}
    (hu : Measurable u) (hur : ∀ y, u y ∈ k.source ∧ nrm (k (u y)) ≤ ρ) :
    Measurable fun y => k (u y) := by
  have h2 : (fun x => k (u x)) = fun x => (chartCBall k ρ).indicator k (u x) := by
    funext x; exact (indicator_of_mem (show u x ∈ chartCBall k ρ from hur x) _).symm
  rw [h2]; exact (measurable_indicator_chart k ρ).comp hu

omit [IsManifold I ∞ M] [CompactSpace M] [MeasurableSpace M] [BorelSpace M] in
/-- Segments are near their end point at late times. -/
lemma cseg_near {k : OpenPartialHomeomorph M R3} (hk : SmoothChart I k) {ρ : ℝ} {z₁ : R3}
    (hz₁ : nrm z₁ ≤ ρ) {ε : ℝ} (hε : 0 < ε) : ∃ l : ℝ, 0 < l ∧ l ≤ 1 ∧ ∀ z, nrm z ≤ ρ →
      ∀ t ∈ Icc (0 : ℝ) 1, 1 - t ≤ l → dist (cseg k z z₁ t) (k.symm z₁) < ε := by
  obtain ⟨δ, hδ, h1⟩ := Metric.uniformContinuousOn_iff.1
    ((isCompact_nrm_le ρ).uniformContinuousOn_of_continuous
      hk.smooth_symm.continuous.continuousOn) ε hε
  have hρ : 0 ≤ ρ := (nrm_nonneg _).trans hz₁
  refine ⟨min 1 (δ / (2 * ρ + 1)), by positivity, min_le_left _ _, fun z hz t ht h2 => ?_⟩
  refine h1 _ (nrm_segment_le hz hz₁ ht) _ hz₁ ?_
  have h4 : z + t • (z₁ - z) - z₁ = (1 - t) • (z + -z₁) := by
    ext i
    simp only [Pi.add_apply, Pi.smul_apply, Pi.sub_apply, smul_eq_mul, Pi.neg_apply]; ring
  rw [dist_eq_norm, h4]
  refine (norm_le_nrm _).trans_lt ?_
  rw [nrm_smul, abs_of_nonneg (by linarith [ht.2])]
  have h5 := nrm_add_le z (-z₁)
  rw [nrm_neg] at h5
  have h6 := (h2.trans (min_le_right _ _))
  rw [le_div_iff₀ (by positivity)] at h6
  have h7 : (1 - t) * nrm (z + -z₁) ≤ (1 - t) * (2 * ρ) :=
    mul_le_mul_of_nonneg_left (by linarith) (by linarith [ht.2])
  rcases eq_or_lt_of_le ht.2 with h8 | h8
  · rw [h8, sub_self, zero_mul]; exact hδ
  · nlinarith

omit [ChartedSpace H M] [IsManifold I ∞ M] [CompactSpace M] [MeasurableSpace M] [BorelSpace M]
  [MetricSpace M] in
lemma cseg_self [TopologicalSpace M] (k : OpenPartialHomeomorph M R3) (p : R3) (t : ℝ) :
    cseg k p p t = k.symm p := by simp [cseg]

variable (hI : ∀ x : M, extChartAt I x x ∈ interior (range I)) (hμ : IsVolumeForm μ)
  (hν : IsVolumeMeasure μ ν) {k : OpenPartialHomeomorph M R3} (hk : SmoothChart I k) {ρ ε : ℝ}
  {x₀ p : M} (hkε : k.source ⊆ Metric.ball x₀ ε) {u : Q → M → M} (hum : ∀ q, Measurable (u q))
  (hur : ∀ q y, u q y ∈ k.source ∧ nrm (k (u q y)) ≤ ρ) {c : ℝ≥0∞} (hc0 : c ≠ ⊤)
  (hc : ∀ q, ∀ A, MeasurableSet A → A ⊆ Metric.ball m (3 * ε) → p ∉ A →
    ν {y | u q y ∈ A} ≤ c * ν A)
  (hp : p ∈ k.source ∧ nrm (k p) ≤ ρ) (hpm : p ≠ m)

include hkε in
omit [ChartedSpace H M] [IsManifold I ∞ M] [CompactSpace M] [MeasurableSpace M] [BorelSpace M] in
lemma near_of_source {x y : M} (hx : x ∈ k.source) (hy : y ∈ k.source)
    (h : dist y m < ε) : x ∈ Metric.ball m (3 * ε) := by
  have h1 := Metric.mem_ball.1 (hkε hx)
  have h2 := Metric.mem_ball'.1 (hkε hy)
  rw [Metric.mem_ball]
  linarith [dist_triangle4 x x₀ y m]

include hI hμ hν hk hkε hum hur hc0 hc hp hpm

omit [CompactSpace M] in
/-- **Segments to a point off `m`** are spread out near `m`. -/
theorem offFam_rung : OffFam ν m fun q y => cseg k (k (u q y)) (k p) := by
  have hcs := hk.smooth_symm.continuous
  have hε : 0 < ε := by
    have h := hkε hp.1
    exact dist_nonneg.trans_lt (Metric.mem_ball.1 h)
  have hku := fun q => measurable_chart_comp (hum q) (hur q)
  refine ⟨?_, fun q t _ => hcs.measurable.comp ((hku q).add
    ((measurable_const.sub (hku q)).const_smul t)), fun q y =>
      (contMDiff_cseg hk _ _).continuous.continuousOn⟩
  have hd : 0 < dist p m / 2 := half_pos (dist_pos.2 hpm)
  obtain ⟨l, hl, -, hnear⟩ := cseg_near hk hp.2 hd
  rw [k.left_inv hp.1] at hnear
  obtain ⟨C, hC, h1⟩ := exists_density_le hI hμ hν hk ρ
  obtain ⟨D, hD, h2⟩ := exists_density_ge hI hμ hν hk ρ
  refine ⟨Metric.ball m (min ε (dist p m / 2)), Metric.ball_mem_nhds m (lt_min hε hd),
    c * (C * (ENNReal.ofReal (l ^ 3)⁻¹ * D)), ENNReal.mul_ne_top hc0 (ENNReal.mul_ne_top hC
      (ENNReal.mul_ne_top ENNReal.ofReal_ne_top hD)), fun q t ht A hA hAU => ?_⟩
  rcases le_or_gt (1 - t) l with h3 | h3
  · have h4 : {y | cseg k (k (u q y)) (k p) t ∈ A} = ∅ := eq_empty_iff_forall_notMem.2
      fun y hy => by
        have h5 := Metric.mem_ball.1 (hAU hy)
        have h6 := hnear _ (hur q y).2 t ht h3
        rw [dist_comm] at h6
        linarith [dist_triangle p (cseg k (k (u q y)) (k p) t) m,
          h5.trans_le (min_le_right _ _)]
    rw [h4, measure_empty]; exact zero_le _
  · let φ : R3 → R3 := fun z => z + t • (k p - z)
    have hφ : Continuous φ := by fun_prop
    let Z : Set R3 := φ ⁻¹' (k.symm ⁻¹' A) ∩ {z | nrm z ≤ ρ}
    have hZ : MeasurableSet Z := ((hcs.comp hφ).measurable hA).inter
      (measurableSet_le continuous_nrm.measurable measurable_const)
    have hZm := ((measurableSet_chart_preimage k ρ hZ).inter
      (Metric.isOpen_ball (x := m) (ε := 3 * ε)).measurableSet).diff (measurableSet_singleton p)
    have hpA : p ∉ A := fun h => by
      have h5 := (Metric.mem_ball.1 (hAU h)).trans_le (min_le_right _ _)
      linarith
    calc ν {x | cseg k (k (u q x)) (k p) t ∈ A}
        ≤ ν {x | u q x ∈ (k.source ∩ k ⁻¹' (Z ∩ {z | nrm z ≤ ρ}) ∩
            Metric.ball m (3 * ε)) \ {p}} :=
          measure_mono fun x hx => ⟨⟨⟨(hur q x).1, ⟨hx, (hur q x).2⟩, (hur q x).2⟩,
            near_of_source hkε (hur q x).1 (hk.symm_mem _)
              ((Metric.mem_ball.1 (hAU hx)).trans_le (min_le_left _ _))⟩, fun h => hpA (by
                have hx' : cseg k (k (u q x)) (k p) t ∈ A := hx
                rwa [mem_singleton_iff.1 h, cseg_self, k.left_inv hp.1] at hx')⟩
      _ ≤ c * (C * volume Z) := (hc q _ hZm (diff_subset.trans inter_subset_right)
            fun h => h.2 rfl).trans (mul_le_mul_left' ((measure_mono
              (diff_subset.trans inter_subset_left)).trans (h1 Z hZ)) _)
      _ ≤ c * (C * (ENNReal.ofReal ((1 - t) ^ 3)⁻¹ * (D * ν A))) := by
          refine mul_le_mul_left' (mul_le_mul_left' ?_ _) _
          refine le_trans ?_ (mul_le_mul_left' (h2 A hA) _)
          rw [← volume_homothety (by linarith) (k p)]
          exact measure_mono fun z hz => ⟨hz.1, nrm_segment_le hz.2 hp.2 ht⟩
      _ ≤ c * (C * (ENNReal.ofReal (l ^ 3)⁻¹ * (D * ν A))) := by
          refine mul_le_mul_left' (mul_le_mul_left' (mul_le_mul_right' ?_ _) _) _
          refine ENNReal.ofReal_le_ofReal (inv_anti₀ (by positivity) ?_)
          exact pow_le_pow_left₀ hl.le h3.le 3
      _ = _ := by ring

omit hum hc0 in
/-- **Almost no segment meets `m`.** -/
theorem rung_misses (q : Q) : ∀ᵐ y ∂ν, ∀ t ∈ Icc (0 : ℝ) 1, cseg k (k (u q y)) (k p) t ≠ m := by
  have hε : 0 < ε := dist_nonneg.trans_lt (Metric.mem_ball.1 (hkε hp.1))
  have hp' : ∀ t ∈ Icc (0 : ℝ) 1, (fun _ : ℝ => m) t ≠ k.symm (k p) := fun t _ => by
    rw [k.left_inv hp.1]; exact hpm.symm
  have h1 := ae_avoid (p := k p) (q := k p) hk (piecewiseC1_const m) hp' hp'
  obtain ⟨C, hC, h2⟩ := exists_density_le hI hμ hν hk ρ
  let N : Set R3 := {z | ¬ ∀ s, ∀ t ∈ Icc (0 : ℝ) 1, k.symm (bent (k p) z (k p) s) ≠ m}
  let T := toMeasurable volume N
  have hT : volume T = 0 := (measure_toMeasurable N).trans h1
  have hT' : MeasurableSet T := measurableSet_toMeasurable _ _
  have hZm := ((measurableSet_chart_preimage k ρ hT').inter
    (Metric.isOpen_ball (x := m) (ε := 3 * ε)).measurableSet).diff (measurableSet_singleton p)
  have h3 := (hc q _ hZm (diff_subset.trans inter_subset_right) fun h => h.2 rfl).trans
    (mul_le_mul_left' ((measure_mono (diff_subset.trans inter_subset_left)).trans (h2 T hT')) _)
  rw [hT, mul_zero, mul_zero, nonpos_iff_eq_zero] at h3
  filter_upwards [measure_eq_zero_iff_ae_notMem.1 h3] with y hy s hs h
  have h5 : m ∈ k.source := h ▸ hk.symm_mem _
  refine hy ⟨⟨⟨(hur q y).1, subset_toMeasurable _ _ fun h4 => ?_, (hur q y).2⟩,
    near_of_source hkε (hur q y).1 h5 (by rw [dist_self]; exact hε)⟩, fun h6 => hpm (by
      rwa [mem_singleton_iff.1 h6, cseg_self, k.left_inv hp.1] at h)⟩
  refine h4 ((1 - s) / 2) 0 ⟨le_rfl, zero_le_one⟩ (Eq.trans ?_ h)
  rw [bent_of_le (by linarith [hs.1]), cseg]
  congr 1
  ext i
  simp only [Pi.add_apply, Pi.smul_apply, Pi.sub_apply, smul_eq_mul]; ring

end

end MathlibExt.KhesinClosed
