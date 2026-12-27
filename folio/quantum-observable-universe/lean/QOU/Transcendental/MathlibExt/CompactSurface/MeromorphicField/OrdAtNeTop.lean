import QOU.Transcendental.MathlibExt.CompactSurface.MeromorphicField.OrdMk

/-!
# The field of meromorphic functions on a Riemann surface: `ordAt_ne_top`

One step towards `regular_spec`; see `MeromorphicField.lean`.

Archimedean step: T3 ordAt_ne_top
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

theorem ordAt_ne_top {f : merFun X} (h : f ∉ nullIdeal X) (x : X) :
    ordAt (chartAt ℂ x) f x ≠ ⊤ := by
  rw [ordAt, Ne, meromorphicOrderAt_eq_top_iff, eventually_coordinate (mem_chart_source ℂ x)
    (p := fun y => (f : X → ℂ) y = 0)]
  exact fun h' => h (mem_nullIdeal h')

end connected

end CompactSurface
