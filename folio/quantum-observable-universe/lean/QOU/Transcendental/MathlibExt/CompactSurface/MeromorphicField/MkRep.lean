import QOU.Transcendental.MathlibExt.CompactSurface.MeromorphicField.OrdAtEqOfMk

/-!
# The field of meromorphic functions on a Riemann surface: `mk_rep`

One step towards `regular_spec`; see `MeromorphicField.lean`.

Archimedean step: T3 mk_rep
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
universe u
open Set Filter Topology
open scoped Manifold ContDiff

namespace CompactSurface

variable (X : Type u) [TopologicalSpace X] [ChartedSpace ℂ X]
variable {X}

section connected

variable [T1Space X] [PreconnectedSpace X] [Nonempty X]

/-- A representative. -/
noncomputable def rep (F : Mero X) : merFun X := Quotient.out F

theorem mk_rep (F : Mero X) : mk (rep F) = F := Quotient.out_eq F

end connected

end CompactSurface
