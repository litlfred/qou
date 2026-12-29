import QOU.Transcendental.MathlibExt.KhesinClosed.CircleMap.CircleMapOfMem

/-!
# The circle map of a small loop in a space with a chart onto `ℝ³`: `circleMap_of_notMem`

One step towards `windingNo_const`; see `CircleMap.lean`.

Archimedean step: T2 circleMap_of_notMem
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set Real
open QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

variable {M : Type*} [TopologicalSpace M]
variable {k : OpenPartialHomeomorph M E3} {a : ℝ} {η η' : ℝ → E3}

lemma circleMap_of_notMem {x : M} (hx : x ∉ k.source) : circleMap k a η x = 1 :=
  mulIndicator_of_notMem hx _

end MathlibExt.KhesinClosed
