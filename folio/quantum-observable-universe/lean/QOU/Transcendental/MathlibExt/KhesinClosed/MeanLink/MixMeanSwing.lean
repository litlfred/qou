import QOU.Transcendental.MathlibExt.KhesinClosed.MeanLink.MixMeanDG

/-!
# The mean linking number of random loops with geodesic parts: `Mix.mean_swing`

One step towards `mean_link`; see `MeanLink.lean`.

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
variable {X a c : S → Z → ℝ → M} {Y b d : S' → Z' → ℝ → M}
variable [CompactSpace M] [BorelSpace M] [IsManifold I ∞ M] {μ : ThreeForm I M}
  [IsFiniteMeasure P] [IsFiniteMeasure P']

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

end

end MathlibExt.KhesinClosed
