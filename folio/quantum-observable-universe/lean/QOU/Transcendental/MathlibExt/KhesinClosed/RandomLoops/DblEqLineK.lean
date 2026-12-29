import QOU.Transcendental.MathlibExt.KhesinClosed.RandomLoops.ScatterMeanLine

/-!
# Random curves that are spread out over the manifold: `dbl_eq_lineK`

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
variable [IsManifold I ∞ M] {μ : ThreeForm I M} [IsFiniteMeasure ν] [SFinite P] [SFinite P']

omit [ChartedSpace H M] [CompactSpace M] [IsManifold I ∞ M] [IsFiniteMeasure ν] in
/-- The double integral as an integral over the second curve. -/
lemma dbl_eq_lineK {a e : ℝ → M} (ha : ContinuousOn a (Icc 0 1)) (he : ContinuousOn e (Icc 0 1))
    (k : OpenPartialHomeomorph M R3) (R : ℝ) :
    dbl k R a e = ∫⁻ t in Icc (0 : ℝ) 1, lineK k R a (e (cut t)) := by
  have h1 : Measurable fun t => a (cut t) := (ha.comp_continuous continuous_cut cut_mem).measurable
  have h2 : Measurable fun t => e (cut t) := (he.comp_continuous continuous_cut cut_mem).measurable
  rw [dbl_cut, lintegral_lintegral_swap]
  · rfl
  · exact ((measurable_kap k R).comp ((h1.comp measurable_fst).prodMk
      (h2.comp measurable_snd))).aemeasurable

end

end MathlibExt.KhesinClosed
