import QOU.Transcendental.MathlibExt.KhesinClosed.RandomLoops.ScatterComp

/-!
# Random curves that are spread out over the manifold: `measurable_cut'`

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
/-- A family of continuous curves that is measurable at each time is measurable. -/
lemma measurable_cut' {e : Z → ℝ → M} (h : ∀ t ∈ Icc (0 : ℝ) 1, Measurable fun z => e z t)
    (hc : ∀ z, ContinuousOn (e z) (Icc 0 1)) : Measurable fun w : Z × ℝ => e w.1 (cut w.2) := by
  have h1 := measurable_uncurry_of_continuous_of_measurable (u := fun (t : ℝ) z => e z (cut t))
    (fun z => (hc z).comp_continuous continuous_cut cut_mem) fun t => h _ (cut_mem t)
  exact h1.comp measurable_swap

end

end MathlibExt.KhesinClosed
