import QOU.Transcendental.MathlibExt.KhesinClosed.Cones.MeasurableIndicatorChart

/-!
# Cones over spread points: `measurableSet_chart_preimage`

One step towards `fam_cone`; see `Cones.lean`.

Archimedean step: T2 measurableSet_chart_preimage
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal NNReal
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}

section

variable {M : Type*} [TopologicalSpace M] [ChartedSpace H M]
variable [IsManifold I ∞ M] [MeasurableSpace M] [BorelSpace M] {μ : ThreeForm I M} {ν : Measure M}

omit [ChartedSpace H M] [IsManifold I ∞ M] in
lemma measurableSet_chart_preimage (k : OpenPartialHomeomorph M R3) (r : ℝ) {N : Set R3}
    (hN : MeasurableSet N) : MeasurableSet (k.source ∩ k ⁻¹' (N ∩ {z | nrm z ≤ r})) := by
  have h1 := (measurableSet_chartCBall k r)
  have h2 := h1.inter (measurable_indicator_chart k r hN)
  convert h2 using 1
  ext x
  constructor
  · rintro ⟨a, b, d⟩
    have h3 : x ∈ chartCBall k r := ⟨a, d⟩
    exact ⟨h3, by rw [mem_preimage, indicator_of_mem h3]; exact b⟩
  · rintro ⟨h3, b⟩
    rw [mem_preimage, indicator_of_mem h3] at b
    exact ⟨h3.1, b, h3.2⟩

end

end

end MathlibExt.KhesinClosed
