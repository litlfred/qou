import QOU.Transcendental.MathlibExt.KhesinClosed.RandomLoops.ScatterRev

/-!
# Random curves that are spread out over the manifold: `Scatter.comp`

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

/-- **The curves at the image under measure-preserving maps.** -/
theorem Scatter.comp (ha : Scatter I P ν a) {Q : Type*} (π : Q → S) {φ : Q → Z' → Z}
    (hφ : ∀ q, MeasurePreserving (φ q) P' P) : Scatter I P' ν fun q z => a (π q) (φ q z) where
  smooth := fun q z => ha.smooth _ _
  meas := fun q t ht => (ha.meas _ t ht).comp (hφ q).measurable
  spread := by
    obtain ⟨C, hC, h1⟩ := ha.spread
    refine ⟨C, hC, fun q t ht A hA => ?_⟩
    have h2 := (hφ q).measure_preimage ((ha.meas (π q) t ht) hA).nullMeasurableSet
    exact h2.le.trans (h1 _ t ht A hA)
  speed := fun ℓ hℓ => by
    obtain ⟨C, hC, h1⟩ := ha.speed ℓ hℓ
    exact ⟨C, hC, fun q z => h1 _ _⟩
  equi := fun ε hε => by
    obtain ⟨δ, hδ, h1⟩ := ha.equi ε hε
    exact ⟨δ, hδ, fun q z => h1 _ _⟩

end

end MathlibExt.KhesinClosed
