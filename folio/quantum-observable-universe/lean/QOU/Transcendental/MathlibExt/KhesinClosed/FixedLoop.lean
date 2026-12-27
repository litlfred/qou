import QOU.Transcendental.MathlibExt.KhesinClosed.CellBound

/-!
# The mean linking number of a family of loops with a fixed loop

Bounds with a uniformly bounded mean over the two starting points (`Dom`) add up. The linking number
of the loops of a family `a` with cells in a chart has such a bound (`cell_dom`), and therefore so
has the linking number with a fixed loop off the centre of the family (`link_fixed`): the fixed
loop is filled by finitely many small cells.

Archimedean step: T2 the kernel `1/r²` is integrable
-/

set_option autoImplicit false

open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal NNReal
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking
  MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

noncomputable section

section dom

variable {X : Type*} [MeasurableSpace X] {ν : Measure X} {P Q : Type*}

/-- The functions `F p q` on the pairs of points have uniformly bounded integrals. -/
def Dom (ν : Measure X) (F : P → Q → X × X → ℝ≥0∞) : Prop :=
  ∃ C : ℝ≥0∞, C ≠ ⊤ ∧ ∀ p q, Measurable (F p q) ∧ ∫⁻ z, F p q z ∂(ν.prod ν) ≤ C

lemma Dom.const_mul {F : P → Q → X × X → ℝ≥0∞} (h : Dom ν F) {c : ℝ≥0∞} (hc : c ≠ ⊤) :
    Dom ν fun p q z => c * F p q z := by
  obtain ⟨C, hC, h1⟩ := h
  refine ⟨c * C, ENNReal.mul_ne_top hc hC, fun p q => ⟨(h1 p q).1.const_mul c, ?_⟩⟩
  rw [lintegral_const_mul _ (h1 p q).1]
  exact mul_le_mul_left' (h1 p q).2 _

lemma Dom.sum {ι : Type*} (T : Finset ι) {F : ι → P → Q → X × X → ℝ≥0∞} (h : ∀ i, Dom ν (F i)) :
    Dom ν fun p q z => ∑ i ∈ T, F i p q z := by
  choose C hC h1 using h
  refine ⟨∑ i ∈ T, C i, ENNReal.sum_ne_top.2 fun i _ => hC i, fun p q =>
    ⟨Finset.measurable_sum _ fun i _ => (h1 i p q).1, ?_⟩⟩
  rw [lintegral_finset_sum _ fun i _ => (h1 i p q).1]
  exact Finset.sum_le_sum fun i _ => (h1 i p q).2

lemma Dom.add {F G : P → Q → X × X → ℝ≥0∞} (h : Dom ν F) (h' : Dom ν G) :
    Dom ν fun p q z => F p q z + G p q z := by
  obtain ⟨C, hC, h1⟩ := h
  obtain ⟨D, hD, h2⟩ := h'
  refine ⟨C + D, ENNReal.add_ne_top.2 ⟨hC, hD⟩, fun p q => ⟨(h1 p q).1.add (h2 p q).1, ?_⟩⟩
  rw [lintegral_add_left (h1 p q).1]
  exact add_le_add (h1 p q).2 (h2 p q).2

end dom

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M] [IsManifold I ∞ M]

omit [IsManifold I ∞ M] in
/-- The speed of a curve in a chart, from the speed in the length of the chart. -/
lemma chart_speed {k : OpenPartialHomeomorph M R3} (hk : SmoothChart I k) {R C : ℝ} {c : ℝ → M}
    (hc : PiecewiseC1 I c 1)
    (h : ∀ᵐ t : ℝ, t ∈ Icc (0 : ℝ) 1 → chartGauge (I := I) k R (c t) (vel c t) ≤ C) :
    ∀ᵐ t : ℝ, t ∈ Icc (0 : ℝ) 1 → c t ∈ k.source → nrm (k (c t)) ≤ R →
      nrm (deriv (fun t => k (c t)) t) ≤ C := by
  have h3 : ∀ᵐ t : ℝ, t ∉ ({0, 1} : Set ℝ) :=
    measure_eq_zero_iff_ae_notMem.1 (((countable_singleton 1).insert _).measure_zero _)
  filter_upwards [h, ae_mdifferentiableAt_of_piecewise hc, h3] with t h1 h2 h3 ht hs hR
  have h4 := h1 ht
  rw [chartGauge_of_mem hs hR] at h4
  simp only [mem_insert_iff, mem_singleton_iff, not_or] at h3
  have h5 : MDifferentiableAt I 𝓘(ℝ, R3) k (c t) :=
    (hk.smooth.contMDiffAt (k.open_source.mem_nhds hs)).mdifferentiableAt le_rfl
  have h7 := (h5.hasMFDerivAt.comp t (h2 ht).hasMFDerivAt).hasFDerivAt.hasDerivAt.deriv
  change deriv (fun t => k (c t)) t = _ at h7
  rw [h7]
  exact h4

omit [IsManifold I ∞ M] in
/-- The chart speed of a single curve is bounded. -/
lemma exists_chart_speed {k : OpenPartialHomeomorph M R3} (hk : SmoothChart I k) {c : ℝ → M}
    (hc : PiecewiseC1 I c 1) (hs : ∀ t ∈ Icc (0 : ℝ) 1, c t ∈ k.source) :
    ∃ E : ℝ, 0 ≤ E ∧ ∀ᵐ t : ℝ, t ∈ Icc (0 : ℝ) 1 → nrm (deriv (fun t => k (c t)) t) ≤ E := by
  have h1 := preg_of_piecewise hc 0 1 le_rfl one_pos le_rfl
  have h2 : piece c 0 1 = c := funext fun s => by simp [piece]
  rw [h2] at h1
  obtain ⟨-, S, hS, B, hB⟩ := h1 k hk hs
  have h3 : ∀ᵐ t : ℝ, t ∉ insert (0 : ℝ) (insert 1 S) :=
    measure_eq_zero_iff_ae_notMem.1 (((hS.insert _).insert _).measure_zero _)
  refine ⟨max 0 (3 * B), le_max_left _ _, ?_⟩
  filter_upwards [h3] with t h4 ht
  simp only [mem_insert_iff, not_or] at h4
  refine ((nrm_le _).trans ?_).trans (le_max_right _ _)
  exact mul_le_mul_of_nonneg_left (hB t ⟨⟨lt_of_le_of_ne ht.1 (Ne.symm h4.1),
    lt_of_le_of_ne ht.2 h4.2.1⟩, h4.2.2⟩).2 (by norm_num)

/-- Small balls lie in balls of small charts. -/
theorem exists_chart_ball [CompactSpace M] (hI : ∀ x : M, extChartAt I x x ∈ interior (range I))
    {ε : ℝ} (hε : 0 < ε) : ∃ δ : ℝ, 0 < δ ∧ ∀ x : M, ∃ (k : OpenPartialHomeomorph M R3) (ρ : ℝ),
      SmoothChart I k ∧ (∀ y ∈ Metric.ball x δ, y ∈ k.source ∧ nrm (k y) ≤ ρ) ∧
        k.source ⊆ Metric.ball x ε := by
  obtain ⟨δ, hδ, h⟩ := exists_chart_radius (I := I) (M := M) hI hε
  refine ⟨δ / 2, half_pos hδ, fun x => ?_⟩
  obtain ⟨k, hk, h1, h2⟩ := h x
  have h3 : Metric.closedBall x (δ / 2) ⊆ k.source :=
    (Metric.closedBall_subset_ball (half_lt_self hδ)).trans h1
  obtain ⟨ρ, hρ⟩ := (Metric.isClosed_closedBall.isCompact (s := Metric.closedBall x
    (δ / 2))).exists_bound_of_continuousOn (f := fun y => nrm (k y))
      (continuous_nrm.comp_continuousOn (k.continuousOn.mono h3))
  refine ⟨k, ρ, hk, fun y hy => ⟨h3 (Metric.ball_subset_closedBall hy), ?_⟩, h2⟩
  exact (le_abs_self _).trans (hρ y (Metric.ball_subset_closedBall hy))

variable [CompactSpace M] [MeasurableSpace M] [BorelSpace M] {ν : Measure M} {P Q : Type*} {m : M}
  {μ : ThreeForm I M}

/-- A family of continuous curves that is spread out near `m`. -/
structure OffFam (ν : Measure M) (m : M) (e : Q → M → ℝ → M) : Prop where
  off : Off ν m e
  meas : ∀ q, ∀ t ∈ Icc (0 : ℝ) 1, Measurable fun y => e q y t
  cont : ∀ q y, ContinuousOn (e q y) (Icc 0 1)

omit [CompactSpace M] [ChartedSpace H M] [IsManifold I ∞ M] [BorelSpace M] in
lemma offFam_curve {e : ℝ → M} (he : ContinuousOn e (Icc 0 1))
    (hm : ∀ t ∈ Icc (0 : ℝ) 1, e t ≠ m) : OffFam ν m fun (_ : Q) _ => e :=
  ⟨off_curve he hm, fun _ _ _ => measurable_const, fun _ _ => he⟩

/-- **The linking number with cells in a chart** has a bound with a bounded mean. -/
theorem cell_dom [IsFiniteMeasure ν] (hI : ∀ x : M, extChartAt I x x ∈ interior (range I))
    (hμ : IsVolumeForm μ) (hν : IsVolumeMeasure μ ν) {a : P → M → ℝ → M} (ha : Fam I ν m a)
    (hal : ∀ p x, a p x 1 = a p x 0) {e : Fin 4 → Q → M → ℝ → M} (he : ∀ i, OffFam ν m (e i))
    {k : OpenPartialHomeomorph M R3} (hk : SmoothChart I k) (ρ : ℝ) {E : ℝ} (hE0 : 0 ≤ E) :
    ∃ F : P → Q → M × M → ℝ≥0∞, Dom ν F ∧ ∀ p q x y,
      CellEnds (e 0 q y) (e 1 q y) (e 2 q y) (e 3 q y) → (∀ i, PiecewiseC1 I (e i q y) 1) →
      (∀ i, ∀ t ∈ Icc (0 : ℝ) 1, e i q y t ∈ k.source ∧ nrm (k (e i q y t)) ≤ ρ) →
      (∀ i, ∀ᵐ t : ℝ, t ∈ Icc (0 : ℝ) 1 → nrm (deriv (fun t => k (e i q y t)) t) ≤ E) →
      ∀ n : ℤ, Link μ (a p x) (bdry (e 0 q y) (e 1 q y) (e 2 q y) (e 3 q y)) n →
        ENNReal.ofReal |(n : ℝ)| ≤ F p q (x, y) := by
  let R := ρ + 4 * E + 1
  obtain ⟨A, -, hA⟩ := ha.speed _ (isGauge_chart hk R)
  refine ⟨fun p q z => 4 * ∑ i, ENNReal.ofReal (6 * (A * E)) * dbl k R (a p z.1) (e i q z.2),
    (Dom.sum _ fun i => Dom.const_mul ?_ ENNReal.ofReal_ne_top).const_mul (by norm_num),
    fun p q x y h1 h2 h3 h4 n hn => ?_⟩
  · have h1 : ∀ p, Measurable fun z : M × ℝ => a p z.1 (cut z.2) := fun p =>
      measurable_cut (ha.meas p) fun x => continuousOn_of_piecewise (ha.smooth p x)
    have h2 : ∀ q, Measurable fun z : M × ℝ => e i q z.1 (cut z.2) := fun q =>
      measurable_cut ((he i).meas q) ((he i).cont q)
    obtain ⟨C, hC, h3⟩ := mean_dbl hI hμ hν ha (he i).off (he i).meas h1 h2 hk R
    exact ⟨C, hC, fun p q => ⟨measurable_dbl (h1 p) (h2 q), h3 p q⟩⟩
  · exact link_cell_le hμ hk hE0 (show ρ + 4 * E < R by simp [R]) ⟨ha.smooth p x, hal p x⟩
      (chart_speed hk (ha.smooth p x) (hA p x)) (e := fun i => e i q y) h1 h2 h3 h4 hn

/-- **The linking number with a fixed loop** has a bound with a bounded mean. -/
theorem link_fixed [SimplyConnectedSpace M] [IsFiniteMeasure ν]
    (hI : ∀ x : M, extChartAt I x x ∈ interior (range I))
    (hμ : IsVolumeForm μ) (hν : IsVolumeMeasure μ ν) {a : P → M → ℝ → M} (ha : Fam I ν m a)
    (hal : ∀ p x, a p x 1 = a p x 0) {b : ℝ → M} (hb : IsLoop I b)
    (hbm : ∀ t ∈ Icc (0 : ℝ) 1, b t ≠ m) :
    ∃ F : P → Q → M × M → ℝ≥0∞, Dom ν F ∧ ∀ p q y, ∀ᵐ x ∂ν, ∀ n : ℤ, Link μ (a p x) b n →
        ENNReal.ofReal |(n : ℝ)| ≤ F p q (x, y) := by
  obtain ⟨δ, hδ, hch⟩ := exists_chart_ball (I := I) (M := M) hI one_pos
  obtain ⟨ι, _, K, t, e, he, hem⟩ := exists_cells (J := Unit) (c := fun _ _ => m) hI
    (fun _ => by exact piecewiseC1_const m) hb (fun _ s hs r _ => hbm s hs) hδ
  choose z hz using he.small
  choose k ρ hk hkρ _ using hch
  have h1 : ∀ q i, ∀ t ∈ Icc (0 : ℝ) 1, e q i t ∈ (k (z q)).source ∧
      nrm (k (z q) (e q i t)) ≤ ρ (z q) := fun q i t ht => hkρ _ _ (hz q i t ht)
  choose E hE0 hE using fun q i => exists_chart_speed (hk (z q)) (he.smooth q i) fun t ht =>
    (h1 q i t ht).1
  have hEs : ∀ q i, E q i ≤ ∑ j, E q j := fun q i =>
    Finset.single_le_sum (f := fun j => E q j) (fun j _ => hE0 q j) (Finset.mem_univ i)
  have hav : ∀ q i, ∀ t ∈ Icc (0 : ℝ) 1, e q i t ≠ m := fun q i t ht =>
    hem q i () t ht 0 ⟨le_rfl, zero_le_one⟩
  choose F hF h2 using fun q => cell_dom (Q := Q) hI hμ hν ha hal (e := fun i _ _ => e q i)
    (fun i => offFam_curve (continuousOn_of_piecewise (he.smooth q i)) (hav q i)) (hk (z q))
    (ρ (z q)) (Finset.sum_nonneg fun j _ => hE0 q j)
  refine ⟨_, Dom.sum Finset.univ hF, fun p q' y => ?_⟩
  have h3 : ∀ᵐ x ∂ν, ∀ q i, Apart (a p x) (e q i) := ae_all_iff.2 fun q => ae_all_iff.2 fun i =>
    ha.misses p _ (he.smooth q i) (hav q i)
  filter_upwards [h3] with x hx n hn
  have hal' : IsLoop I (a p x) := ⟨ha.smooth p x, hal p x⟩
  choose l hl using fun q => exists_link hI hμ hal' (he.isLoop q) (apart_cellBdry (hx q))
  rw [link_fill_right hI hμ hal' hb he hx hn hl, Int.cast_sum]
  calc ENNReal.ofReal |∑ q, ((l q : ℤ) : ℝ)| ≤ ENNReal.ofReal (∑ q, |((l q : ℤ) : ℝ)|) :=
        ENNReal.ofReal_le_ofReal (Finset.abs_sum_le_sum_abs _ _)
    _ = ∑ q, ENNReal.ofReal |((l q : ℤ) : ℝ)| := ENNReal.ofReal_sum_of_nonneg fun _ _ =>
        abs_nonneg _
    _ ≤ _ := Finset.sum_le_sum fun q _ => h2 q p q' x y (he.ends q) (he.smooth q) (h1 q)
        (fun i => by filter_upwards [hE q i] with t h ht using (h ht).trans (hEs q i)) _ (hl q)

end

end MathlibExt.KhesinClosed
