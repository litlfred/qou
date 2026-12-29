import QOU.Transcendental.MathlibExt.KhesinClosed.LinkStable
import Mathlib.Topology.ContinuousMap.SecondCountableSpace

/-!
# The linking number is a measurable function of the loops: `countable_ratTimes`

One step towards `measurableSet_link`; see `LinkMeasurable.lean`.

Archimedean step: T1 countable_ratTimes
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal NNReal
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking
  MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

variable {M : Type*} [MetricSpace M] {Z : Type*} [MeasurableSpace Z]

/-- The rational times in the unit interval. -/
def ratTimes : Set ℝ := Icc 0 1 ∩ range ((↑) : ℚ → ℝ)

lemma countable_ratTimes : ratTimes.Countable := (countable_range _).mono inter_subset_right

end MathlibExt.KhesinClosed
