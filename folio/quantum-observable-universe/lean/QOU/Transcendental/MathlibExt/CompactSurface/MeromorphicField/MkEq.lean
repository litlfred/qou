import QOU.Transcendental.MathlibExt.CompactSurface.MeromorphicField.MkEqZero

/-!
# The field of meromorphic functions on a Riemann surface: `mk_eq`

One step towards `regular_spec`; see `MeromorphicField.lean`.

Archimedean step: T3 mk_eq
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

theorem mk_eq {f g : merFun X} :
    mk f = mk g ↔ ∀ x, ∀ᶠ y in 𝓝[≠] x, (f : X → ℂ) y = (g : X → ℂ) y := by
  refine (Ideal.Quotient.eq (I := nullIdeal X)).trans ?_
  refine forall_congr' fun x => eventually_congr (Eventually.of_forall fun y => ?_)
  exact sub_eq_zero

end field

end CompactSurface
