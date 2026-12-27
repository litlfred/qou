import QOU.Transcendental.MathlibExt.KhesinClosed.RandomLoops.MeasurableCutPrime

/-!
# Random curves that are spread out over the manifold: `measurable_lineK`

One step towards `Scatter.mean_dbl`; see `RandomLoops.lean`.

Archimedean step: T2 the kernel `1/r²` is integrable
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M] [MeasurableSpace M]
  {Z Z' : Type*} [MeasurableSpace Z] [MeasurableSpace Z'] {P : Measure Z} {P' : Measure Z'}
  {ν : Measure M} {S S' : Type*}
variable {a b : S → Z → ℝ → M}
variable [CompactSpace M] [BorelSpace M]

omit [ChartedSpace H M] [CompactSpace M] in
lemma measurable_lineK {e : Z → ℝ → M} (he : Measurable fun w : Z × ℝ => e w.1 (cut w.2))
    (k : OpenPartialHomeomorph M R3) (R : ℝ) :
    Measurable fun w : Z × M => lineK k R (e w.1) w.2 :=
  Measurable.lintegral_prod_right' (f := fun v : (Z × M) × ℝ => kap k R (e v.1.1 (cut v.2)) v.1.2)
    ((measurable_kap k R).comp ((he.comp (measurable_fst.fst.prodMk measurable_snd)).prodMk
      measurable_fst.snd))

end

end MathlibExt.KhesinClosed
