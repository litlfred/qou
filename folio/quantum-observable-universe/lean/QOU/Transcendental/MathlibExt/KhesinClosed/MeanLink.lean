import QOU.Transcendental.MathlibExt.KhesinClosed.MeanLink.MixMeanSwing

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
variable {X a c : S → Z → ℝ → M} {Y b d : S' → Z' → ℝ → M}
variable [CompactSpace M] [BorelSpace M] [IsManifold I ∞ M] {μ : ThreeForm I M}
  [IsFiniteMeasure P] [IsFiniteMeasure P']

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
  · have hm : Measurable fun w => 1 + ∑ i, (F₁ i w + F₂ i w) := measurable_const.add m3
    rw [lintegral_const_mul _ hm, lintegral_add_right _ m3,
      lintegral_const, one_mul,
      lintegral_finset_sum (f := fun i w => F₁ i w + F₂ i w) _ fun i _ => (m1 i).add (m2 i)]
    have h1 : ∑ i, ∫⁻ w, (F₁ i w + F₂ i w) ∂(P.prod P') ≤ ∑ i, (C₁ i + C₂ i) :=
      Finset.sum_le_sum fun i _ => by
        rw [lintegral_add_right _ (m2 i)]
        exact add_le_add (i1 i) (i2 i)
    exact mul_le_mul_right (add_le_add le_rfl h1) _
  · refine (hle _ ⟨p, w.1, rfl⟩ _ ⟨q, w.2, rfl⟩ n hn).trans ?_
    have h1 : ∑ i, (dG (l i) (R i) (X p w.1) (Y q w.2) +
        swingAt (κ i) r (X p w.1) (Y q w.2 (t i))) ≤ ∑ i, (F₁ i w + F₂ i w) :=
      Finset.sum_le_sum fun i _ => add_le_add (e1 i w hn.1) (e2 i w hn.1)
    exact mul_le_mul_right (add_le_add le_rfl h1) _

end

end MathlibExt.KhesinClosed
