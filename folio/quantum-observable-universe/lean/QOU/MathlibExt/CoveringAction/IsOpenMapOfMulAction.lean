import QOU.Transcendental.MathlibExt.CoveringAction.IsOpenImageOfMulAction

/-!
# CoveringAction: `isOpenMap_of_mulAction`

* `isOpenMap_of_mulAction`: the quotient by a group action is an open map.
-/

open CategoryTheory Opposite Simplicial Topology

universe u v

section Topological

variable {G : Type v} {E B : Type*} [Group G] [TopologicalSpace E] [TopologicalSpace B]
  [MulAction G E] [ContinuousConstSMul G E] {p : E → B}

/-- The quotient by a group action is an open map. -/
theorem isOpenMap_of_mulAction (hp : IsQuotientMap p)
    (orb : ∀ x y, p x = p y ↔ ∃ g : G, g • x = y) : IsOpenMap p := fun _ =>
  isOpen_image_of_mulAction hp orb

end Topological
