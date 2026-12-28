import QOU.Transcendental.MathlibExt.KhesinClosed.RandomMiss
import Mathlib.Probability.Independence.Basic
import Mathlib.Probability.ConditionalProbability

/-!
# Random polygons: `map_pair`

One step towards `Net.mean_dbl_edge`; see `RandomPolygon.lean`.

Archimedean step: T2 the kernel `1/r²` is integrable
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set ProbabilityTheory
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

/-- Two coordinates of a product measure. -/
lemma map_pair {ι X : Type*} [Fintype ι] [MeasurableSpace X] {m : ι → Measure X}
    [∀ i, IsProbabilityMeasure (m i)] {i j : ι} (hij : i ≠ j) :
    MeasurePreserving (fun v : ι → X => (v i, v j)) (Measure.pi m) ((m i).prod (m j)) := by
  have h1 : iIndepFun (fun i (v : ι → X) => v i) (Measure.pi m) :=
    iIndepFun_pi (X := fun _ => id) fun i => aemeasurable_id
  have h2 := (indepFun_iff_map_prod_eq_prod_map_map (measurable_pi_apply i).aemeasurable
    (measurable_pi_apply j).aemeasurable).1 (h1.indepFun hij)
  refine ⟨(measurable_pi_apply i).prodMk (measurable_pi_apply j), h2.trans ?_⟩
  rw [(measurePreserving_eval m i).map_eq, (measurePreserving_eval m j).map_eq]

end

end MathlibExt.KhesinClosed
