import QOU.Transcendental.MathlibExt.KhesinClosed.Cones.ExistsDensityGe

/-!
# Cones over spread points: `measurable_indicator_chart`

One step towards `fam_cone`; see `Cones.lean`.

Archimedean step: T2 measurable_indicator_chart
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
lemma measurable_indicator_chart (k : OpenPartialHomeomorph M R3) (r : ℝ) :
    Measurable ((chartCBall k r).indicator k) := by
  refine measurable_of_restrict_of_restrict_compl (measurableSet_chartCBall k r) ?_ ?_
  · have h3 : (chartCBall k r).domRestrict ((chartCBall k r).indicator k) =
        (chartCBall k r).domRestrict k := funext fun x => indicator_of_mem x.2 _
    rw [h3]
    exact (k.continuousOn.mono inter_subset_left).domRestrict.measurable
  · have h3 : (chartCBall k r)ᶜ.domRestrict ((chartCBall k r).indicator k) = fun _ => 0 :=
      funext fun x => indicator_of_notMem x.2 _
    rw [h3]
    exact measurable_const

end

end

end MathlibExt.KhesinClosed
