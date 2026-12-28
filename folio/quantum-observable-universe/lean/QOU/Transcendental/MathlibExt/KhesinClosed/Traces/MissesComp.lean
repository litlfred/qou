import QOU.Transcendental.MathlibExt.KhesinClosed.EndLoops

/-!
# Almost all pairs of closed orbits do not meet: `Misses.comp`

One step towards `ae_apart_crv`; see `Traces.lean`.

Archimedean step: T2 Misses.comp
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal NNReal
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking
  MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M] [MeasurableSpace M]
  {ν : Measure M} {k : OpenPartialHomeomorph M R3} {ρ : M → ℝ → M} {μ : ThreeForm I M}

/-- A curve off `m` meets almost none of the curves `c x`. -/
def Misses (I : ModelWithCorners ℝ KhesinCorrected.E3 H) {M : Type*} [MetricSpace M]
    [ChartedSpace H M] [MeasurableSpace M] (ν : Measure M) (m : M) (c : M → ℝ → M) : Prop :=
  ∀ e : ℝ → M, PiecewiseC1 I e 1 → (∀ t ∈ Icc (0 : ℝ) 1, e t ≠ m) → ∀ᵐ x ∂ν, Apart (c x) e

lemma Misses.comp {m : M} {c : M → ℝ → M} (h : Misses I ν m c) {φ : M → M}
    (hφ : MeasurePreserving φ ν ν) : Misses I ν m fun x => c (φ x) := fun e he hm =>
  hφ.quasiMeasurePreserving.ae (h e he hm)

end

end MathlibExt.KhesinClosed
