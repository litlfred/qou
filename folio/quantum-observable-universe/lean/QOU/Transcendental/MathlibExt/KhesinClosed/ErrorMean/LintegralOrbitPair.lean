import QOU.Transcendental.MathlibExt.KhesinClosed.ErrorMean.AeProdBound

/-!
# The mean of the error: `lintegral_orbit_pair`

One step towards `error_mean`; see `ErrorMean.lean`.

Archimedean step: T2 lintegral_orbit_pair
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal NNReal
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking
  MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M] [MeasurableSpace M] [BorelSpace M]
  {ν : Measure M} {k : OpenPartialHomeomorph M R3} {ρ : M → ℝ → M} {μ : ThreeForm I M}
  [CompactSpace M] [IsManifold I ∞ M] [SimplyConnectedSpace M]
variable [IsFiniteMeasure ν]

omit [BorelSpace M] [SimplyConnectedSpace M] in
/-- The mean of a function of two points of two orbits. -/
lemma lintegral_orbit_pair {φ ψ : M → M} (hφ : MeasurePreserving φ ν ν)
    (hψ : MeasurePreserving ψ ν ν) {F : M × M → ℝ≥0∞} (hF : Measurable F) :
    ∫⁻ p, F (φ p.1, ψ p.2) ∂(ν.prod ν) = ∫⁻ p, F p ∂(ν.prod ν) ∧
      ∫⁻ p, F (φ p.2, ψ p.1) ∂(ν.prod ν) = ∫⁻ p, F p ∂(ν.prod ν) :=
  ⟨(hφ.prod hψ).lintegral_comp hF,
    ((hφ.prod hψ).comp Measure.measurePreserving_swap).lintegral_comp hF⟩

end

end MathlibExt.KhesinClosed
