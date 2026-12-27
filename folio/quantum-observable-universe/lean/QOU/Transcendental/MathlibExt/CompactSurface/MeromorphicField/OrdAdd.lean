import QOU.Transcendental.MathlibExt.CompactSurface.MeromorphicField.OrdMul

/-!
# The field of meromorphic functions on a Riemann surface: `ord_add`

One step towards `regular_spec`; see `MeromorphicField.lean`.

Archimedean step: T3 ord_add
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

theorem ord_add (x : X) {F G : Mero X} (hF : F ≠ 0) (hG : G ≠ 0) (hFG : F + G ≠ 0) :
    min (ord x F) (ord x G) ≤ ord x (F + G) := by
  obtain ⟨f, rfl⟩ := mk_surjective F
  obtain ⟨g, rfl⟩ := mk_surjective G
  have h1 : min (ordAt (chartAt ℂ x) f x) (ordAt (chartAt ℂ x) g x) ≤
      ordAt (chartAt ℂ x) (f + g : merFun X) x := meromorphicOrderAt_add (f.2 x) (g.2 x)
  have h2 : mk (f + g) ≠ 0 := by rw [map_add]; exact hFG
  rw [coe_ord h2, coe_ord hF, coe_ord hG] at h1
  rw [← map_add]
  exact_mod_cast h1

end connected

end CompactSurface
