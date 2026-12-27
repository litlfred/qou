import QOU.Transcendental.MathlibExt.CompactSurface.MeromorphicField.OrdAtNeTop

/-!
# The field of meromorphic functions on a Riemann surface: `coe_ord`

One step towards `regular_spec`; see `MeromorphicField.lean`.

Archimedean step: T3 coe_ord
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

theorem coe_ord {f : merFun X} (h : mk f ≠ 0) (x : X) :
    ordAt (chartAt ℂ x) f x = (ord x (mk f) : ℤ) := by
  rw [ord_mk, WithTop.coe_untop₀_of_ne_top (ordAt_ne_top (fun h' => h (mk_eq_zero.2 h')) x)]

end connected

end CompactSurface
