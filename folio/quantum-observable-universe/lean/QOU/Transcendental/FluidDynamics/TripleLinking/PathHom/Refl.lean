import QOU.Transcendental.FluidDynamics.TripleLinking.PathHom.Defs

/-!
# Additive functions of paths: `refl`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.PathHom`.

Archimedean step: T2 `refl`

-- Ref: R. Brown, *Topology and Groupoids*, chapter 6.
-/

set_option autoImplicit false

open Set Topology

namespace QOU.TripleLinking

namespace PathHom

variable {U A : Type*} [TopologicalSpace U] [AddCommGroup A] (F : PathHom U A)

lemma refl (x : U) : F.val (Path.refl x) = 0 := by
  have h1 := F.trans (Path.refl x) (Path.refl x)
  rw [F.htp ⟨Path.Homotopy.reflTrans (Path.refl x)⟩] at h1
  exact left_eq_add.1 h1

end PathHom

end QOU.TripleLinking
