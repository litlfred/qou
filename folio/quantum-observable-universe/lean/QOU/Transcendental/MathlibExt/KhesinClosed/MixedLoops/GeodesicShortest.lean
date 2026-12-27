import QOU.Transcendental.MathlibExt.KhesinClosed.MixedLoops.MixOfJn

/-!
# The loops of an orbit that is closed by a shortest geodesic: `geodesic_shortest`

One step towards `mix_err`; see `MixedLoops.lean`.

Archimedean step: T1 the length of a curve
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

universe u
variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
variable {M : Type u} [MetricSpace M] [ChartedSpace H M] [MeasurableSpace M]
  {Z : Type*} [MeasurableSpace Z] {P : Measure Z} {ν : Measure M} {S : Type*} {G : Metric2 I M}
  {D : ℝ} {a c : S → Z → ℝ → M}
variable [CompactSpace M] [BorelSpace M] [IsManifold I ∞ M] {μ : ThreeForm I M}
  {k : OpenPartialHomeomorph M R3} {ρ : M → ℝ → M} {c' : M → M → ℝ → M}

omit [MeasurableSpace M] [CompactSpace M] [BorelSpace M] [IsManifold I ∞ M] in
lemma geodesic_shortest [MeasurableSpace M] (hc : IsGeodesicSystem G c') (x y : M) :
    Shortest G (c' x y) x y := ⟨hc.path x y, hc.shortest x y, hc.speed x y⟩

end

end MathlibExt.KhesinClosed
