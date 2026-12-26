import QOU.Transcendental.MathlibExt.KhesinClosed.AbsGauss

/-!
# The kernel `1/r²` against a spread measure

The integral of the kernel `1/r²` of a chart ball over the manifold is bounded, uniformly in the
second point (`exists_kap_le`). So the same is true for the image of the measure under a map that
spreads it at most by a constant (`lintegral_kap_comp_le`). The absolute Gauss integral of two
segments of a chart is at most `1/2` (`absGauss_segment_le`).

Archimedean step: T2 a Lipschitz map multiplies volumes by at most a constant
-/

set_option autoImplicit false

open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal NNReal
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

lemma volume_image_le {f : R3 → KhesinCorrected.E3} {s : Set R3} {C : ℝ≥0}
    (hf : LipschitzOnWith C f s) : volume (f '' s) ≤ (C : ℝ≥0∞) ^ 3 * volume s := by
  have h1 : LipschitzOnWith C (fun x => (WithLp.ofLp (f x) : R3)) s := by
    have := (PiLp.lipschitzWith_ofLp 2 (fun _ : Fin 3 => ℝ)).comp_lipschitzOnWith hf
    simpa using this
  have h2 := h1.hausdorffMeasure_image_le (d := 3) (by norm_num)
  have h3 : (μH[(3 : ℝ)] : Measure R3) = volume := by
    have := hausdorffMeasure_pi_real (ι := Fin 3)
    simpa using this
  rw [h3] at h2
  have h4 : volume (f '' s) = volume ((fun x => (WithLp.ofLp (f x) : R3)) '' s) := by
    have h5 := (PiLp.volume_preserving_toLp (Fin 3)).measure_preimage_emb
      (EuclideanSpace.measurableEquiv (Fin 3)).symm.measurableEmbedding (f '' s)
    rw [← h5]
    congr 1
  rw [h4]
  exact_mod_cast h2

lemma volume_image_le' : ∃ D : ℝ≥0∞, D ≠ ⊤ ∧ ∀ (f : KhesinCorrected.E3 → R3)
    (s : Set KhesinCorrected.E3) (C : ℝ≥0), LipschitzOnWith C f s →
      volume (f '' s) ≤ D * (C : ℝ≥0∞) ^ 3 * volume s := by
  obtain ⟨K, hK⟩ : ∃ K : ℝ≥0, LipschitzWith K (@WithLp.toLp 2 (Fin 3 → ℝ)) :=
    ⟨_, PiLp.lipschitzWith_toLp 2 (fun _ : Fin 3 => ℝ)⟩
  refine ⟨(K : ℝ≥0∞) ^ 3, by simp, fun f s C hf => ?_⟩
  let s' : Set R3 := (@WithLp.toLp 2 (Fin 3 → ℝ)) ⁻¹' s
  have h1 : LipschitzOnWith (C * K) (fun x : R3 => f (WithLp.toLp 2 x)) s' :=
    hf.comp hK.lipschitzOnWith fun x hx => hx
  have h2 := h1.hausdorffMeasure_image_le (d := 3) (by norm_num)
  have h3 : (μH[(3 : ℝ)] : Measure R3) = volume := by
    have := hausdorffMeasure_pi_real (ι := Fin 3)
    simpa using this
  rw [h3] at h2
  have h5 : volume s' = volume s := (PiLp.volume_preserving_toLp (Fin 3)).measure_preimage_emb
    (EuclideanSpace.measurableEquiv (Fin 3)).symm.measurableEmbedding s
  have h6 : (fun x : R3 => f (WithLp.toLp 2 x)) '' s' = f '' s := by
    ext y
    constructor
    · rintro ⟨x, hx, rfl⟩; exact ⟨_, hx, rfl⟩
    · rintro ⟨x, hx, rfl⟩; exact ⟨WithLp.ofLp x, hx, rfl⟩
  rw [h6, h5] at h2
  refine h2.trans (le_of_eq ?_)
  have h7 : ((C * K : ℝ≥0) : ℝ≥0∞) ^ (3 : ℝ) = (K : ℝ≥0∞) ^ 3 * (C : ℝ≥0∞) ^ 3 := by
    rw [ENNReal.coe_mul, mul_comm, ← mul_pow]
    exact_mod_cast rfl
  rw [h7]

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
          exact mul_le_mul_left' (measure_mono inter_subset_left) _
      _ ≤ C * ((L : ℝ≥0∞) ^ 3 * volume A) := by
          refine mul_le_mul_left' ((volume_image_le (hL.mono fun z hz => hz.2.1)).trans ?_) _
          exact mul_le_mul_left' (measure_mono inter_subset_left) _
      _ = _ := (mul_assoc _ _ _).symm

omit [T2Space M] [ChartedSpace H M] [IsManifold I ∞ M] in
lemma measurableSet_chartCBall (k : OpenPartialHomeomorph M R3) (R : ℝ) :
    MeasurableSet (chartCBall k R) := by
  obtain ⟨U, hU, h1⟩ := (continuousOn_iff_isClosed.1 k.continuousOn) _
    (isClosed_le continuous_nrm continuous_const : IsClosed {z : R3 | nrm z ≤ R})
  rw [chartCBall, inter_comm, h1]
  exact hU.measurableSet.inter k.open_source.measurableSet

omit [T2Space M] [ChartedSpace H M] [IsManifold I ∞ M] in
lemma measurable_kap (k : OpenPartialHomeomorph M R3) (R : ℝ) :
    Measurable fun p : M × M => kap k R p.1 p.2 := by
  have hS := measurableSet_chartCBall k R
  have h1 : Measurable ((chartCBall k R).indicator k) := by
    refine measurable_of_restrict_of_restrict_compl hS ?_ ?_
    · have h3 : (chartCBall k R).restrict ((chartCBall k R).indicator k) =
          (chartCBall k R).restrict k := funext fun x => indicator_of_mem x.2 _
      rw [h3]
      exact (k.continuousOn.mono inter_subset_left).restrict.measurable
    · have h3 : (chartCBall k R)ᶜ.restrict ((chartCBall k R).indicator k) = fun _ => 0 :=
        funext fun x => indicator_of_notMem x.2 _
      rw [h3]
      exact measurable_const
  have h2 : (fun p : M × M => kap k R p.1 p.2) = fun p =>
      (chartCBall k R).indicator (fun _ => (1 : ℝ≥0∞)) p.1 *
        (chartCBall k R).indicator (fun _ => (1 : ℝ≥0∞)) p.2 * ENNReal.ofReal
          (ker ((chartCBall k R).indicator k p.1 - (chartCBall k R).indicator k p.2)) := by
    funext p
    change (chartCBall k R).indicator _ p.1 * (chartCBall k R).indicator _ p.2 * _ = _
    by_cases h3 : p.1 ∈ chartCBall k R
    · by_cases h4 : p.2 ∈ chartCBall k R
      · rw [indicator_of_mem h3 k, indicator_of_mem h4 k]
      · rw [indicator_of_notMem h4, mul_zero, zero_mul, zero_mul]
    · rw [indicator_of_notMem h3]; simp only [zero_mul]
  rw [h2]
  have h3 : Measurable ((chartCBall k R).indicator fun _ => (1 : ℝ≥0∞)) :=
    measurable_const.indicator hS
  exact ((h3.comp measurable_fst).mul (h3.comp measurable_snd)).mul
    (measurable_ker.comp ((h1.comp measurable_fst).sub (h1.comp measurable_snd))).ennreal_ofReal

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
    _ ≤ _ := mul_le_mul_left' (lintegral_ker_le _ _) _

omit [T2Space M] [ChartedSpace H M] [IsManifold I ∞ M] in
/-- The kernel along a map that spreads the measure. -/
lemma lintegral_kap_comp_le {k : OpenPartialHomeomorph M R3} {R : ℝ} {D c : ℝ≥0∞}
    (hD : ∀ y, ∫⁻ x, kap k R x y ∂ν ≤ D) {f : M → M} (hf : Measurable f)
    (hc : ∀ A, MeasurableSet A → ν {x | f x ∈ A} ≤ c * ν A) (y : M) :
    ∫⁻ x, kap k R (f x) y ∂ν ≤ c * D := by
  have h1 : Measurable fun x => kap k R x y :=
    (measurable_kap k R).comp (measurable_id.prodMk measurable_const)
  have h2 : ν.map f ≤ c • ν := Measure.le_iff.2 fun A hA => by
    rw [Measure.map_apply hf hA, Measure.smul_apply, smul_eq_mul]; exact hc A hA
  calc ∫⁻ x, kap k R (f x) y ∂ν = ∫⁻ x, kap k R x y ∂(ν.map f) := (lintegral_map h1 hf).symm
    _ ≤ ∫⁻ x, kap k R x y ∂(c • ν) := lintegral_mono' h2 le_rfl
    _ = c * ∫⁻ x, kap k R x y ∂ν := by rw [lintegral_smul_measure, smul_eq_mul]
    _ ≤ _ := mul_le_mul_left' (hD y) _

/-! ### Segments -/

omit [T2Space M] [ChartedSpace H M] [IsManifold I ∞ M] [MeasurableSpace M] [BorelSpace M]

/-- The segment from `p` to `q` in the chart `k`. -/
def cseg (k : OpenPartialHomeomorph M R3) (p q : R3) (t : ℝ) : M := k.symm (p + t • (q - p))

lemma chart_cseg {k : OpenPartialHomeomorph M R3} (hk : k.target = univ) (p q : R3) (t : ℝ) :
    k (cseg k p q t) = p + t • (q - p) := k.right_inv (by rw [hk]; trivial)

lemma cseg_zero (k : OpenPartialHomeomorph M R3) (p q : R3) : cseg k p q 0 = k.symm p := by
  simp [cseg]

lemma cseg_one (k : OpenPartialHomeomorph M R3) (p q : R3) : cseg k p q 1 = k.symm q := by
  simp [cseg]

lemma deriv_cseg {k : OpenPartialHomeomorph M R3} (hk : k.target = univ) (p q : R3) (t : ℝ) :
    deriv (fun t => k (cseg k p q t)) t = q - p := by
  simp_rw [chart_cseg hk]
  have := ((hasDerivAt_id t).smul_const (q - p)).const_add p
  simpa using this.deriv

/-- **The absolute Gauss integral of two segments of a chart is at most `1/2`.** -/
theorem absGauss_cseg_le {k : OpenPartialHomeomorph M R3} (hk : k.target = univ) (R : ℝ)
    (p q p' q' : R3) : absGauss k R (cseg k p q) (cseg k p' q') ≤ ENNReal.ofReal (1 / 2) := by
  refine le_trans ?_ (lintegral_lines_le p' p (q' - p') (q - p))
  unfold absGauss lineL
  refine (setLIntegral_le_lintegral _ _).trans (lintegral_mono fun s => ?_)
  refine (indicator_le_self' (fun _ _ => zero_le _) _).trans ?_
  unfold gaussL lineL
  refine (setLIntegral_le_lintegral _ _).trans (lintegral_mono fun t => ?_)
  beta_reduce
  rw [chart_cseg hk, chart_cseg hk, deriv_cseg hk, deriv_cseg hk, gauss_symm,
    Real.enorm_eq_ofReal_abs]

end

end MathlibExt.KhesinClosed
