import QOU.Transcendental.MathlibExt.KhesinClosed.CircleMap.IsVarTurnEq

/-!
# The circle map of a small loop in a space with a chart onto `ℝ³`: `circleMap_of_mem`

One step towards `windingNo_const`; see `CircleMap.lean`.

Archimedean step: T2 circleMap_of_mem
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set Real
open QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

variable {M : Type*} [TopologicalSpace M]

/-- The circle map of the curve `η` in the chart `k`, extended by `1`. -/
noncomputable def circleMap (k : OpenPartialHomeomorph M E3) (a : ℝ) (η : ℝ → E3) : M → Circle :=
  k.source.mulIndicator fun x => phase a η (k x)

variable {k : OpenPartialHomeomorph M E3} {a : ℝ} {η η' : ℝ → E3}

lemma circleMap_of_mem {x : M} (hx : x ∈ k.source) : circleMap k a η x = phase a η (k x) :=
  mulIndicator_of_mem hx _

end MathlibExt.KhesinClosed
