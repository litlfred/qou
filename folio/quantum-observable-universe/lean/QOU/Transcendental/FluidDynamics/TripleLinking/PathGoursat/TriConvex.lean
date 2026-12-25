import QOU.Transcendental.FluidDynamics.TripleLinking.PathGoursat.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.PathGoursat.TriPMem
import QOU.Transcendental.FluidDynamics.TripleLinking.PathGoursat.TriVal

/-!
# Goursat's argument for additive functions of paths: `tri_convex`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.PathGoursat`.

Archimedean step: T2 `tri_convex`

-- Ref: E. Goursat, *Sur la définition générale des fonctions analytiques, d'après Cauchy*, Trans. AMS 1 (1900), 14–16.
-/

set_option autoImplicit false

open Set Topology Filter

namespace QOU.TripleLinking

namespace PathHom

variable {V A : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V] [AddCommGroup A] {U : Set V} (F : PathHom U A)

variable {F}

lemma tri_convex {C : Set V} (hC : Convex ℝ C) (hU : C ⊆ U) {a b c : U} (ha : (a : V) ∈ C) (hb : (b : V) ∈ C) (hc : (c : V) ∈ C) : F.tri a b c = 0 := by
  have h : SidesIn a b c := ⟨(hC.segment_subset ha hb).trans hU, (hC.segment_subset hb hc).trans hU, (hC.segment_subset hc ha).trans hU⟩
  rw [tri_val h, F.eq_of_convex hC hU _ (Path.refl a) (triP_mem h hC ha hb hc) fun _ => ha, F.refl]

end PathHom

end QOU.TripleLinking
