import QOU.Transcendental.MathlibExt.KhesinClosed.RandomLoops

/-!
# The mean linking number of random loops with geodesic parts

A random loop consists of a shortest geodesic of bounded length and of curves that are spread out
over the manifold (`Mix`). The linking number of two such independent loops has a bound with a
bounded mean (`mean_link`). There is no condition on the law of the geodesics.

Archimedean step: T2 the kernel `1/r²` is integrable
-/

set_option autoImplicit false

open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

universe u

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type u} [MetricSpace M] [ChartedSpace H M] [MeasurableSpace M]
  {Z Z' : Type*} [MeasurableSpace Z] [MeasurableSpace Z'] {P : Measure Z} {P' : Measure Z'}
  {ν : Measure M} {S S' : Type*} {G : Metric2 I M} {D : ℝ}

/-- The random loops `X` consist of shortest geodesics `c` and of the spread out curves `a`. -/
structure Mix (G : Metric2 I M) (D : ℝ) (P : Measure Z) (ν : Measure M)
    (X a c : S → Z → ℝ → M) : Prop where
  loops : Loops I {e | ∃ p z, e = X p z}
  meas : ∀ p, ∀ t ∈ Icc (0 : ℝ) 1, Measurable fun z => X p z t
  scat : Scatter I P ν a
  geo : ∀ p z, ∃ x y, Shortest G (c p z) x y
  short : ∀ p z, (curveLength G (c p z)).toReal ≤ D
  geo_meas : ∀ p, ∀ t ∈ Icc (0 : ℝ) 1, Measurable fun z => c p z t
  sub : ∀ p z, ∀ s ∈ Icc (0 : ℝ) 1, ∃ s' ∈ Icc (0 : ℝ) 1, c p z s = X p z s'
  dG_le : ∀ k R p z (e : ℝ → M), dG k R (X p z) e ≤ dG k R (c p z) e + dG k R (a p z) e
  swing_le : ∀ k r p z q, swing k r (X p z) q ≤ swing k r (c p z) q + swing k r (a p z) q

variable {X a c : S → Z → ℝ → M} {Y b d : S' → Z' → ℝ → M}

lemma Mix.cont (h : Mix G D P ν X a c) (p : S) (z : Z) : ContinuousOn (X p z) (Icc 0 1) :=
  continuousOn_of_piecewise (h.loops.loop _ ⟨p, z, rfl⟩).piecewise

lemma Mix.geo_cont (h : Mix G D P ν X a c) (p : S) (z : Z) : ContinuousOn (c p z) (Icc 0 1) := by
  obtain ⟨x, y, h1⟩ := h.geo p z
  exact continuousOn_of_piecewise h1.path.2.2

lemma Mix.scat_cont (h : Mix G D P ν X a c) (p : S) (z : Z) : ContinuousOn (a p z) (Icc 0 1) :=
  continuousOn_of_piecewise (h.scat.smooth p z)

variable [CompactSpace M] [BorelSpace M] [IsManifold I ∞ M] {μ : ThreeForm I M}
  [IsFiniteMeasure P] [IsFiniteMeasure P']

/-- **The mean of the double Gauss integral.** -/
theorem Mix.mean_dG (hI : ∀ x : M, extChartAt I x x ∈ interior (range I))
    (hμ : IsVolumeForm μ) (hν : IsVolumeMeasure μ ν) (hG : IsMetric G) (h : Mix G D P ν X a c)
    (h' : Mix G D P' ν Y b d) {l : OpenPartialHomeomorph M R3} (hl : SmoothChart I l)
    {x₀ : M} (hx : InChart I l x₀) (R : ℝ) : ∃ C : ℝ≥0∞, C ≠ ⊤ ∧ ∀ p q,
      ∃ F : Z × Z' → ℝ≥0∞, Measurable F ∧ ∫⁻ w, F w ∂(P.prod P') ≤ C ∧
        ∀ w, Apart (X p w.1) (Y q w.2) → dG l R (X p w.1) (Y q w.2) ≤ F w := by
  have hgau := isGauge_chart (I := I) hl R
  obtain ⟨C₁, hC₁, g1⟩ := dG_geodesics hG hl hx R D
  obtain ⟨A₁, hA₁, a1⟩ := h.scat.speed _ hgau
  obtain ⟨A₂, hA₂, a2⟩ := h'.loops.speed _ hgau
  obtain ⟨A₃, hA₃, a3⟩ := h'.scat.speed _ hgau
  obtain ⟨A₄, hA₄, a4⟩ := Shortest.speed_le hI hG hgau D
  obtain ⟨B₁, hB₁, b1⟩ := h.scat.mean_dbl (P' := P') hI hμ hν hl R
  obtain ⟨B₂, hB₂, b2⟩ := h'.scat.mean_dbl (P' := P) hI hμ hν hl R
  let K₁ := ENNReal.ofReal (6 * (A₃ * A₄))
  let K₂ := ENNReal.ofReal (6 * (A₁ * A₂))
  refine ⟨C₁ * (P.prod P') univ + K₁ * (B₂ * P univ) + K₂ * (B₁ * P' univ), ?_, fun p q => ?_⟩
  · have h1 := measure_ne_top (P.prod P') univ
    have h2 := measure_ne_top P univ
    have h3 := measure_ne_top P' univ
    simp only [K₁, K₂]
    finiteness
  obtain ⟨m1, i1⟩ := b1 p (Y q) (h'.meas q) (h'.cont q)
  obtain ⟨m2, i2⟩ := b2 q (c p) (h.geo_meas p) (h.geo_cont p)
  have m3 : Measurable fun w : Z × Z' => dbl l R (b q w.2) (c p w.1) := m2.comp measurable_swap
  have i3 : ∫⁻ w, dbl l R (b q w.2) (c p w.1) ∂(P.prod P') ≤ B₂ * P univ := by
    refine le_trans (le_of_eq ?_) i2
    exact (Measure.measurePreserving_swap (μ := P) (ν := P')).lintegral_comp m2
  refine ⟨fun w => C₁ + K₁ * dbl l R (b q w.2) (c p w.1) + K₂ * dbl l R (a p w.1) (Y q w.2),
    (measurable_const.add (m3.const_mul _)).add (m1.const_mul _), ?_, fun w hap => ?_⟩
  · rw [lintegral_add_right _ (m1.const_mul _), lintegral_add_right _ (m3.const_mul _),
      lintegral_const, lintegral_const_mul _ m1, lintegral_const_mul _ m3]
    gcongr
  · obtain ⟨x, y, s1⟩ := h.geo p w.1
    obtain ⟨x', y', s2⟩ := h'.geo q w.2
    have e1 : dG l R (a p w.1) (Y q w.2) ≤ K₂ * dbl l R (a p w.1) (Y q w.2) :=
      dG_le_dbl (chart_speed hl (h.scat.smooth p w.1) (a1 p w.1))
        (chart_speed hl (h'.loops.loop _ ⟨q, w.2, rfl⟩).piecewise (a2 _ ⟨q, w.2, rfl⟩))
    have e2 : dG l R (b q w.2) (c p w.1) ≤ K₁ * dbl l R (b q w.2) (c p w.1) :=
      dG_le_dbl (chart_speed hl (h'.scat.smooth q w.2) (a3 q w.2))
        (chart_speed hl s1.path.2.2 (a4 _ _ _ s1 (h.short p w.1)))
    have e3 : dG l R (d q w.2) (c p w.1) ≤ C₁ := by
      refine g1 _ _ _ _ _ _ s2 s1 (h'.short q w.2) (h.short p w.1) fun s hs t ht e => ?_
      obtain ⟨s', hs', f1⟩ := h'.sub q w.2 s hs
      obtain ⟨t', ht', f2⟩ := h.sub p w.1 t ht
      exact hap t' ht' s' hs' (f2.symm.trans (e.symm.trans f1))
    have e4 : dG l R (c p w.1) (Y q w.2) ≤ C₁ + K₁ * dbl l R (b q w.2) (c p w.1) := by
      rw [dG_symm (h.geo_cont p w.1) (h'.cont q w.2)]
      exact (h'.dG_le l R q w.2 _).trans (add_le_add e3 e2)
    exact (h.dG_le l R p w.1 _).trans (add_le_add e4 e1)

omit [CompactSpace M] in
/-- **The mean of the swing.** -/
theorem Mix.mean_swing (hI : ∀ x : M, extChartAt I x x ∈ interior (range I))
    (hμ : IsVolumeForm μ) (hν : IsVolumeMeasure μ ν) (hG : IsMetric G) (h : Mix G D P ν X a c)
    (h' : Mix G D P' ν Y b d) {κ : OpenPartialHomeomorph M R3} (hκ : SmoothChart I κ)
    {x₀ : M} (hx : InChart I κ x₀) (r : ℝ) {t : ℝ} (ht : t ∈ Icc (0 : ℝ) 1) :
    ∃ C : ℝ≥0∞, C ≠ ⊤ ∧ ∀ p q,
      ∃ F : Z × Z' → ℝ≥0∞, Measurable F ∧ ∫⁻ w, F w ∂(P.prod P') ≤ C ∧
        ∀ w, Apart (X p w.1) (Y q w.2) → swingAt κ r (X p w.1) (Y q w.2 t) ≤ F w := by
  have hgau := isGauge_chart (I := I) hκ (r + 1)
  obtain ⟨C₁, hC₁, g1⟩ := swing_geodesic hG hκ hx r D
  obtain ⟨A, hA, a1⟩ := h.scat.speed _ hgau
  obtain ⟨B, hB, b1⟩ := h.scat.mean_line hI hμ hν hκ (r + 1)
  let K := ENNReal.ofReal (108 * Real.pi)
  let A' := ENNReal.ofReal A
  refine ⟨(C₁ + A' * 3) * (P.prod P') univ + A' * K * (B * P' univ), ?_, fun p q => ?_⟩
  · have h1 := measure_ne_top (P.prod P') univ
    have h3 := measure_ne_top P' univ
    simp only [K, A']
    finiteness
  have m1 : Measurable fun w : Z × Z' => lineK κ (r + 1) (a p w.1) (Y q w.2 t) :=
    (measurable_lineK (measurable_cut' (h.scat.meas p) (h.scat_cont p)) κ (r + 1)).comp
      (measurable_fst.prodMk ((h'.meas q t ht).comp measurable_snd))
  have i1 : ∫⁻ w, lineK κ (r + 1) (a p w.1) (Y q w.2 t) ∂(P.prod P') ≤ B * P' univ := by
    rw [lintegral_prod_symm _ m1.aemeasurable]
    refine (lintegral_mono fun z' => b1 p (Y q z' t)).trans ?_
    rw [lintegral_const]
  refine ⟨fun w => (C₁ + A' * 3) + A' * K * lineK κ (r + 1) (a p w.1) (Y q w.2 t),
    measurable_const.add (m1.const_mul _), ?_, fun w hap => ?_⟩
  · rw [lintegral_add_right _ (m1.const_mul _), lintegral_const, lintegral_const_mul _ m1]
    gcongr
  · by_cases hy : Y q w.2 t ∈ chartCBall κ r
    swap
    · rw [swingAt, indicator_of_notMem hy]; exact bot_le
    obtain ⟨x, y, s1⟩ := h.geo p w.1
    have e1 := swingAt_le_line κ r (chart_speed hκ (h.scat.smooth p w.1) (a1 p w.1)) (Y q w.2 t)
    rw [swingAt, indicator_of_mem hy] at e1
    have e2 : swing κ r (c p w.1) (κ (Y q w.2 t)) ≤ C₁ := by
      refine g1 _ _ _ s1 (h.short p w.1) _ fun s hs e => ?_
      obtain ⟨s', hs', f1⟩ := h.sub p w.1 s hs
      rw [κ.left_inv hy.1] at e
      exact hap s' hs' t ht (f1.symm.trans e)
    rw [swingAt, indicator_of_mem hy]
    refine (h.swing_le κ r p w.1 _).trans ((add_le_add e2 e1).trans (le_of_eq ?_))
    simp only [K, A']
    ring

/-- **The mean linking number of random loops with geodesic parts.** -/
theorem mean_link [SimplyConnectedSpace M] [IsFiniteMeasure ν]
    (hI : ∀ x : M, extChartAt I x x ∈ interior (range I))
    (hμ : IsVolumeForm μ) (hν : IsVolumeMeasure μ ν) (hG : IsMetric G) (h : Mix G D P ν X a c)
    (h' : Mix G D P' ν Y b d) : ∃ C : ℝ≥0∞, C ≠ ⊤ ∧ ∀ p q,
      ∃ F : Z × Z' → ℝ≥0∞, Measurable F ∧ ∫⁻ w, F w ∂(P.prod P') ≤ C ∧
        ∀ w, ∀ n : ℤ, Link μ (X p w.1) (Y q w.2) n → ENNReal.ofReal |(n : ℝ)| ≤ F w := by
  obtain ⟨ι, _, l, κ, R, r, t, C, hC, -, hl, hlx, hκ, hκx, ht, hle⟩ :=
    link_le hI hμ hν h.loops h'.loops
  choose x hx using hlx
  choose y hy using hκx
  choose C₁ hC₁ f1 using fun i => h.mean_dG hI hμ hν hG h' (hl i) (hx i) (R i)
  choose C₂ hC₂ f2 using fun i => h.mean_swing hI hμ hν hG h' (hκ i) (hy i) r (ht i)
  refine ⟨C * ((P.prod P') univ + ∑ i, (C₁ i + C₂ i)), ?_, fun p q => ?_⟩
  · have h1 := measure_ne_top (P.prod P') univ
    have h2 : ∑ i, (C₁ i + C₂ i) ≠ ⊤ := ENNReal.sum_ne_top.2 fun i _ => ENNReal.add_ne_top.2
      ⟨hC₁ i, hC₂ i⟩
    finiteness
  choose F₁ m1 i1 e1 using fun i => f1 i p q
  choose F₂ m2 i2 e2 using fun i => f2 i p q
  have m3 : Measurable fun w => ∑ i, (F₁ i w + F₂ i w) :=
    Finset.measurable_sum _ fun i _ => (m1 i).add (m2 i)
  refine ⟨fun w => C * (1 + ∑ i, (F₁ i w + F₂ i w)), (measurable_const.add m3).const_mul _, ?_,
    fun w n hn => ?_⟩
  · rw [lintegral_const_mul _ (measurable_const.add m3), lintegral_add_right _ m3,
      lintegral_const, one_mul, lintegral_finset_sum _ fun i _ => (m1 i).add (m2 i)]
    have h1 : ∑ i, ∫⁻ w, (F₁ i w + F₂ i w) ∂(P.prod P') ≤ ∑ i, (C₁ i + C₂ i) :=
      Finset.sum_le_sum fun i _ => by
        rw [lintegral_add_right _ (m2 i)]
        exact add_le_add (i1 i) (i2 i)
    exact mul_le_mul_left' (add_le_add le_rfl h1) _
  · refine (hle _ ⟨p, w.1, rfl⟩ _ ⟨q, w.2, rfl⟩ n hn).trans ?_
    have h1 : ∑ i, (dG (l i) (R i) (X p w.1) (Y q w.2) +
        swingAt (κ i) r (X p w.1) (Y q w.2 (t i))) ≤ ∑ i, (F₁ i w + F₂ i w) :=
      Finset.sum_le_sum fun i _ => add_le_add (e1 i w hn.1) (e2 i w hn.1)
    exact mul_le_mul_left' (add_le_add le_rfl h1) _

end

end MathlibExt.KhesinClosed
