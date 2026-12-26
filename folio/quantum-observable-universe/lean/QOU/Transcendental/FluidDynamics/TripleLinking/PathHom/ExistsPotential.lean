import QOU.Transcendental.FluidDynamics.TripleLinking.PathHom.Defs

/-!
# Additive functions of paths: `exists_potential`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.PathHom`.

Archimedean step: T2 `exists_potential`

-- Ref: R. Brown, *Topology and Groupoids*, chapter 6.
-/

set_option autoImplicit false

open Set Topology

namespace QOU.TripleLinking

namespace PathHom

variable {U A : Type*} [TopologicalSpace U] [AddCommGroup A] (F : PathHom U A)

/-- **On a simply connected space there is a potential.** -/
theorem exists_potential [SimplyConnectedSpace U] : ∃ g : U → A, ∀ {x y : U} (γ : Path x y), F.val γ = g y - g x := by
  obtain ⟨b⟩ : Nonempty U := inferInstance
  refine ⟨fun x => F.val (PathConnectedSpace.somePath b x), fun {x y} γ => ?_⟩
  rw [eq_sub_iff_add_eq, add_comm, ← F.trans]
  exact F.htp (SimplyConnectedSpace.paths_homotopic _ _)

end PathHom

end QOU.TripleLinking
