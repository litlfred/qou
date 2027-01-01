import QOU.Transcendental.MathlibExt.KhesinClosed.GeodesicMean.ExistsLinkOrbits

/-!
# The mean error for orbits that are closed by shortest geodesics: `exists_link_bounds`

One step towards `geodesic_error`; see `GeodesicMean.lean`.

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
  {M : Type u} [MetricSpace M] [ChartedSpace H M] [CompactSpace M] [IsManifold I ∞ M]
  [SimplyConnectedSpace M]
  [MeasurableSpace M] [BorelSpace M] {μ : ThreeForm I M} {ν : Measure M} [IsFiniteMeasure ν]
  {k : OpenPartialHomeomorph M R3} {ρ : M → ℝ → M} {ξ : Field I M} {g : ℝ → M → M}
  {c : M → M → ℝ → M} {G : Metric2 I M}

/-- The functions `F p q` bound the linking numbers of the random loops `X p` and `Y q`. -/
structure Bounds {S S' Z : Type*} [MeasurableSpace Z] (μ : ThreeForm I M) (P : Measure Z)
    (X : S → Z → ℝ → M) (Y : S' → Z → ℝ → M) (C : ℝ≥0∞) (F : S → S' → Z × Z → ℝ≥0∞) : Prop where
  meas : ∀ p q, Measurable (F p q)
  mean : ∀ p q, ∫⁻ v, F p q v ∂(P.prod P) ≤ C
  link : ∀ p q v, ∀ n : ℤ, Link μ (X p v.1) (Y q v.2) n → ENNReal.ofReal |(n : ℝ)| ≤ F p q v

lemma exists_link_bounds {S S' Z : Type*} [MeasurableSpace Z] {P : Measure Z} [IsFiniteMeasure P]
    (hI : ∀ x : M, extChartAt I x x ∈ interior (range I)) (hμ : IsVolumeForm μ)
    (hν : IsVolumeMeasure μ ν) (hG : IsMetric G) {D : ℝ} {X a e : S → Z → ℝ → M}
    {Y b d : S' → Z → ℝ → M} (h : Mix G D P ν X a e) (h' : Mix G D P ν Y b d) :
    ∃ C F, C ≠ ⊤ ∧ Bounds μ P X Y C F := by
  obtain ⟨C, hC, f⟩ := mean_link hI hμ hν hG h h'
  choose F m i l using f
  exact ⟨C, F, hC, m, i, l⟩

end

end MathlibExt.KhesinClosed
