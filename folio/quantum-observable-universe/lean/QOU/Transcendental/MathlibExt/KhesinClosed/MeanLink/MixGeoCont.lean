import QOU.Transcendental.MathlibExt.KhesinClosed.MeanLink.MixCont

/-!
# The mean linking number of random loops with geodesic parts: `Mix.geo_cont`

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

lemma Mix.geo_cont (h : Mix G D P ν X a c) (p : S) (z : Z) : ContinuousOn (c p z) (Icc 0 1) := by
  obtain ⟨x, y, h1⟩ := h.geo p z
  exact continuousOn_of_piecewise h1.path.2.2

end

end MathlibExt.KhesinClosed
