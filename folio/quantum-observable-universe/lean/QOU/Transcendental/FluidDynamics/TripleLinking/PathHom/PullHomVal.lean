import QOU.Transcendental.FluidDynamics.TripleLinking.PathHom.Defs

/-!
# Additive functions of paths: `pullHom_val`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.PathHom`.

Archimedean step: T2 `pullHom_val`

-- Ref: R. Brown, *Topology and Groupoids*, chapter 6.
-/

set_option autoImplicit false

open Set Topology

namespace QOU.TripleLinking

namespace PathHom

variable {U A : Type*} [TopologicalSpace U] [AddCommGroup A] (F : PathHom U A)

lemma pullHom_val {C : Type*} [TopologicalSpace C] {f : C → U} (hf : Continuous f) {x y : C} (γ : Path x y) : (F.pullHom hf).val γ = F.val (γ.map hf) := rfl

end PathHom

end QOU.TripleLinking
