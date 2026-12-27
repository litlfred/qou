import QOU.Transcendental.MathlibExt.KhesinClosed.Families

/-!
# Cones over spread points

The segments of a chart from the points `u p x` to a fixed point `m`, for maps `u p` that spread the
measure by at most a constant, are a family that is spread out off `m` (`fam_cone`).

Archimedean step: T2 a homothety with ratio `r` multiplies volumes by `r³`
-/

set_option autoImplicit false

open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal NNReal
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

lemma nrm_add_le (x y : R3) : nrm (x + y) ≤ nrm x + nrm y := by
  unfold nrm; rw [WithLp.toLp_add]; exact norm_add_le _ _

lemma isCompact_nrm_le (R : ℝ) : IsCompact {z : R3 | nrm z ≤ R} := by
  refine Metric.isCompact_of_isClosed_isBounded
    (isClosed_le continuous_nrm continuous_const) ?_
  exact (Metric.isBounded_closedBall (x := (0 : R3)) (r := R)).subset fun z hz =>
    mem_closedBall_zero_iff.2 ((norm_le_nrm z).trans hz)

/-- A point of a segment is in every ball that contains the end points. -/
lemma nrm_segment_le {p q : R3} {R t : ℝ} (hp : nrm p ≤ R) (hq : nrm q ≤ R)
    (ht : t ∈ Icc (0 : ℝ) 1) : nrm (p + t • (q - p)) ≤ R := by
  have h1 : p + t • (q - p) = (1 - t) • p + t • q := by
    ext i; simp only [Pi.add_apply, Pi.smul_apply, Pi.sub_apply, smul_eq_mul]; ring
  rw [h1]
  refine (nrm_add_le _ _).trans ?_
  rw [nrm_smul, nrm_smul, abs_of_nonneg ht.1, abs_of_nonneg (by linarith [ht.2])]
  nlinarith [ht.1, ht.2]

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}

section

variable {M : Type*} [TopologicalSpace M] [ChartedSpace H M]

lemma contMDiff_cseg {k : OpenPartialHomeomorph M R3} (hk : SmoothChart I k) (p q : R3) :
    ContMDiff 𝓘(ℝ, ℝ) I 1 (cseg k p q) := by
  have h1 : ContDiff ℝ 1 fun t : ℝ => p + t • (q - p) := by fun_prop
  exact hk.smooth_symm.comp h1.contMDiff

lemma piecewiseC1_cseg {k : OpenPartialHomeomorph M R3} (hk : SmoothChart I k) (p q : R3) :
    PiecewiseC1 I (cseg k p q) 1 := ⟨∅, fun _ _ _ _ _ _ => (contMDiff_cseg hk p q).contMDiffOn⟩

/-- The velocity of a segment of a chart. -/
lemma vel_cseg {k : OpenPartialHomeomorph M R3} (hk : SmoothChart I k) (p q : R3) (t : ℝ) :
    vel (I := I) (cseg k p q) t =
      mfderiv 𝓘(ℝ, R3) I k.symm (p + t • (q - p)) (q - p) := by
  have h1 : HasFDerivAt (fun t : ℝ => p + t • (q - p)) ((1 : ℝ →L[ℝ] ℝ).smulRight (q - p)) t := by
    simpa using (((hasDerivAt_id t).smul_const (q - p)).const_add p).hasFDerivAt
  have h2 := (hk.mdiff_symm (p + t • (q - p))).hasMFDerivAt.comp t h1.hasMFDerivAt
  unfold vel
  change mfderiv 𝓘(ℝ, ℝ) I (k.symm ∘ fun t => p + t • (q - p)) t (1 : ℝ) = _
  rw [h2.mfderiv]
  change mfderiv 𝓘(ℝ, R3) I k.symm (p + t • (q - p)) ((1 : ℝ) • (q - p)) = _
  rw [one_smul]

/-- The speed of the segments of a ball of a chart is bounded in every gauge. -/
lemma speed_cseg {ℓ : Gauge I M} (hℓ : IsGauge ℓ) {k : OpenPartialHomeomorph M R3}
    (hk : SmoothChart I k) (R : ℝ) : ∃ C : ℝ, 0 ≤ C ∧ ∀ p q : R3, nrm p ≤ R → nrm q ≤ R →
      ∀ t ∈ Icc (0 : ℝ) 1, ℓ (cseg k p q t) (vel (cseg k p q) t) ≤ C := by
  obtain ⟨C, hC, h⟩ := hℓ.on_ball hk R
  refine ⟨C * (2 * |R|), by positivity, fun p q hp hq t ht => ?_⟩
  rw [vel_cseg hk]
  refine (h _ (nrm_segment_le hp hq ht) _).trans (mul_le_mul_of_nonneg_left ?_ hC)
  have h1 := nrm_add_le q (-p)
  rw [nrm_neg, ← sub_eq_add_neg] at h1
  linarith [le_abs_self R]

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
          refine mul_le_mul_left' ((hcmp B inter_subset_left hB).2.trans ?_) _
          refine mul_le_mul_left' (measure_mono fun x hx => ?_) _
          have := hx.2.2
          rwa [mem_preimage, e.left_inv hx.1] at this
      _ = _ := (mul_assoc _ _ _).symm

omit [ChartedSpace H M] [IsManifold I ∞ M] in
lemma measurable_indicator_chart (k : OpenPartialHomeomorph M R3) (r : ℝ) :
    Measurable ((chartCBall k r).indicator k) := by
  refine measurable_of_restrict_of_restrict_compl (measurableSet_chartCBall k r) ?_ ?_
  · have h3 : (chartCBall k r).restrict ((chartCBall k r).indicator k) =
        (chartCBall k r).restrict k := funext fun x => indicator_of_mem x.2 _
    rw [h3]
    exact (k.continuousOn.mono inter_subset_left).restrict.measurable
  · have h3 : (chartCBall k r)ᶜ.restrict ((chartCBall k r).indicator k) = fun _ => 0 :=
      funext fun x => indicator_of_notMem x.2 _
    rw [h3]
    exact measurable_const

omit [ChartedSpace H M] [IsManifold I ∞ M] in
lemma measurableSet_chart_preimage (k : OpenPartialHomeomorph M R3) (r : ℝ) {N : Set R3}
    (hN : MeasurableSet N) : MeasurableSet (k.source ∩ k ⁻¹' (N ∩ {z | nrm z ≤ r})) := by
  have h1 := (measurableSet_chartCBall k r)
  have h2 := h1.inter (measurable_indicator_chart k r hN)
  convert h2 using 1
  ext x
  constructor
  · rintro ⟨a, b, d⟩
    have h3 : x ∈ chartCBall k r := ⟨a, d⟩
    exact ⟨h3, by rw [mem_preimage, indicator_of_mem h3]; exact b⟩
  · rintro ⟨h3, b⟩
    rw [mem_preimage, indicator_of_mem h3] at b
    exact ⟨h3.1, b, h3.2⟩

/-- A property of almost all points of `ℝ³` holds for almost all points of a map that spreads the
measure. -/
lemma ae_of_volume (hI : ∀ x : M, extChartAt I x x ∈ interior (range I))
    (hμ : IsVolumeForm μ) (hν : IsVolumeMeasure μ ν) {k : OpenPartialHomeomorph M R3}
    (hk : SmoothChart I k) {r : ℝ} {u : M → M}
    (hur : ∀ x, u x ∈ k.source ∧ nrm (k (u x)) ≤ r) {c : ℝ≥0∞}
    (hc : ∀ A, MeasurableSet A → ν {x | u x ∈ A} ≤ c * ν A) {Q : R3 → Prop} (hQ : ∀ᵐ z : R3, Q z) :
    ∀ᵐ x ∂ν, Q (k (u x)) := by
  obtain ⟨C, hC, h⟩ := exists_density_le hI hμ hν hk r
  let N : Set R3 := toMeasurable volume {z | ¬ Q z}
  have hN : MeasurableSet N := measurableSet_toMeasurable _ _
  have hN0 : volume N = 0 := by rw [measure_toMeasurable]; exact hQ
  have hm := measurableSet_chart_preimage k r hN
  refine measure_mono_null (t := {x | u x ∈ k.source ∩ k ⁻¹' (N ∩ {z | nrm z ≤ r})}) (fun x hx =>
    ⟨(hur x).1, subset_toMeasurable _ _ hx, (hur x).2⟩) (le_antisymm ?_ (zero_le _))
  refine (hc _ hm).trans ?_
  have h4 := h N hN
  rw [hN0, mul_zero] at h4
  rw [le_antisymm h4 (zero_le _), mul_zero]

/-- A homothety pulls back volumes by the third power of its ratio. -/
lemma volume_homothety {t : ℝ} (ht : 0 < 1 - t) (z₁ : R3) (T : Set R3) :
    volume ((fun z : R3 => z + t • (z₁ - z)) ⁻¹' T) = ENNReal.ofReal ((1 - t) ^ 3)⁻¹ * volume
        T := by
  have h1 : (fun z : R3 => z + t • (z₁ - z)) = (fun z => z + t • z₁) ∘ fun z => (1 - t) • z := by
    funext z; ext i
    simp only [Pi.add_apply, Pi.smul_apply, Pi.sub_apply, smul_eq_mul, Function.comp_apply]; ring
  rw [h1, preimage_comp, Measure.addHaar_preimage_smul _ ht.ne', measure_preimage_add_right]
  congr 2
  rw [Module.finrank_fin_fun, abs_of_pos (by positivity)]

end

section

variable {M : Type*} [MetricSpace M] [ChartedSpace H M] [IsManifold I ∞ M] [MeasurableSpace M]
  [BorelSpace M] {μ : ThreeForm I M} {ν : Measure M} {P : Type*}

/-- **The segments to a point of a chart.** -/
theorem fam_cone (hI : ∀ x : M, extChartAt I x x ∈ interior (range I))
    (hμ : IsVolumeForm μ) (hν : IsVolumeMeasure μ ν) {k : OpenPartialHomeomorph M R3}
    (hk : SmoothChart I k) {r : ℝ} {u : P → M → M} (hum : ∀ p, Measurable (u p))
    (hur : ∀ p x, u p x ∈ k.source ∧ nrm (k (u p x)) ≤ r) {c : ℝ≥0∞} (hc0 : c ≠ ⊤)
    (hc : ∀ p, ∀ A, MeasurableSet A → ν {x | u p x ∈ A} ≤ c * ν A) (z₁ : R3) :
    Fam I ν (k.symm z₁) fun p x => cseg k (k (u p x)) z₁ := by
  let R := max r (nrm z₁)
  have hR : ∀ p x, nrm (k (u p x)) ≤ R := fun p x => (hur p x).2.trans (le_max_left _ _)
  have hku : ∀ p, Measurable fun x => k (u p x) := fun p => by
    have h2 : (fun x => k (u p x)) = fun x => (chartCBall k r).indicator k (u p x) := by
      funext x; exact (indicator_of_mem (show u p x ∈ chartCBall k r from hur p x) _).symm
    rw [h2]; exact (measurable_indicator_chart k r).comp (hum p)
  have hcs := hk.smooth_symm.continuous
  refine ⟨fun p x => piecewiseC1_cseg hk _ _, fun p t _ => ?_, fun U hU => ?_, fun p e he hem => ?_,
    fun ℓ hℓ => ?_, fun ε hε => ?_⟩
  · exact hcs.measurable.comp ((hku p).add ((measurable_const.sub (hku p)).const_smul t))
  · obtain ⟨δ, hδ, hδU⟩ := Metric.mem_nhds_iff.1 (hcs.continuousAt.preimage_mem_nhds hU)
    let l := min (1 / 2) (δ / (2 * (2 * R + 1)))
    have hR0 : 0 ≤ R := (nrm_nonneg _).trans (le_max_right _ _)
    have hl : 0 < l := lt_min (by norm_num) (by positivity)
    obtain ⟨C, hC, h1⟩ := exists_density_le hI hμ hν hk r
    obtain ⟨D, hD, h2⟩ := exists_density_ge hI hμ hν hk R
    refine ⟨c * (C * (ENNReal.ofReal (l ^ 3)⁻¹ * D)), ENNReal.mul_ne_top hc0 (ENNReal.mul_ne_top hC
      (ENNReal.mul_ne_top ENNReal.ofReal_ne_top hD)), fun p t ht => ?_⟩
    rcases le_or_gt (1 - t) l with h3 | h3
    · left
      intro x
      refine hδU (mem_ball_iff_norm.2 ?_)
      have h4 : k (u p x) + t • (z₁ - k (u p x)) - z₁ = (1 - t) • (k (u p x) + -z₁) := by
        ext i
        simp only [Pi.add_apply, Pi.smul_apply, Pi.sub_apply, smul_eq_mul, Pi.neg_apply]; ring
      rw [h4]
      refine (norm_le_nrm _).trans_lt ?_
      rw [nrm_smul, abs_of_nonneg (by linarith [ht.2])]
      have h5 := nrm_add_le (k (u p x)) (-z₁)
      rw [nrm_neg] at h5
      have h6 : nrm (k (u p x) + -z₁) ≤ 2 * R := by linarith [hR p x, le_max_right r (nrm z₁)]
      have h7 : l * (2 * R) < δ := by
        have h8 : l * (2 * (2 * R + 1)) ≤ δ := by
          have := min_le_right (1 / 2) (δ / (2 * (2 * R + 1)))
          rwa [le_div_iff₀ (by positivity)] at this
        nlinarith
      exact (mul_le_mul h3 h6 (nrm_nonneg _) hl.le).trans_lt h7
    · right
      intro A hA
      let φ : R3 → R3 := fun z => z + t • (z₁ - z)
      have hφ : Continuous φ := by fun_prop
      let Z : Set R3 := φ ⁻¹' (k.symm ⁻¹' A) ∩ {z | nrm z ≤ r}
      have hZ : MeasurableSet Z := ((hcs.comp hφ).measurable hA).inter
        (measurableSet_le continuous_nrm.measurable measurable_const)
      have hZm := measurableSet_chart_preimage k r hZ
      calc ν {x | cseg k (k (u p x)) z₁ t ∈ A}
          ≤ ν {x | u p x ∈ k.source ∩ k ⁻¹' (Z ∩ {z | nrm z ≤ r})} :=
            measure_mono fun x hx => ⟨(hur p x).1, ⟨hx, (hur p x).2⟩, (hur p x).2⟩
        _ ≤ c * (C * volume Z) := (hc p _ hZm).trans (mul_le_mul_left' (h1 Z hZ) _)
        _ ≤ c * (C * (ENNReal.ofReal ((1 - t) ^ 3)⁻¹ * (D * ν A))) := by
            refine mul_le_mul_left' (mul_le_mul_left' ?_ _) _
            refine le_trans ?_ (mul_le_mul_left' (h2 A hA) _)
            rw [← volume_homothety (by linarith) z₁]
            refine measure_mono fun z hz => ⟨hz.1, ?_⟩
            exact nrm_segment_le (hz.2.trans (le_max_left _ _)) (le_max_right _ _) ht
        _ ≤ c * (C * (ENNReal.ofReal (l ^ 3)⁻¹ * (D * ν A))) := by
            refine mul_le_mul_left' (mul_le_mul_left' (mul_le_mul_right' ?_ _) _) _
            refine ENNReal.ofReal_le_ofReal (inv_anti₀ (by positivity) ?_)
            exact pow_le_pow_left₀ hl.le h3.le 3
        _ = _ := by ring
  · have h1 := ae_avoid (p := z₁) (q := z₁) hk he hem hem
    filter_upwards [ae_of_volume hI hμ hν hk (hur p) (hc p) h1] with x hx s hs t ht h
    refine hx ((1 - s) / 2) t ht (Eq.trans ?_ h)
    rw [bent_of_le (by linarith [hs.1]), cseg]
    congr 1
    ext i
    simp only [Pi.add_apply, Pi.smul_apply, Pi.sub_apply, smul_eq_mul]; ring
  · obtain ⟨C, hC, h1⟩ := speed_cseg hℓ hk R
    exact ⟨C, hC, fun p x => Eventually.of_forall fun t ht => h1 _ _ (hR p x) (le_max_right _ _) t
        ht⟩
  · obtain ⟨δ, hδ, h1⟩ := Metric.uniformContinuousOn_iff.1
      ((isCompact_nrm_le R).uniformContinuousOn_of_continuous hcs.continuousOn) ε hε
    have hR0 : 0 ≤ R := (nrm_nonneg _).trans (le_max_right _ _)
    refine ⟨δ / (2 * R + 1), by positivity, fun p x s hs t ht hd => h1 _
      (nrm_segment_le (hR p x) (le_max_right _ _) hs) _
        (nrm_segment_le (hR p x) (le_max_right _ _) ht) ?_⟩
    rw [dist_add_left, dist_eq_norm, ← sub_smul]
    refine (norm_le_nrm _).trans_lt ?_
    rw [nrm_smul, ← Real.dist_eq]
    have h5 := nrm_add_le z₁ (-k (u p x))
    rw [nrm_neg, ← sub_eq_add_neg] at h5
    rw [lt_div_iff₀ (by positivity)] at hd
    have h6 : nrm (z₁ - k (u p x)) ≤ 2 * R + 1 := by linarith [hR p x, le_max_right r (nrm z₁)]
    exact (mul_le_mul_of_nonneg_left h6 dist_nonneg).trans_lt hd

end

end

end MathlibExt.KhesinClosed
