/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Schoenflies.VectorMove
import BraidKnotOctonion.Topology.PL.Schoenflies.GlueDisc
import BraidKnotOctonion.Topology.PL.Schoenflies.Surgery

set_option autoImplicit false

/-!
# Small moves of the vertices of a triangulated surface

* `isStandard_image_iff`: a piecewise-linear homeomorphism of space does not change whether a set is standard.
* `Triangles.exists_move`: for a triangulated surface and any displacement `d` of its vertices, for all small
  `t ≥ 0` a piecewise-linear homeomorphism of space carries each triangle to the triangle with the vertices
  moved by `t • d`.
* `Triangles.isStandard_move`: so the moved surface is standard if the first one is.
-/

namespace QOU.MathlibExt.PL

open Finset

/-- **Being standard does not change under a piecewise-linear homeomorphism of space.** -/
lemma isStandard_image_iff {ι : Type} [Fintype ι] {b : AffineBasis ι ℝ (Fin 3 → ℝ)}
    {H : (Fin 3 → ℝ) ≃ (Fin 3 → ℝ)} (hH : IsPLHomeo ℝ H) {A : Set (Fin 3 → ℝ)} :
    IsStandard b (H '' A) ↔ IsStandard b A := by
  constructor
  · rintro ⟨K, hK, h⟩
    exact ⟨H.trans K, hH.trans hK, by rw [← h, Set.image_image]; rfl⟩
  · rintro ⟨K, hK, h⟩
    refine ⟨H.symm.trans K, hH.symm.trans hK, ?_⟩
    rw [← h, Set.image_image]
    simp

variable {S : Type} [Fintype S]

/-- **Small moves of the vertices of a triangulated surface.** -/
theorem Triangles.exists_move (Q : Triangles S) (d : (Fin 3 → ℝ) → Fin 3 → ℝ) :
    ∃ δ > 0, ∀ t : ℝ, 0 ≤ t → t < δ → ∃ H : (Fin 3 → ℝ) ≃ (Fin 3 → ℝ), IsPLHomeo ℝ H ∧
      ∀ s, H '' convexHull ℝ (Set.range (Q.P s)) =
        convexHull ℝ (Set.range fun k => Q.P s k + t • d (Q.P s k)) := by
  rcases isEmpty_or_nonempty S with hS | hS
  · exact ⟨1, one_pos, fun t _ _ => ⟨Equiv.refl _, ⟨IsPL.id ℝ, IsPL.id ℝ⟩, fun s => isEmptyElim s⟩⟩
  obtain ⟨δ, h0, h⟩ := exists_vector_move (s := fun s => univ.image (Q.tri s)) Q.meets fun v => d v.1
  refine ⟨δ, h0, fun t ht0 ht => ?_⟩
  obtain ⟨H, hH, hb⟩ := h t ht0 ht
  refine ⟨H, hH, fun s => ?_⟩
  have e : (Set.range fun k => Q.P s k + t • d (Q.P s k)) =
      (fun v : {x // x ∈ Q.vts} => v.1 + t • d v.1) '' (univ.image (Q.tri s) : Set _) := by
    rw [coe_image, coe_univ, Set.image_univ, ← Set.range_comp]; rfl
  rw [e, ← Q.image_tri]
  ext x
  rw [mem_hull_iff]
  constructor
  · rintro ⟨y, hy, rfl⟩
    obtain ⟨w, hw, rfl⟩ := mem_hull_iff.1 hy
    exact ⟨w, hw, (hb s w hw).symm⟩
  · rintro ⟨w, hw, rfl⟩
    exact ⟨_, mem_hull_iff.2 ⟨w, hw, rfl⟩, hb s w hw⟩

/-- **A small move of the vertices keeps a standard surface standard.** -/
theorem Triangles.isStandard_move {ι : Type} [Fintype ι] {b : AffineBasis ι ℝ (Fin 3 → ℝ)}
    {Q : Triangles S} (hQ : IsStandard b (area ℝ Q.P univ)) (d : (Fin 3 → ℝ) → Fin 3 → ℝ) :
    ∃ δ > 0, ∀ t : ℝ, 0 ≤ t → t < δ →
      IsStandard b (area ℝ (fun s k => Q.P s k + t • d (Q.P s k)) univ) := by
  obtain ⟨δ, h0, h⟩ := Q.exists_move d
  refine ⟨δ, h0, fun t ht0 ht => ?_⟩
  obtain ⟨H, hH, hs⟩ := h t ht0 ht
  have e : area ℝ (fun s k => Q.P s k + t • d (Q.P s k)) univ = H '' area ℝ Q.P univ := by
    unfold area
    simp only [Set.image_iUnion, hs]
  rw [e]
  exact (isStandard_image_iff hH).2 hQ

end QOU.MathlibExt.PL
