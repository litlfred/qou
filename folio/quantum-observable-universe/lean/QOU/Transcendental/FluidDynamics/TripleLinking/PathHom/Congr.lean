import QOU.Transcendental.FluidDynamics.TripleLinking.PathHom.Defs

/-!
# Additive functions of paths: `congr`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.PathHom`.

Archimedean step: T2 `congr`

-- Ref: R. Brown, *Topology and Groupoids*, chapter 6.
-/

set_option autoImplicit false

open Set Topology

namespace QOU.TripleLinking

namespace PathHom

variable {U A : Type*} [TopologicalSpace U] [AddCommGroup A] (F : PathHom U A)

/-- Two paths with the same values have the same `val`. -/
lemma congr {x y x' y' : U} {γ : Path x y} {γ' : Path x' y'} (h : ∀ t, γ t = γ' t) : F.val γ = F.val γ' := by
  have hx : x = x' := by rw [← γ.source, h, γ'.source]
  have hy : y = y' := by rw [← γ.target, h, γ'.target]
  subst hx hy
  exact congrArg _ (Path.ext (funext h))

end PathHom

end QOU.TripleLinking
