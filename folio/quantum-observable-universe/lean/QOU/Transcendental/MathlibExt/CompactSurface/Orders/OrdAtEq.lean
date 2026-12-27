import QOU.Transcendental.MathlibExt.CompactSurface.Orders.OrdAtComp

/-!
# Orders do not depend on the coordinate: `ordAt_eq`

One step towards `ordAt_comp`; see `Orders.lean`.

Archimedean step: T3 ordAt_eq
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
universe u
open Set Filter Topology
open scoped Manifold ContDiff

namespace CompactSurface

variable {X : Type u} [TopologicalSpace X] [ChartedSpace ℂ X] {Y : Type u} [TopologicalSpace Y]
  [ChartedSpace ℂ Y]

/-- The order does not depend on the coordinate. -/
theorem ordAt_eq {e e' : OpenPartialHomeomorph X ℂ} (he : e.MDifferentiable 𝓘(ℂ) 𝓘(ℂ))
    (he' : e'.MDifferentiable 𝓘(ℂ) 𝓘(ℂ)) {x : X} (hx : x ∈ e.source) (hx' : x ∈ e'.source)
    {f : X → ℂ} (hf : MerAt e' f x) : MerAt e f x ∧ ordAt e f x = ordAt e' f x :=
  ordAt_comp he he' (φ := id) (φ' := id) (fun _ => mdifferentiableAt_id)
    (fun _ => mdifferentiableAt_id) (fun _ => rfl) hx hx' hf

end CompactSurface
