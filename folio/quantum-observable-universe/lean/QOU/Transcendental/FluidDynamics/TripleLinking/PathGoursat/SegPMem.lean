import QOU.Transcendental.FluidDynamics.TripleLinking.PathGoursat.Defs

/-!
# Goursat's argument for additive functions of paths: `segP_mem`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.PathGoursat`.

Archimedean step: T2 `segP_mem`

-- Ref: E. Goursat, *Sur la définition générale des fonctions analytiques, d'après Cauchy*, Trans. AMS 1 (1900), 14–16.
-/

set_option autoImplicit false

open Set Topology Filter

namespace QOU.TripleLinking

namespace PathHom

variable {V A : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V] [AddCommGroup A] {U : Set V} (F : PathHom U A)

lemma segP_mem {a b : U} (h : segment ℝ (a : V) b ⊆ U) (t : unitInterval) : (segP h t : V) ∈ segment ℝ (a : V) b := by
  rw [segment_eq_image_lineMap]; exact ⟨t, t.2, rfl⟩

end PathHom

end QOU.TripleLinking
