import QOU.Transcendental.MathlibExt.KhesinClosed.MeanLink.MixGeoCont

/-!
# The mean linking number of random loops with geodesic parts: `Mix.scat_cont`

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

lemma Mix.scat_cont (h : Mix G D P ν X a c) (p : S) (z : Z) : ContinuousOn (a p z) (Icc 0 1) :=
  continuousOn_of_piecewise (h.scat.smooth p z)

end

end MathlibExt.KhesinClosed
