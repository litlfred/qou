import QOU.Transcendental.MathlibExt.KhesinClosed.GeodesicUniform

/-!
# Random curves that are spread out over the manifold

A family of random curves is spread out (`Scatter`) if at each time the law of the point of the
curve is at most a constant times the volume. The mean of the kernel along such curves is bounded
(`Scatter.mean_line`), and so are the means of the double integrals of the kernel with other random
curves (`Scatter.mean_dbl_left`) and of the angle by which the curve turns around a point
(`swingAt_le_line`).

Archimedean step: T2 the kernel `1/r²` is integrable
-/

set_option autoImplicit false

open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal Matrix
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

/-! ### The angle around a point -/

/-- The turning is at most the speed times the kernel. -/
lemma turnJ_le_ker (E v : R3) :
    turnJ E v ≤ ENNReal.ofReal ‖v‖ * ENNReal.ofReal (3 + 108 * Real.pi * ker E) := by
  have hv := norm_nonneg v
  have hk := ker_nonneg E
  have hp := Real.pi_pos
  rcases eq_or_ne E 0 with rfl | hE
  · simp [turnJ]
  have hE' : 0 < ‖E‖ := norm_pos_iff.2 hE
  set s := ‖E‖⁻¹ with hs
  have hs0 : 0 < s := inv_pos.2 hE'
  have hn : 0 < nrm E := lt_of_lt_of_le hE' (norm_le_nrm E)
  have h1 : s ^ 2 ≤ 36 * Real.pi * ker E := by
    have h2 : s ≤ 3 * (nrm E)⁻¹ := by
      rw [hs, inv_le_iff_one_le_mul₀ hE', mul_assoc, ← div_eq_inv_mul, mul_div_assoc',
        le_div_iff₀ hn, one_mul]
      exact nrm_le E
    have h3 : s ^ 2 ≤ (3 * (nrm E)⁻¹) ^ 2 := pow_le_pow_left₀ hs0.le h2 2
    refine h3.trans (le_of_eq ?_)
    rw [AsymptoticLinking.ker]; field_simp; ring
  have h4 : ‖E ⨯₃ v‖ / ‖E‖ ^ 2 ≤ 2 * ‖v‖ * s := by
    rw [div_le_iff₀ (by positivity)]
    refine (norm_cross_le E v).trans (le_of_eq ?_)
    rw [hs]; field_simp
  have h5 : (√‖E‖)⁻¹ ≤ 1 + s ^ 2 := by
    have h6 : (√‖E‖)⁻¹ ^ 2 = s := by rw [inv_pow, Real.sq_sqrt hE'.le]
    have h7 : 0 ≤ (√‖E‖)⁻¹ := by positivity
    nlinarith [sq_nonneg ((√‖E‖)⁻¹ - 1), sq_nonneg (s - 1)]
  rw [turnJ, ← ENNReal.ofReal_mul hv, ← ENNReal.ofReal_add (by positivity) (by positivity),
    ← ENNReal.ofReal_mul hv]
  refine ENNReal.ofReal_le_ofReal ?_
  have h8 : ‖v‖ * (√‖E‖)⁻¹ ≤ ‖v‖ * (1 + s ^ 2) := mul_le_mul_of_nonneg_left h5 hv
  have h9 : 2 * ‖v‖ * s ≤ ‖v‖ * (1 + s ^ 2) := by nlinarith [sq_nonneg (s - 1)]
  have h10 : ‖v‖ * (2 * (1 + s ^ 2)) ≤ ‖v‖ * (3 + 108 * Real.pi * ker E) :=
    mul_le_mul_of_nonneg_left (by nlinarith) hv
  linarith

section line

variable {M : Type*} [TopologicalSpace M]

/-- The integral of the kernel along a curve. -/
def lineK (k : OpenPartialHomeomorph M R3) (R : ℝ) (a : ℝ → M) (y : M) : ℝ≥0∞ :=
  ∫⁻ s in Icc (0 : ℝ) 1, kap k R (a (cut s)) y

/-- **The swing is at most the integral of the kernel along the curve.** -/
theorem swingAt_le_line (κ : OpenPartialHomeomorph M R3) (r : ℝ) {a : ℝ → M} {A : ℝ}
    (hA : ∀ᵐ s : ℝ, s ∈ Icc (0 : ℝ) 1 → a s ∈ κ.source → nrm (κ (a s)) ≤ r + 1 →
      nrm (deriv (fun t => κ (a t)) s) ≤ A) (y : M) :
    swingAt κ r a y ≤ ENNReal.ofReal A * (3 + ENNReal.ofReal (108 * Real.pi) *
      lineK κ (r + 1) a y) := by
  by_cases hy : y ∈ chartCBall κ r
  swap
  · rw [swingAt, indicator_of_notMem hy]; exact bot_le
  have hy' : y ∈ chartCBall κ (r + 1) := ⟨hy.1, le_trans (show nrm (κ y) ≤ r from hy.2) (by
    linarith)⟩
  have hp := Real.pi_pos
  rw [swingAt, indicator_of_mem hy, swing]
  have h1 : ∀ᵐ s ∂volume.restrict (Icc (0 : ℝ) 1), (chartCBall κ (r + 1)).indicator (fun x =>
      turnJ (κ x - κ y) (deriv (fun t => κ (a t)) s)) (a s) ≤ ENNReal.ofReal A *
        (3 + ENNReal.ofReal (108 * Real.pi) * kap κ (r + 1) (a (cut s)) y) := by
    refine (ae_restrict_iff' measurableSet_Icc).2 ?_
    filter_upwards [hA] with s h2 hs
    rw [cut_eq hs]
    by_cases h3 : a s ∈ chartCBall κ (r + 1)
    · rw [indicator_of_mem h3]
      refine (turnJ_le_ker _ _).trans (mul_le_mul' (ENNReal.ofReal_le_ofReal
        ((norm_le_nrm _).trans (h2 hs h3.1 h3.2))) ?_)
      rw [ENNReal.ofReal_add (by norm_num) (mul_nonneg (by positivity) (ker_nonneg _)),
        ENNReal.ofReal_mul (by positivity)]
      refine add_le_add (by simp) (mul_le_mul_left' (le_of_eq ?_) _)
      exact (kap_of_mem h3 hy').symm
    · rw [indicator_of_notMem h3]; exact bot_le
  refine (lintegral_mono_ae h1).trans (le_of_eq ?_)
  rw [lintegral_const_mul' _ _ ENNReal.ofReal_ne_top, lintegral_add_left measurable_const,
    lintegral_const_mul' _ _ ENNReal.ofReal_ne_top]
  simp [lineK]

end line

/-! ### Families of random curves -/

section equi

variable {M : Type*} [MetricSpace M] {J : Type*} {a b : J → ℝ → M}

/-- Joined curves are uniformly continuous with one modulus. -/
lemma equi_jn (ha : ∀ ε > 0, ∃ δ > 0, ∀ p, ∀ s ∈ Icc (0 : ℝ) 1, ∀ t ∈ Icc (0 : ℝ) 1, dist s t < δ →
      dist (a p s) (a p t) < ε)
    (hb : ∀ ε > 0, ∃ δ > 0, ∀ p, ∀ s ∈ Icc (0 : ℝ) 1, ∀ t ∈ Icc (0 : ℝ) 1, dist s t < δ →
      dist (b p s) (b p t) < ε) (h : ∀ p, a p 1 = b p 0) :
    ∀ ε > 0, ∃ δ > 0, ∀ p, ∀ s ∈ Icc (0 : ℝ) 1, ∀ t ∈ Icc (0 : ℝ) 1, dist s t < δ →
      dist (jn (a p) (b p) s) (jn (a p) (b p) t) < ε := by
  intro ε hε
  obtain ⟨δ, hδ, h1⟩ := ha (ε / 2) (by linarith)
  obtain ⟨δ', hδ', h2⟩ := hb (ε / 2) (by linarith)
  have hle : ∀ p, ∀ s ∈ Icc (0 : ℝ) 1, ∀ t ∈ Icc (0 : ℝ) 1, s ≤ t →
      dist s t < min δ δ' / 2 →
      dist (jn (a p) (b p) s) (jn (a p) (b p) t) < ε := by
    intro p s hs t ht hst hd
    rw [Real.dist_eq, abs_sub_comm, abs_of_nonneg (by linarith)] at hd
    have d1 : 2 * (t - s) < δ := by linarith [min_le_left δ δ']
    have d2 : 2 * (t - s) < δ' := by linarith [min_le_right δ δ']
    have k1 : ∀ s t, s ∈ Icc (0 : ℝ) (1 / 2) → t ∈ Icc (0 : ℝ) (1 / 2) → s ≤ t →
        2 * (t - s) < δ → dist (a p (2 * s)) (a p (2 * t)) < ε / 2 := fun s t hs ht hst hd =>
      h1 p _ ⟨by linarith [hs.1], by linarith [hs.2]⟩ _ ⟨by linarith [ht.1], by linarith [ht.2]⟩
        (by rw [Real.dist_eq, abs_sub_comm, abs_of_nonneg (by linarith)]; linarith)
    have k2 : ∀ s t, s ∈ Icc (1 / 2 : ℝ) 1 → t ∈ Icc (1 / 2 : ℝ) 1 → s ≤ t →
        2 * (t - s) < δ' → dist (b p (2 * s - 1)) (b p (2 * t - 1)) < ε / 2 :=
      fun s t hs ht hst hd =>
      h2 p _ ⟨by linarith [hs.1], by linarith [hs.2]⟩ _ ⟨by linarith [ht.1], by linarith [ht.2]⟩
        (by rw [Real.dist_eq, abs_sub_comm, abs_of_nonneg (by linarith)]; linarith)
    rcases le_total t (1 / 2) with h3 | h3
    · rw [jn_left _ _ (hst.trans h3), jn_left _ _ h3]
      linarith [k1 s t ⟨hs.1, hst.trans h3⟩ ⟨ht.1, h3⟩ hst d1]
    rcases le_total s (1 / 2) with h4 | h4
    · rw [jn_left _ _ h4, jn_right (h p) h3]
      have e1 := k1 s (1 / 2) ⟨hs.1, h4⟩ ⟨by norm_num, le_rfl⟩ h4 (by linarith)
      have e2 := k2 (1 / 2) t ⟨le_rfl, by norm_num⟩ ⟨h3, ht.2⟩ h3 (by linarith)
      have e3 : a p (2 * (1 / 2)) = b p (2 * (1 / 2) - 1) := by
        rw [show (2 : ℝ) * (1 / 2) = 1 by norm_num, sub_self]; exact h p
      rw [← e3] at e2
      linarith [dist_triangle (a p (2 * s)) (a p (2 * (1 / 2))) (b p (2 * t - 1))]
    · rw [jn_right (h p) h4, jn_right (h p) h3]
      linarith [k2 s t ⟨h4, hs.2⟩ ⟨h3, ht.2⟩ hst d2]
  refine ⟨min δ δ' / 2, by have := lt_min hδ hδ'; linarith, fun p s hs t ht hd => ?_⟩
  rcases le_total s t with h3 | h3
  · exact hle p s hs t ht h3 hd
  · rw [dist_comm]; exact hle p t ht s hs h3 (by rwa [dist_comm])

end equi

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M] [MeasurableSpace M]
  {Z Z' : Type*} [MeasurableSpace Z] [MeasurableSpace Z'] {P : Measure Z} {P' : Measure Z'}
  {ν : Measure M} {S S' : Type*}

/-- A family of random curves that is spread out over the manifold. -/
structure Scatter (I : ModelWithCorners ℝ KhesinCorrected.E3 H) {M : Type*} [MetricSpace M]
    [ChartedSpace H M] [MeasurableSpace M] {Z : Type*} [MeasurableSpace Z] (P : Measure Z)
    (ν : Measure M) {S : Type*} (a : S → Z → ℝ → M) : Prop where
  smooth : ∀ p z, PiecewiseC1 I (a p z) 1
  meas : ∀ p, ∀ t ∈ Icc (0 : ℝ) 1, Measurable fun z => a p z t
  spread : ∃ C : ℝ≥0∞, C ≠ ⊤ ∧ ∀ p, ∀ t ∈ Icc (0 : ℝ) 1, ∀ A, MeasurableSet A →
    P {z | a p z t ∈ A} ≤ C * ν A
  speed : ∀ ℓ : Gauge I M, IsGauge ℓ → ∃ C : ℝ, 0 ≤ C ∧ ∀ p z, ∀ᵐ t : ℝ, t ∈ Icc (0 : ℝ) 1 →
    ℓ (a p z t) (vel (a p z) t) ≤ C
  equi : ∀ ε > 0, ∃ δ > 0, ∀ p z, ∀ s ∈ Icc (0 : ℝ) 1, ∀ t ∈ Icc (0 : ℝ) 1, dist s t < δ →
    dist (a p z s) (a p z t) < ε

variable {a b : S → Z → ℝ → M}

/-- **Joining two families.** -/
theorem Scatter.jn (ha : Scatter I P ν a) (hb : Scatter I P ν b) (h : ∀ p z, a p z 1 = b p z 0) :
    Scatter I P ν fun p z => jn (a p z) (b p z) where
  smooth := fun p z => piecewiseC1_jn (ha.smooth p z) (hb.smooth p z) (h p z)
  meas := fun p t ht => by
    rcases le_or_gt t (1 / 2) with h1 | h1
    · simp_rw [jn_left _ _ h1]
      exact ha.meas p _ ⟨by linarith [ht.1], by linarith⟩
    · simp_rw [KhesinClosed.jn, if_neg (not_le.2 h1)]
      exact hb.meas p _ ⟨by linarith, by linarith [ht.2]⟩
  spread := by
    obtain ⟨C, hC, h1⟩ := ha.spread
    obtain ⟨D, hD, h2⟩ := hb.spread
    refine ⟨max C D, (max_lt hC.lt_top hD.lt_top).ne, fun p t ht A hA => ?_⟩
    rcases le_or_gt t (1 / 2) with h3 | h3
    · simp_rw [jn_left _ _ h3]
      exact (h1 p _ ⟨by linarith [ht.1], by linarith⟩ A hA).trans
        (mul_le_mul_right' (le_max_left _ _) _)
    · simp_rw [KhesinClosed.jn, if_neg (not_le.2 h3)]
      exact (h2 p _ ⟨by linarith, by linarith [ht.2]⟩ A hA).trans
        (mul_le_mul_right' (le_max_right _ _) _)
  speed := fun ℓ hℓ => by
    obtain ⟨C, hC, h1⟩ := ha.speed ℓ hℓ
    obtain ⟨D, hD, h2⟩ := hb.speed ℓ hℓ
    exact ⟨2 * (C + D), by positivity, fun p z =>
      speed_jn hℓ (ha.smooth p z) (hb.smooth p z) hC hD (h1 p z) (h2 p z)⟩
  equi := fun ε hε => by
    obtain ⟨δ, hδ, h1⟩ := equi_jn (J := S × Z) (a := fun j => a j.1 j.2) (b := fun j => b j.1 j.2)
      (fun ε hε => (ha.equi ε hε).imp fun δ h => ⟨h.1, fun j => h.2 j.1 j.2⟩)
      (fun ε hε => (hb.equi ε hε).imp fun δ h => ⟨h.1, fun j => h.2 j.1 j.2⟩)
      (fun j => h j.1 j.2) ε hε
    exact ⟨δ, hδ, fun p z => h1 (p, z)⟩

/-- **Reversing the curves.** -/
theorem Scatter.rev (ha : Scatter I P ν a) : Scatter I P ν fun p z => rev 1 (a p z) := by
  have hr : ∀ t ∈ Icc (0 : ℝ) 1, 1 - t ∈ Icc (0 : ℝ) 1 := fun t ht =>
    ⟨by linarith [ht.2], by linarith [ht.1]⟩
  refine ⟨fun p z => piecewiseC1_rev (ha.smooth p z), fun p t ht => ha.meas p _ (hr t ht),
    ?_, fun ℓ hℓ => ?_, fun ε hε => ?_⟩
  · obtain ⟨C, hC, h1⟩ := ha.spread
    exact ⟨C, hC, fun p t ht => h1 p _ (hr t ht)⟩
  · obtain ⟨C, hC, h1⟩ := ha.speed ℓ hℓ
    exact ⟨C, hC, fun p z => speed_rev hℓ (ha.smooth p z) (h1 p z)⟩
  · obtain ⟨δ, hδ, h1⟩ := ha.equi ε hε
    refine ⟨δ, hδ, fun p z s hs t ht hd => h1 p z _ (hr s hs) _ (hr t ht) ?_⟩
    rw [Real.dist_eq] at hd ⊢
    rw [abs_sub_comm] at hd
    convert hd using 2; ring

/-- **The curves at the image under measure-preserving maps.** -/
theorem Scatter.comp (ha : Scatter I P ν a) {Q : Type*} (π : Q → S) {φ : Q → Z' → Z}
    (hφ : ∀ q, MeasurePreserving (φ q) P' P) : Scatter I P' ν fun q z => a (π q) (φ q z) where
  smooth := fun q z => ha.smooth _ _
  meas := fun q t ht => (ha.meas _ t ht).comp (hφ q).measurable
  spread := by
    obtain ⟨C, hC, h1⟩ := ha.spread
    refine ⟨C, hC, fun q t ht A hA => ?_⟩
    have h2 := (hφ q).measure_preimage ((ha.meas (π q) t ht) hA).nullMeasurableSet
    exact h2.le.trans (h1 _ t ht A hA)
  speed := fun ℓ hℓ => by
    obtain ⟨C, hC, h1⟩ := ha.speed ℓ hℓ
    exact ⟨C, hC, fun q z => h1 _ _⟩
  equi := fun ε hε => by
    obtain ⟨δ, hδ, h1⟩ := ha.equi ε hε
    exact ⟨δ, hδ, fun q z => h1 _ _⟩

/-! ### The means of the kernel -/

variable [CompactSpace M] [BorelSpace M]

omit [ChartedSpace H M] [CompactSpace M] in
/-- A family of continuous curves that is measurable at each time is measurable. -/
lemma measurable_cut' {e : Z → ℝ → M} (h : ∀ t ∈ Icc (0 : ℝ) 1, Measurable fun z => e z t)
    (hc : ∀ z, ContinuousOn (e z) (Icc 0 1)) : Measurable fun w : Z × ℝ => e w.1 (cut w.2) := by
  have h1 := measurable_uncurry_of_continuous_of_measurable (u := fun (t : ℝ) z => e z (cut t))
    (fun z => (hc z).comp_continuous continuous_cut cut_mem) fun t => h _ (cut_mem t)
  exact h1.comp measurable_swap

omit [ChartedSpace H M] [CompactSpace M] in
lemma measurable_lineK {e : Z → ℝ → M} (he : Measurable fun w : Z × ℝ => e w.1 (cut w.2))
    (k : OpenPartialHomeomorph M R3) (R : ℝ) :
    Measurable fun w : Z × M => lineK k R (e w.1) w.2 :=
  Measurable.lintegral_prod_right' (f := fun v : (Z × M) × ℝ => kap k R (e v.1.1 (cut v.2)) v.1.2)
    ((measurable_kap k R).comp ((he.comp (measurable_fst.fst.prodMk measurable_snd)).prodMk
      measurable_fst.snd))

variable [IsManifold I ∞ M] {μ : ThreeForm I M} [IsFiniteMeasure ν] [SFinite P] [SFinite P']

omit [CompactSpace M] [IsFiniteMeasure ν] in
/-- **The mean of the kernel along the curves of a scattered family.** -/
theorem Scatter.mean_line (hI : ∀ x : M, extChartAt I x x ∈ interior (range I))
    (hμ : IsVolumeForm μ) (hν : IsVolumeMeasure μ ν) (ha : Scatter I P ν a)
    {k : OpenPartialHomeomorph M R3} (hk : SmoothChart I k) (R : ℝ) : ∃ B : ℝ≥0∞, B ≠ ⊤ ∧
      ∀ p y, ∫⁻ z, lineK k R (a p z) y ∂P ≤ B := by
  obtain ⟨D, hD, h1⟩ := exists_kap_le hI hμ hν hk R
  obtain ⟨C, hC, h2⟩ := ha.spread
  refine ⟨C * D, ENNReal.mul_ne_top hC hD, fun p y => ?_⟩
  have hc := fun z => continuousOn_of_piecewise (ha.smooth p z)
  have hm := measurable_cut' (ha.meas p) hc
  have hy : Measurable fun x => kap k R x y :=
    (measurable_kap k R).comp (measurable_id.prodMk measurable_const)
  unfold lineK
  have hs := hy.comp hm
  rw [lintegral_lintegral_swap (f := fun z s => kap k R (a p z (cut s)) y) hs.aemeasurable]
  have h3 : ∀ t : ℝ, ∫⁻ z, kap k R (a p z (cut t)) y ∂P ≤ C * D := fun t => by
    have h4 := ha.meas p _ (cut_mem t)
    have h5 : P.map (fun z => a p z (cut t)) ≤ C • ν := Measure.le_iff.2 fun A hA => by
      rw [Measure.map_apply h4 hA, Measure.smul_apply, smul_eq_mul]
      exact h2 p _ (cut_mem t) A hA
    calc _ = ∫⁻ x, kap k R x y ∂(P.map fun z => a p z (cut t)) := (lintegral_map hy h4).symm
      _ ≤ ∫⁻ x, kap k R x y ∂(C • ν) := lintegral_mono' h5 le_rfl
      _ = C * ∫⁻ x, kap k R x y ∂ν := by rw [lintegral_smul_measure, smul_eq_mul]
      _ ≤ _ := mul_le_mul_left' (h1 y) _
  refine (lintegral_mono h3).trans ?_
  simp

omit [ChartedSpace H M] [CompactSpace M] [IsManifold I ∞ M] [IsFiniteMeasure ν] in
/-- The double integral as an integral over the second curve. -/
lemma dbl_eq_lineK {a e : ℝ → M} (ha : ContinuousOn a (Icc 0 1)) (he : ContinuousOn e (Icc 0 1))
    (k : OpenPartialHomeomorph M R3) (R : ℝ) :
    dbl k R a e = ∫⁻ t in Icc (0 : ℝ) 1, lineK k R a (e (cut t)) := by
  have h1 : Measurable fun t => a (cut t) := (ha.comp_continuous continuous_cut cut_mem).measurable
  have h2 : Measurable fun t => e (cut t) := (he.comp_continuous continuous_cut cut_mem).measurable
  rw [dbl_cut, lintegral_lintegral_swap]
  · rfl
  · exact ((measurable_kap k R).comp ((h1.comp measurable_fst).prodMk
      (h2.comp measurable_snd))).aemeasurable

omit [CompactSpace M] [IsFiniteMeasure ν] in
/-- **The mean of the double integral of the kernel.** -/
theorem Scatter.mean_dbl (hI : ∀ x : M, extChartAt I x x ∈ interior (range I))
    (hμ : IsVolumeForm μ) (hν : IsVolumeMeasure μ ν) (ha : Scatter I P ν a)
    {k : OpenPartialHomeomorph M R3} (hk : SmoothChart I k) (R : ℝ) : ∃ B : ℝ≥0∞, B ≠ ⊤ ∧
      ∀ p, ∀ e : Z' → ℝ → M, (∀ t ∈ Icc (0 : ℝ) 1, Measurable fun z => e z t) →
        (∀ z, ContinuousOn (e z) (Icc 0 1)) →
          Measurable (fun w : Z × Z' => dbl k R (a p w.1) (e w.2)) ∧
            ∫⁻ w, dbl k R (a p w.1) (e w.2) ∂(P.prod P') ≤ B * P' univ := by
  obtain ⟨B, hB, h1⟩ := ha.mean_line hI hμ hν hk R
  refine ⟨B, hB, fun p e he hc => ?_⟩
  have hca := fun z => continuousOn_of_piecewise (ha.smooth p z)
  have m1 := measurable_lineK (measurable_cut' (ha.meas p) hca) k R
  have m2 := measurable_cut' he hc
  have m3 : Measurable fun v : (Z × Z') × ℝ => lineK k R (a p v.1.1) (e v.1.2 (cut v.2)) :=
    m1.comp (measurable_fst.fst.prodMk (m2.comp (measurable_fst.snd.prodMk measurable_snd)))
  have e1 : (fun w : Z × Z' => dbl k R (a p w.1) (e w.2)) = fun w => ∫⁻ t in Icc (0 : ℝ) 1,
      lineK k R (a p w.1) (e w.2 (cut t)) := funext fun w => dbl_eq_lineK (hca _) (hc _) k R
  refine ⟨by rw [e1]; exact m3.lintegral_prod_right', ?_⟩
  rw [e1, lintegral_lintegral_swap m3.aemeasurable]
  have h3 : ∀ t : ℝ, ∫⁻ w, lineK k R (a p w.1) (e w.2 (cut t)) ∂(P.prod P') ≤ B * P' univ :=
    fun t => by
      have m4 : Measurable fun w : Z × Z' => lineK k R (a p w.1) (e w.2 (cut t)) :=
        m3.comp (measurable_id.prodMk measurable_const)
      rw [lintegral_prod_symm _ m4.aemeasurable]
      refine (lintegral_mono fun z' => h1 p (e z' (cut t))).trans ?_
      rw [lintegral_const]
  refine (lintegral_mono h3).trans ?_
  simp

end

end MathlibExt.KhesinClosed
