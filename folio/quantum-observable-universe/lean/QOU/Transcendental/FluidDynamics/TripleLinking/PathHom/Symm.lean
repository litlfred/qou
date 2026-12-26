import QOU.Transcendental.FluidDynamics.TripleLinking.PathHom.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.PathHom.Refl

/-!
# Additive functions of paths: `symm`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.PathHom`.

Archimedean step: T2 `symm`

-- Ref: R. Brown, *Topology and Groupoids*, chapter 6.
-/

set_option autoImplicit false

open Set Topology

namespace QOU.TripleLinking

namespace PathHom

variable {U A : Type*} [TopologicalSpace U] [AddCommGroup A] (F : PathHom U A)

lemma symm {x y : U} (γ : Path x y) : F.val γ.symm = -F.val γ := by
  have h1 := F.trans γ γ.symm
  rw [← F.htp ⟨Path.Homotopy.reflTransSymm γ⟩, F.refl] at h1
  exact (neg_eq_of_add_eq_zero_right h1.symm).symm

end PathHom

end QOU.TripleLinking
