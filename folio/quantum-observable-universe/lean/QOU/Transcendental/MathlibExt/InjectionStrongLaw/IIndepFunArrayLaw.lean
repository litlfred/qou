import Mathlib.MeasureTheory.Integral.Bochner.Basic
import Mathlib.Probability.Independence.InfinitePi
import MathlibExt.InjectionPairs
import QOU.Transcendental.MathlibExt.InjectionStrongLaw.Defs

/-!
# Sums over injections: the strong law

Archimedean step: T3 `iIndepFun_arrayLaw`

-- Ref: [blitvic2012-clt] §3, proof of Theorem 2 (arXiv:1205.4003v1)
-/

open MeasureTheory ProbabilityTheory Filter Topology
open InjectionPairs

namespace InjectionStrongLaw

variable (ν : MeasureTheory.Measure ℝ) [IsProbabilityMeasure ν]

/-- The coordinates of the array are independent. -/
theorem iIndepFun_arrayLaw : iIndepFun (fun (s : OffDiagPair) (y : OffDiagPair → ℝ) => y s) (arrayLaw ν) :=
  iIndepFun_infinitePi (X := fun _ x => x) fun _ => measurable_id

end InjectionStrongLaw
