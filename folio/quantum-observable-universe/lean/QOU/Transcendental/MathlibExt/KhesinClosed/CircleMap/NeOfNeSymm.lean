import QOU.Transcendental.MathlibExt.KhesinClosed.CircleMap.CircleMapOfNotMem

/-!
# The circle map of a small loop in a space with a chart onto `ℝ³`: `ne_of_ne_symm`

One step towards `windingNo_const`; see `CircleMap.lean`.

Archimedean step: T2 ne_of_ne_symm
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set Real
open QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

variable {M : Type*} [TopologicalSpace M]
variable {k : OpenPartialHomeomorph M E3} {a : ℝ} {η η' : ℝ → E3}

lemma ne_of_ne_symm {x : M} (hx : x ∈ k.source) {z : E3}
    (h : x ≠ k.symm z) : k x ≠ z := fun e => h (by rw [← e, k.left_inv hx])

end MathlibExt.KhesinClosed
