import QOU.Transcendental.MathlibExt.KhesinClosed.Legs

/-!
# The mean of the kernel over two families of curves

Let `a` be a family of curves that is spread out off the point `m`, and let `e` be a family of
curves that is spread out near `m` (`Off`). Then the kernel `1/r²` of a chart, taken along `a` and
`e`, has a mean over the two starting points that is bounded uniformly in the times and the
parameters (`mean_kap`, `mean_dbl`). Near `m` the curves `e` are spread out, and off `m` the curves
`a` are.

Archimedean step: T2 the kernel `1/r²` is integrable
-/

set_option autoImplicit false

open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal NNReal
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [MeasurableSpace M] {ν : Measure M} {P Q : Type*} {m : M}

/-- The family `e` of curves is spread out near the point `m`. -/
def Off (ν : Measure M) (m : M) (e : Q → M → ℝ → M) : Prop :=
  ∃ U ∈ 𝓝 m, ∃ c : ℝ≥0∞, c ≠ ⊤ ∧ ∀ q, ∀ t ∈ Icc (0 : ℝ) 1, ∀ A, MeasurableSet A → A ⊆ U →
    ν {y | e q y t ∈ A} ≤ c * ν A

lemma Fam.off [ChartedSpace H M] {m' : M} {b : Q → M → ℝ → M} (h : Fam I ν m' b) (hm : m ≠ m') :
    Off ν m b := by
  have hr : 0 < dist m m' / 2 := half_pos (dist_pos.2 hm)
  obtain ⟨C, hC, h1⟩ := h.spread _ (Metric.ball_mem_nhds m' hr)
  refine ⟨_, Metric.ball_mem_nhds m hr, C, hC, fun q t ht A hA hAU => ?_⟩
  rcases h1 q t ht with h2 | h2
  · have h3 : {y | b q y t ∈ A} = ∅ := eq_empty_iff_forall_notMem.2 fun y hy => by
      have h4 := hAU hy
      have h5 := h2 y
      rw [Metric.mem_ball] at h4 h5
      rw [dist_comm] at h4
      linarith [dist_triangle m (b q y t) m']
    rw [h3, measure_empty]; exact zero_le _
  · exact h2 A hA

lemma off_curve {e : ℝ → M} (he : ContinuousOn e (Icc 0 1)) (hm : ∀ t ∈ Icc (0 : ℝ) 1, e t ≠ m) :
    Off ν m fun (_ : Q) _ => e := by
  refine ⟨(e '' Icc 0 1)ᶜ, (isCompact_Icc.image_of_continuousOn he).isClosed.isOpen_compl.mem_nhds
    fun ⟨t, ht, h⟩ => hm t ht h, 0, ENNReal.zero_ne_top, fun q t ht A _ hAU => ?_⟩
  have h3 : {y : M | e t ∈ A} = ∅ := eq_empty_iff_forall_notMem.2 fun y hy =>
    hAU hy ⟨t, ht, rfl⟩
  rw [h3, measure_empty]; exact zero_le _

omit [MeasurableSpace M] in
/-- The kernel is bounded if one point is near `m` and the other one is not. -/
lemma kap_far {k : OpenPartialHomeomorph M R3} (hk : k.target = univ) (R : ℝ) {U : Set M}
    (hU : U ∈ 𝓝 m) : ∃ V ∈ 𝓝 m, ∃ B : ℝ≥0∞, B ≠ ⊤ ∧ ∀ z ∈ V, ∀ w ∉ U, kap k R z w ≤ B := by
  obtain ⟨r, hr, hrU⟩ := Metric.mem_nhds_iff.1 hU
  have h1 : UniformContinuousOn k.symm {z : R3 | nrm z ≤ R} :=
    (isCompact_nrm_le R).uniformContinuousOn_of_continuous
      (k.continuousOn_symm.mono (by rw [hk]; exact subset_univ _))
  obtain ⟨δ, hδ, h2⟩ := Metric.uniformContinuousOn_iff.1 h1 (r / 2) (half_pos hr)
  refine ⟨_, Metric.ball_mem_nhds m (half_pos hr), ENNReal.ofReal ((4 * Real.pi)⁻¹ * δ⁻¹ ^ 2),
    ENNReal.ofReal_ne_top, fun z hz w hw => ?_⟩
  by_cases hzR : z ∈ k.source ∧ nrm (k z) ≤ R
  · by_cases hwR : w ∈ k.source ∧ nrm (k w) ≤ R
    · rw [kap_of_mem hzR hwR]
      have h3 : δ ≤ dist (k z) (k w) := by
        by_contra h
        have h4 := h2 _ hzR.2 _ hwR.2 (not_le.1 h)
        rw [k.left_inv hzR.1, k.left_inv hwR.1] at h4
        refine hw (hrU ?_)
        rw [Metric.mem_ball] at hz ⊢
        rw [dist_comm] at h4
        linarith [dist_triangle w z m]
      have h5 : δ ≤ nrm (k z - k w) := by
        rw [dist_eq_norm] at h3; exact h3.trans (norm_le_nrm _)
      refine ENNReal.ofReal_le_ofReal ?_
      unfold AsymptoticLinking.ker
      have h6 : (nrm (k z - k w))⁻¹ ≤ δ⁻¹ := inv_anti₀ hδ h5
      have h7 : 0 ≤ (nrm (k z - k w))⁻¹ := inv_nonneg.2 (nrm_nonneg _)
      have := Real.pi_pos
      gcongr
    · have h3 : kap k R z w = 0 := by
        change _ * (chartCBall k R).indicator _ w * _ = _
        rw [indicator_of_notMem (show w ∉ chartCBall k R from hwR), mul_zero, zero_mul]
      rw [h3]; exact zero_le _
  · have h3 : kap k R z w = 0 := by
      change (chartCBall k R).indicator _ z * _ * _ = _
      rw [indicator_of_notMem (show z ∉ chartCBall k R from hzR), zero_mul, zero_mul]
    rw [h3]; exact zero_le _

variable [BorelSpace M]

omit [MetricSpace M] [BorelSpace M] in
/-- The mean of a function along a map that is spread out over `U`. -/
lemma lintegral_comp_off_le {f : M → M} (hf : Measurable f) {U : Set M} (hU : MeasurableSet U)
    {c : ℝ≥0∞} (hc : ∀ A, MeasurableSet A → A ⊆ U → ν {y | f y ∈ A} ≤ c * ν A) {g : M → ℝ≥0∞}
    (hg : Measurable g) {B : ℝ≥0∞} (hB : ∀ w ∉ U, g w ≤ B) :
    ∫⁻ y, g (f y) ∂ν ≤ c * ∫⁻ y, g y ∂ν + B * ν univ := by
  have h1 : (ν.map f).restrict U ≤ c • ν := Measure.le_iff.2 fun A hA => by
    rw [Measure.restrict_apply hA, Measure.map_apply hf (hA.inter hU), Measure.smul_apply,
      smul_eq_mul]
    exact (hc _ (hA.inter hU) inter_subset_right).trans
      (mul_le_mul_left' (measure_mono inter_subset_left) _)
  calc ∫⁻ y, g (f y) ∂ν ≤ ∫⁻ y, (U.indicator g (f y) + B) ∂ν := by
        refine lintegral_mono fun y => ?_
        by_cases h : f y ∈ U
        · rw [indicator_of_mem h]; exact le_self_add
        · exact (hB _ h).trans le_add_self
    _ = ∫⁻ y, U.indicator g (f y) ∂ν + B * ν univ := by
        rw [lintegral_add_right _ measurable_const, lintegral_const]
    _ = ∫⁻ y in U, g y ∂(ν.map f) + B * ν univ := by
        rw [← lintegral_indicator hU, lintegral_map (hg.indicator hU) hf]
    _ ≤ ∫⁻ y, g y ∂(c • ν) + B * ν univ := by gcongr
    _ = _ := by rw [lintegral_smul_measure, smul_eq_mul]

variable [CompactSpace M] [ChartedSpace H M] [IsManifold I ∞ M] {μ : ThreeForm I M}

/-- **The mean of the kernel along two families of curves.** -/
theorem mean_kap [IsFiniteMeasure ν] (hI : ∀ x : M, extChartAt I x x ∈ interior (range I))
    (hμ : IsVolumeForm μ) (hν : IsVolumeMeasure μ ν) {a : P → M → ℝ → M} (ha : Fam I ν m a)
    {e : Q → M → ℝ → M} (he : Off ν m e) (hem : ∀ q, ∀ t ∈ Icc (0 : ℝ) 1, Measurable fun y => e q y
        t)
    {k : OpenPartialHomeomorph M R3} (hk : SmoothChart I k) (R : ℝ) :
    ∃ C : ℝ≥0∞, C ≠ ⊤ ∧ ∀ p q, ∀ s ∈ Icc (0 : ℝ) 1, ∀ t ∈ Icc (0 : ℝ) 1,
      ∫⁻ x, ∫⁻ y, kap k R (a p x s) (e q y t) ∂ν ∂ν ≤ C := by
  obtain ⟨D, hD, h1⟩ := exists_kap_le hI hμ hν hk R
  obtain ⟨U, hU, c, hc, h2⟩ := he
  obtain ⟨V, hV, B, hB, h3⟩ := kap_far hk.target R (interior_mem_nhds.2 hU)
  obtain ⟨C, hC, h4⟩ := ha.spread V hV
  have hfin : ν univ ≠ ⊤ := measure_ne_top _ _
  refine ⟨C * D * ν univ + (c * D + B * ν univ) * ν univ, by finiteness, fun p q s hs t ht => ?_⟩
  have hm : Measurable fun z : M × M => kap k R (a p z.1 s) (e q z.2 t) :=
    (measurable_kap k R).comp (((ha.meas p s hs).comp measurable_fst).prodMk
      ((hem q t ht).comp measurable_snd))
  rcases h4 p s hs with h5 | h5
  · refine le_trans ?_ le_add_self
    refine (lintegral_mono (g := fun _ => c * D + B * ν univ) fun x => ?_).trans_eq
      (lintegral_const _)
    have h6 := lintegral_comp_off_le (hem q t ht) isOpen_interior.measurableSet
      (fun A hA hAU => h2 q t ht A hA (hAU.trans interior_subset))
      ((measurable_kap k R).comp (measurable_const.prodMk measurable_id) :
        Measurable fun w => kap k R (a p x s) w) fun w hw => h3 _ (h5 x) w hw
    refine h6.trans (add_le_add (mul_le_mul_left' ?_ _) le_rfl)
    exact (lintegral_congr fun y => kap_symm R (a p x s) y).trans_le (h1 _)
  · refine le_trans ?_ le_self_add
    rw [lintegral_lintegral_swap hm.aemeasurable]
    exact (lintegral_mono fun y => lintegral_kap_comp_le h1 (ha.meas p s hs) h5 _).trans_eq
      (lintegral_const _)

/-- The integral of the kernel over two curves. -/
def dbl (k : OpenPartialHomeomorph M R3) (R : ℝ) (a e : ℝ → M) : ℝ≥0∞ :=
  ∫⁻ s in Icc (0 : ℝ) 1, ∫⁻ t in Icc (0 : ℝ) 1, kap k R (a s) (e t)

omit [BorelSpace M] [CompactSpace M] [IsManifold I ∞ M] [MeasurableSpace M] [ChartedSpace H M] in
lemma dbl_cut (k : OpenPartialHomeomorph M R3) (R : ℝ) (a e : ℝ → M) :
    dbl k R a e = ∫⁻ s in Icc (0 : ℝ) 1, ∫⁻ t in Icc (0 : ℝ) 1, kap k R (a (cut s)) (e (cut t)) :=
  setLIntegral_congr_fun measurableSet_Icc fun s hs => setLIntegral_congr_fun measurableSet_Icc
    fun t ht => by simp only [cut_eq hs, cut_eq ht]

lemma continuous_cut : Continuous cut := by unfold cut; fun_prop

omit [CompactSpace M] [ChartedSpace H M] [IsManifold I ∞ M] in
/-- A family of continuous curves that is measurable at each time is measurable. -/
lemma measurable_cut {a : M → ℝ → M} (h : ∀ t ∈ Icc (0 : ℝ) 1, Measurable fun x => a x t)
    (hc : ∀ x, ContinuousOn (a x) (Icc 0 1)) : Measurable fun z : M × ℝ => a z.1 (cut z.2) := by
  have h1 := measurable_uncurry_of_continuous_of_measurable (u := fun (t : ℝ) x => a x (cut t))
    (fun x => (hc x).comp_continuous continuous_cut cut_mem) fun t => h _ (cut_mem t)
  exact h1.comp measurable_swap

omit [CompactSpace M] [ChartedSpace H M] [IsManifold I ∞ M] in
lemma measurable_kap4 {a e : M → ℝ → M} (ha : Measurable fun z : M × ℝ => a z.1 (cut z.2))
    (he : Measurable fun z : M × ℝ => e z.1 (cut z.2)) (k : OpenPartialHomeomorph M R3) (R : ℝ) :
    Measurable fun z : (M × M) × (ℝ × ℝ) => kap k R (a z.1.1 (cut z.2.1)) (e z.1.2 (cut z.2.2)) :=
  (measurable_kap k R).comp ((ha.comp (measurable_fst.fst.prodMk measurable_snd.fst)).prodMk
    (he.comp (measurable_fst.snd.prodMk measurable_snd.snd)))

omit [CompactSpace M] [ChartedSpace H M] [IsManifold I ∞ M] in
lemma dbl_prod {k : OpenPartialHomeomorph M R3} {R : ℝ} {a e : M → ℝ → M}
    (ha : Measurable fun z : M × ℝ => a z.1 (cut z.2))
    (he : Measurable fun z : M × ℝ => e z.1 (cut z.2)) (z : M × M) :
    dbl k R (a z.1) (e z.2) = ∫⁻ w, kap k R (a z.1 (cut w.1)) (e z.2 (cut w.2))
      ∂((volume.restrict (Icc (0 : ℝ) 1)).prod (volume.restrict (Icc (0 : ℝ) 1))) := by
  rw [dbl_cut, lintegral_prod]
  exact ((measurable_kap4 ha he k R).comp (measurable_const.prodMk measurable_id)).aemeasurable

omit [CompactSpace M] [ChartedSpace H M] [IsManifold I ∞ M] in
lemma measurable_dbl {k : OpenPartialHomeomorph M R3} {R : ℝ} {a e : M → ℝ → M}
    (ha : Measurable fun z : M × ℝ => a z.1 (cut z.2))
    (he : Measurable fun z : M × ℝ => e z.1 (cut z.2)) :
    Measurable fun z : M × M => dbl k R (a z.1) (e z.2) := by
  simp_rw [dbl_prod ha he]
  exact (measurable_kap4 ha he k R).lintegral_prod_right'

omit [CompactSpace M] [ChartedSpace H M] [IsManifold I ∞ M] in
/-- The mean of the double integral, from the mean at fixed times. -/
lemma mean_dbl_of [SFinite ν] {a e : M → ℝ → M}
    (ha : Measurable fun z : M × ℝ => a z.1 (cut z.2))
    (he : Measurable fun z : M × ℝ => e z.1 (cut z.2)) {k : OpenPartialHomeomorph M R3} {R : ℝ}
    {C : ℝ≥0∞} (h : ∀ s ∈ Icc (0 : ℝ) 1, ∀ t ∈ Icc (0 : ℝ) 1,
      ∫⁻ x, ∫⁻ y, kap k R (a x s) (e y t) ∂ν ∂ν ≤ C) :
    ∫⁻ z, dbl k R (a z.1) (e z.2) ∂(ν.prod ν) ≤ C := by
  have hm := measurable_kap4 ha he k R
  simp_rw [dbl_prod ha he]
  rw [lintegral_lintegral_swap hm.aemeasurable]
  have h2 : ∀ w : ℝ × ℝ, ∫⁻ z, kap k R (a z.1 (cut w.1)) (e z.2 (cut w.2)) ∂(ν.prod ν) ≤ C :=
    fun w => by
      have h3 : Measurable fun z : M × M => kap k R (a z.1 (cut w.1)) (e z.2 (cut w.2)) :=
        hm.comp (measurable_id.prodMk measurable_const)
      rw [lintegral_prod _ h3.aemeasurable]
      exact h _ (cut_mem _) _ (cut_mem _)
  refine (lintegral_mono h2).trans ?_
  rw [lintegral_const, ← univ_prod_univ, Measure.prod_prod]
  simp

/-- **The mean of the double integral of the kernel over two families of curves.** -/
theorem mean_dbl [IsFiniteMeasure ν] (hI : ∀ x : M, extChartAt I x x ∈ interior (range I))
    (hμ : IsVolumeForm μ) (hν : IsVolumeMeasure μ ν) {a : P → M → ℝ → M} (ha : Fam I ν m a)
    {e : Q → M → ℝ → M} (he : Off ν m e) (hem : ∀ q, ∀ t ∈ Icc (0 : ℝ) 1, Measurable fun y => e q y
        t)
    (ham : ∀ p, Measurable fun z : M × ℝ => a p z.1 (cut z.2))
    (hec : ∀ q, Measurable fun z : M × ℝ => e q z.1 (cut z.2))
    {k : OpenPartialHomeomorph M R3} (hk : SmoothChart I k) (R : ℝ) :
    ∃ C : ℝ≥0∞, C ≠ ⊤ ∧ ∀ p q, ∫⁻ z, dbl k R (a p z.1) (e q z.2) ∂(ν.prod ν) ≤ C := by
  obtain ⟨C, hC, h1⟩ := mean_kap hI hμ hν ha he hem hk R
  exact ⟨C, hC, fun p q => mean_dbl_of (ham p) (hec q) (h1 p q)⟩

/-- The mean of the double integral, if the first curves are spread out over all of the manifold. -/
theorem mean_dbl_spread [IsFiniteMeasure ν] (hI : ∀ x : M, extChartAt I x x ∈ interior (range I))
    (hμ : IsVolumeForm μ) (hν : IsVolumeMeasure μ ν) {k : OpenPartialHomeomorph M R3}
    (hk : SmoothChart I k) (R : ℝ) {c : ℝ≥0∞} (hc : c ≠ ⊤) : ∃ C : ℝ≥0∞, C ≠ ⊤ ∧
      ∀ a e : M → ℝ → M, (∀ t ∈ Icc (0 : ℝ) 1, Measurable fun x => a x t) →
        (Measurable fun z : M × ℝ => a z.1 (cut z.2)) →
        (Measurable fun z : M × ℝ => e z.1 (cut z.2)) →
        (∀ t ∈ Icc (0 : ℝ) 1, ∀ A, MeasurableSet A → ν {x | a x t ∈ A} ≤ c * ν A) →
          ∫⁻ z, dbl k R (a z.1) (e z.2) ∂(ν.prod ν) ≤ C := by
  obtain ⟨D, hD, h1⟩ := exists_kap_le hI hμ hν hk R
  have hfin : ν univ ≠ ⊤ := measure_ne_top _ _
  refine ⟨c * D * ν univ, by finiteness, fun a e ha ham hem hs => ?_⟩
  refine mean_dbl_of ham hem fun s hs' t ht => ?_
  have hm : Measurable fun z : M × M => kap k R (a z.1 s) (e z.2 t) := by
    have h2 : Measurable fun y => e y (cut t) := hem.comp (measurable_id.prodMk measurable_const)
    simp only [cut_eq ht] at h2
    exact (measurable_kap k R).comp (((ha s hs').comp measurable_fst).prodMk
      (h2.comp measurable_snd))
  rw [lintegral_lintegral_swap hm.aemeasurable]
  exact (lintegral_mono fun y => lintegral_kap_comp_le h1 (ha s hs') (hs s hs') _).trans_eq
    (lintegral_const _)

end

end MathlibExt.KhesinClosed
