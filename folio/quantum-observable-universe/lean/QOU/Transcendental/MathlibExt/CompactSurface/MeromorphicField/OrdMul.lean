import QOU.Transcendental.MathlibExt.CompactSurface.MeromorphicField.OrdZero

/-!
# The field of meromorphic functions on a Riemann surface: `ord_mul`

One step towards `regular_spec`; see `MeromorphicField.lean`.

Archimedean step: T3 ord_mul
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

theorem ord_mul (x : X) {F G : Mero X} (hF : F ≠ 0) (hG : G ≠ 0) :
    ord x (F * G) = ord x F + ord x G := by
  obtain ⟨f, rfl⟩ := mk_surjective F
  obtain ⟨g, rfl⟩ := mk_surjective G
  have h1 : ordAt (chartAt ℂ x) (f * g : merFun X) x = _ + _ :=
    meromorphicOrderAt_mul (f.2 x) (g.2 x)
  have h2 : mk (f * g) ≠ 0 := by rw [map_mul]; exact mul_ne_zero hF hG
  have h3 : ordAt (chartAt ℂ x) (f * g : merFun X) x =
      ordAt (chartAt ℂ x) f x + ordAt (chartAt ℂ x) g x := h1
  rw [coe_ord h2, coe_ord hF, coe_ord hG] at h3
  rw [← map_mul]
  exact_mod_cast h3

end connected

end CompactSurface
