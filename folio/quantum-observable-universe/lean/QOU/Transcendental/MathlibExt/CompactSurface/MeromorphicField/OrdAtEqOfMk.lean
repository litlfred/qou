import QOU.Transcendental.MathlibExt.CompactSurface.MeromorphicField.OrdAlgebraMap

/-!
# The field of meromorphic functions on a Riemann surface: `ordAt_eq_of_mk`

One step towards `regular_spec`; see `MeromorphicField.lean`.

Archimedean step: T3 ordAt_eq_of_mk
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

/-- The local behaviour of a class. -/
theorem ordAt_eq_of_mk {f : merFun X} {F : Mero X} (h : mk f = F) (hF : F ≠ 0) (x : X) :
    ordAt (chartAt ℂ x) f x = (ord x F : ℤ) := by subst h; exact coe_ord hF x

end connected

end CompactSurface
