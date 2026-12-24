import QOU.Transcendental.FluidDynamics.TripleLinking.PathGoursat.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.PathGoursat.SegPMem

/-!
# Goursat's argument for additive functions of paths: `triP_mem`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.PathGoursat`.

Archimedean step: T2 `triP_mem`

-- Ref: E. Goursat, *Sur la définition générale des fonctions analytiques, d'après Cauchy*, Trans. AMS 1 (1900), 14–16.
-/

set_option autoImplicit false

open Set Topology Filter

namespace QOU.TripleLinking

namespace PathHom

variable {V A : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V] [AddCommGroup A] {U : Set V} (F : PathHom U A)

variable {F}

lemma triP_mem {a b c : U} (h : SidesIn a b c) {C : Set V} (hC : Convex ℝ C) (ha : (a : V) ∈ C) (hb : (b : V) ∈ C) (hc : (c : V) ∈ C) (t : unitInterval) :
    ((((segP h.1).trans (segP h.2.1)).trans (segP h.2.2)) t : V) ∈ C := by
  have : ∀ {x y : U} (hxy : segment ℝ (x : V) y ⊆ U), (x : V) ∈ C → (y : V) ∈ C → range (segP hxy) ⊆ Subtype.val ⁻¹' C := by
    rintro x y hxy hx hy _ ⟨t, rfl⟩; exact hC.segment_subset hx hy (segP_mem _ t)
  have key : range (((segP h.1).trans (segP h.2.1)).trans (segP h.2.2)) ⊆ Subtype.val ⁻¹' C := by
    rw [Path.trans_range, Path.trans_range]
    exact union_subset (union_subset (this _ ha hb) (this _ hb hc)) (this _ hc ha)
  exact key ⟨t, rfl⟩

end PathHom

end QOU.TripleLinking
