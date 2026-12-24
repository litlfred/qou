import QOU.Transcendental.FluidDynamics.TripleLinking.PathGoursat.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.PathGoursat.SgEq

/-!
# Goursat's argument for additive functions of paths: `tri_val`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.PathGoursat`.

Archimedean step: T2 `tri_val`

-- Ref: E. Goursat, *Sur la définition générale des fonctions analytiques, d'après Cauchy*, Trans. AMS 1 (1900), 14–16.
-/

set_option autoImplicit false

open Set Topology Filter

namespace QOU.TripleLinking

namespace PathHom

variable {V A : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V] [AddCommGroup A] {U : Set V} (F : PathHom U A)

variable {F}

lemma tri_val {a b c : U} (h : SidesIn a b c) : F.tri a b c = F.val (((segP h.1).trans (segP h.2.1)).trans (segP h.2.2)) := by
  rw [F.trans, F.trans, tri, sg_eq h.1, sg_eq h.2.1, sg_eq h.2.2]

end PathHom

end QOU.TripleLinking
