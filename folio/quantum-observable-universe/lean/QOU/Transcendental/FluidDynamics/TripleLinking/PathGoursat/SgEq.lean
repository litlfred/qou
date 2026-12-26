import QOU.Transcendental.FluidDynamics.TripleLinking.PathGoursat.Defs

/-!
# Goursat's argument for additive functions of paths: `sg_eq`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.PathGoursat`.

Archimedean step: T2 `sg_eq`

-- Ref: E. Goursat, *Sur la définition générale des fonctions analytiques, d'après Cauchy*, Trans. AMS 1 (1900), 14–16.
-/

set_option autoImplicit false

open Set Topology Filter

namespace QOU.TripleLinking

namespace PathHom

variable {V A : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V] [AddCommGroup A] {U : Set V} (F : PathHom U A)

variable {F}

lemma sg_eq {a b : U} (h : segment ℝ (a : V) b ⊆ U) : F.sg a b = F.val (segP h) :=
  letI : Unique (segment ℝ (a : V) b ⊆ U) := ⟨⟨h⟩, fun _ => rfl⟩
  finsum_unique _

end PathHom

end QOU.TripleLinking
