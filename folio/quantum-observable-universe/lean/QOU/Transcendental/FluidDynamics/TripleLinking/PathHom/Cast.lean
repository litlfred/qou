import QOU.Transcendental.FluidDynamics.TripleLinking.PathHom.Defs

/-!
# Additive functions of paths: `cast`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.PathHom`.

Archimedean step: T2 `cast`

-- Ref: R. Brown, *Topology and Groupoids*, chapter 6.
-/

set_option autoImplicit false

open Set Topology

namespace QOU.TripleLinking

namespace PathHom

variable {U A : Type*} [TopologicalSpace U] [AddCommGroup A] (F : PathHom U A)

lemma cast {x y x' y' : U} (γ : Path x y) (hx : x' = x) (hy : y' = y) : F.val (γ.cast hx hy) = F.val γ := by subst hx hy; rfl

end PathHom

end QOU.TripleLinking
