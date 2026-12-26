import Mathlib.Probability.Independence.InfinitePi
import MathlibExt.InjectionPairs

/-!
# Sums over injections: the strong law

-- Ref: [blitvic2012-clt] §3, proof of Theorem 2 (arXiv:1205.4003v1)
-/

open MeasureTheory ProbabilityTheory Filter Topology
open InjectionPairs

namespace InjectionStrongLaw

variable (ν : MeasureTheory.Measure ℝ) [IsProbabilityMeasure ν]

/-- The law of an array of i.i.d. variables indexed by unordered pairs. -/
noncomputable abbrev arrayLaw : MeasureTheory.Measure (OffDiagPair → ℝ) := Measure.infinitePi fun _ : OffDiagPair => ν

end InjectionStrongLaw
