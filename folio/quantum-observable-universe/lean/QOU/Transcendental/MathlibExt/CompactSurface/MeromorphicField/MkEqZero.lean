import QOU.Transcendental.MathlibExt.CompactSurface.MeromorphicField.MkSurjective

/-!
# The field of meromorphic functions on a Riemann surface: `mk_eq_zero`

One step towards `regular_spec`; see `MeromorphicField.lean`.

Archimedean step: T3 mk_eq_zero
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
universe u
open Set Filter Topology
open scoped Manifold ContDiff

namespace CompactSurface

variable (X : Type u) [TopologicalSpace X] [ChartedSpace ℂ X]
variable {X}

section field

variable [T1Space X] [PreconnectedSpace X] [Nonempty X]

theorem mk_eq_zero {f : merFun X} : mk f = 0 ↔ f ∈ nullIdeal X := Ideal.Quotient.eq_zero_iff_mem

end field

end CompactSurface
