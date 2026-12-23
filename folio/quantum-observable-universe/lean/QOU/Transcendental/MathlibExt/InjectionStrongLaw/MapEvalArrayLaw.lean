import Mathlib.MeasureTheory.Integral.Bochner.Basic
import Mathlib.Probability.Independence.InfinitePi
import MathlibExt.InjectionPairs
import QOU.Transcendental.MathlibExt.InjectionStrongLaw.Defs

/-!
# Sums over injections: the strong law

Archimedean step: T3 `map_eval_arrayLaw`

-- Ref: [blitvic2012-clt] §3, proof of Theorem 2 (arXiv:1205.4003v1)
-/

open MeasureTheory Filter Topology
open InjectionPairs

namespace InjectionStrongLaw

variable (ν : MeasureTheory.Measure ℝ) [IsProbabilityMeasure ν]

/-- Each coordinate has law `ν`. -/
theorem map_eval_arrayLaw (s : OffDiagPair) : (arrayLaw ν).map (fun y => y s) = ν :=
  (measurePreserving_eval_infinitePi (fun _ : OffDiagPair => ν) s).map_eq

end InjectionStrongLaw
