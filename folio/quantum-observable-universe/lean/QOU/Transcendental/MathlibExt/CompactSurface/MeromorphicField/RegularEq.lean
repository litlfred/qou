import QOU.Transcendental.MathlibExt.CompactSurface.MeromorphicField.MkRep

/-!
# The field of meromorphic functions on a Riemann surface: `regular_eq`

One step towards `regular_spec`; see `MeromorphicField.lean`.

Archimedean step: T3 regular_eq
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

/-- A representative that is holomorphic where the order is not negative. -/
noncomputable def regular (F : Mero X) (y : X) : ℂ :=
  if 0 ≤ ord y F then toMeromorphicNFAt (fun w => (rep F : X → ℂ) ((chartAt ℂ y).symm w))
    (chartAt ℂ y y) (chartAt ℂ y y) else 0

theorem regular_eq {F : Mero X} {x : X} (h : ord x F < 0) : regular F x = 0 :=
  if_neg (not_le.2 h)

end connected

end CompactSurface
