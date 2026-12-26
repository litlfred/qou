import QOU.Transcendental.MathlibExt.CompactSurface.MeromorphicField.MkEq

/-!
# The field of meromorphic functions on a Riemann surface: `ordAt_congr`

One step towards `regular_spec`; see `MeromorphicField.lean`.

Archimedean step: T3 ordAt_congr
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
universe u
open Set Filter Topology
open scoped Manifold ContDiff

namespace CompactSurface

variable (X : Type u) [TopologicalSpace X] [ChartedSpace ℂ X]
variable {X}

theorem ordAt_congr {f g : X → ℂ} {x : X} (h : ∀ᶠ y in 𝓝[≠] x, f y = g y) :
    ordAt (chartAt ℂ x) f x = ordAt (chartAt ℂ x) g x :=
  meromorphicOrderAt_congr ((eventually_coordinate (mem_chart_source ℂ x)).2 h)

end CompactSurface
