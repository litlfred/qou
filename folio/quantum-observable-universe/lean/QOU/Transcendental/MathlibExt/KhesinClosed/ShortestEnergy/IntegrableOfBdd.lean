import QOU.Transcendental.MathlibExt.KhesinClosed.GeodesicBounds
import QOU.Transcendental.MathlibExt.KhesinClosed.PatchCurve

/-!
# Shortest geodesics have the smallest energy in a chart: `integrable_of_bdd`

One step towards `geodesic_chart`; see `ShortestEnergy.lean`.

Archimedean step: T3 integrable_of_bdd
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set ENNReal
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected

namespace MathlibExt.KhesinClosed

noncomputable section

lemma integrable_of_bdd {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]
    [FiniteDimensional ℝ V] {a b : ℝ} {x : ℝ → V}
    (hx : AEStronglyMeasurable x (volume.restrict (Ioc a b))) {B : ℝ}
    (hB : ∀ᵐ t : ℝ, t ∈ Ioc a b → ‖x t‖ ≤ B) {F : V → ℝ} (hF : Continuous F) :
    IntegrableOn (fun t => F (x t)) (Ioc a b) := by
  haveI : IsFiniteMeasure (volume.restrict (Ioc a b)) :=
    ⟨by rw [Measure.restrict_apply_univ]; exact measure_Ioc_lt_top⟩
  obtain ⟨C, hC⟩ := (isCompact_closedBall (0 : V) B).exists_bound_of_continuousOn hF.continuousOn
  refine Integrable.of_bound (hF.comp_aestronglyMeasurable hx) C ?_
  filter_upwards [(ae_restrict_iff' measurableSet_Ioc).2 hB] with t ht
    using hC _ (mem_closedBall_zero_iff.2 ht)

end

end MathlibExt.KhesinClosed
