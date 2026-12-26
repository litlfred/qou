import QOU.Transcendental.MathlibExt.CompactSurface.MeromorphicField.CoeOrd

/-!
# The field of meromorphic functions on a Riemann surface: `ord_zero`

One step towards `regular_spec`; see `MeromorphicField.lean`.

Archimedean step: T3 ord_zero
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

theorem ord_zero (x : X) : ord x (0 : Mero X) = 0 := by
  have h : ordAt (chartAt ℂ x) ((0 : merFun X) : X → ℂ) x = ⊤ :=
    meromorphicOrderAt_eq_top_iff.2 (Eventually.of_forall fun _ => rfl)
  change (ordAt (chartAt ℂ x) ((0 : merFun X) : X → ℂ) x).untop₀ = 0
  rw [h]; rfl

end connected

end CompactSurface
