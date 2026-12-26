import QOU.Transcendental.MathlibExt.CompactSurface.MeromorphicField.OrdAtCongr

/-!
# The field of meromorphic functions on a Riemann surface: `ord_mk`

One step towards `regular_spec`; see `MeromorphicField.lean`.

Archimedean step: T3 ord_mk
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
universe u
open Set Filter Topology
open scoped Manifold ContDiff

namespace CompactSurface

variable (X : Type u) [TopologicalSpace X] [ChartedSpace ℂ X]
variable {X}

/-- **The order at `x`**, with the value `0` at `0`. -/
noncomputable def ord (x : X) (F : Mero X) : ℤ :=
  Quotient.liftOn' F (fun f => (ordAt (chartAt ℂ x) f x).untop₀) fun f g h => by
    have h1 : f - g ∈ nullIdeal X := (Submodule.quotientRel_def _).1 h
    have h2 := ordAt_congr (f := f) (g := g) (x := x) ((h1 x).mono fun y => sub_eq_zero.1)
    change (ordAt (chartAt ℂ x) f x).untop₀ = (ordAt (chartAt ℂ x) g x).untop₀
    rw [h2]

section connected

variable [T1Space X] [PreconnectedSpace X] [Nonempty X]

theorem ord_mk (x : X) (f : merFun X) : ord x (mk f) = (ordAt (chartAt ℂ x) f x).untop₀ := rfl

end connected

end CompactSurface
