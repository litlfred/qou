import QOU.Transcendental.MathlibExt.KhesinClosed.MeanLink.MixScatCont

/-!
# The mean linking number of random loops with geodesic parts: `Mix.mean_dG`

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

end

end MathlibExt.KhesinClosed
