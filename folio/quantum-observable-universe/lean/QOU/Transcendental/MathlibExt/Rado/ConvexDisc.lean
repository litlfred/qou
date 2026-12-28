/-
Copyright (c) 2026 Quantum Observable Universe Contributors.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.MathlibExt.Rado.JordanDisc
import Schoenflies.ArcComplementPrep
import Schoenflies.SquareMover
import Mathlib.Analysis.Convex.GaugeRescale

/-!
# `MathlibExt.Rado.ConvexDisc` — closed Jordan regions onto convex bodies, boundary prescribed

Bean `qou-0nr6`, step P2 of the Radó plan, in the form the assembly step needs. Let `C` be a
Jordan curve and `P` a compact convex set in the plane with nonempty interior. Every
homeomorphism of `C` onto the boundary of `P` extends to a homeomorphism of the closed region
`C ∪ inside C` onto `P`.

The proof moves `P` onto the closed unit square by a homeomorphism of the whole plane (the
gauge rescaling of `Mathlib.Analysis.Convex.GaugeRescale`, used twice), and then applies the
Jordan–Schoenflies theorem of `schoenflies-lean` in its boundary-extension form
(`Schoenflies.square_reduction`).

When `P` is a convex polygon, the prescribed boundary map decides where the chosen points of
`C` go. This is how a region cut out by cross-cuts becomes a fan of triangles in step S3.

No axiom, no `sorry`.
-/

namespace MathlibExt.Rado

open Set Schoenflies Metric

/-- The closed square is convex: it is an intersection of four half-planes. -/
theorem convex_closedSquare (c : Plane) (r : ℝ) : Convex ℝ (Plane.closedSquare c r) := by
  rw [Plane.closedSquare_eq_inter]
  have h0 : IsLinearMap ℝ (fun x : Plane => x 0) :=
    (EuclideanSpace.proj (𝕜 := ℝ) (0 : Fin 2)).isLinear
  have h1 : IsLinearMap ℝ (fun x : Plane => x 1) :=
    (EuclideanSpace.proj (𝕜 := ℝ) (1 : Fin 2)).isLinear
  exact ((convex_halfSpace_ge h0 _).inter (convex_halfSpace_le h0 _)).inter
    ((convex_halfSpace_ge h1 _).inter (convex_halfSpace_le h1 _))

/-- The boundary of the unit square together with its inside is the closed unit square. -/
theorem frontier_union_inside_closedSquare :
    frontier (Plane.closedSquare (0 : Plane) 1) ∪ inside (frontier (Plane.closedSquare 0 1))
      = Plane.closedSquare 0 1 := by
  rw [inside_frontier_closedSquare, Plane.frontier_closedSquare]
  ext x
  simp only [mem_union, mem_setOf_eq, Plane.openSquare, Plane.closedSquare]
  constructor
  · rintro (h | h)
    · exact h.le
    · exact h.le
  · intro h
    rcases h.lt_or_eq with h | h
    · exact Or.inr h
    · exact Or.inl h

/-- A compact convex set with nonempty interior is carried onto the closed unit square, and its
boundary onto the boundary of the square, by a homeomorphism of the plane. -/
theorem exists_homeomorph_convex_closedSquare {P : Set Plane} (hc : Convex ℝ P)
    (hcl : IsClosed P) (hb : Bornology.IsBounded P) (hne : (interior P).Nonempty) :
    ∃ G : Plane ≃ₜ Plane, G '' P = Plane.closedSquare 0 1 ∧
      G '' frontier P = frontier (Plane.closedSquare 0 1) := by
  obtain ⟨h, -, h2, h3⟩ := exists_homeomorph_image_interior_closure_frontier_eq_unitBall hc hne hb
  have hsq : (interior (Plane.closedSquare (0 : Plane) 1)).Nonempty := by
    refine ⟨0, ?_⟩
    rw [Plane.interior_closedSquare]
    show Plane.supDist 0 0 < 1
    simp [Plane.supDist, Plane.supNorm]
  obtain ⟨k, -, k2, k3⟩ := exists_homeomorph_image_interior_closure_frontier_eq_unitBall
    (convex_closedSquare 0 1) hsq (Plane.isBounded_closedSquare 0 1)
  refine ⟨h.trans k.symm, ?_, ?_⟩
  · rw [show ⇑(h.trans k.symm) = k.symm ∘ h from rfl, image_comp, ← hcl.closure_eq, h2, ← k2,
      (Plane.isClosed_closedSquare 0 1).closure_eq]
    exact k.toEquiv.symm_image_image _
  · rw [show ⇑(h.trans k.symm) = k.symm ∘ h from rfl, image_comp, h3, ← k3]
    exact k.toEquiv.symm_image_image _

/-- **Schoenflies onto a convex body, with the boundary map prescribed.** -/
theorem exists_homeomorph_convex_extending {C P : Set Plane} (hC : IsJordanCurve C)
    (hc : Convex ℝ P) (hcl : IsClosed P) (hb : Bornology.IsBounded P)
    (hne : (interior P).Nonempty) (φ : ↥C ≃ₜ ↥(frontier P)) :
    ∃ Φ : ↥(C ∪ inside C) ≃ₜ ↥P,
      ∀ (x : Plane) (hx : x ∈ C), (Φ ⟨x, Or.inl hx⟩ : Plane) = φ ⟨x, hx⟩ := by
  obtain ⟨G, hGP, hGF⟩ := exists_homeomorph_convex_closedSquare hc hcl hb hne
  have hQ : IsJordanCurve (frontier (Plane.closedSquare (0 : Plane) 1)) :=
    isJordanCurve_frontier_closedSquare 0 one_pos
  let GF : ↥(frontier P) ≃ₜ ↥(frontier (Plane.closedSquare (0 : Plane) 1)) :=
    (G.image (frontier P)).trans (Homeomorph.setCongr hGF)
  obtain ⟨f, g, hfg, hf⟩ := exists_isHomeoOn_of_homeomorph (φ.trans GF)
  obtain ⟨F, F', hFF, hEq⟩ := square_reduction squareExtension hC hQ hfg
  let GP : ↥P ≃ₜ ↥(Plane.closedSquare (0 : Plane) 1) :=
    (G.image P).trans (Homeomorph.setCongr hGP)
  refine ⟨(homeomorphOfIsHomeoOn hFF).trans
    ((Homeomorph.setCongr frontier_union_inside_closedSquare).trans GP.symm), fun x hx => ?_⟩
  have hφP : (φ ⟨x, hx⟩ : Plane) ∈ P :=
    hcl.frontier_subset (φ ⟨x, hx⟩).2
  have hmem : F x ∈ Plane.closedSquare (0 : Plane) 1 :=
    frontier_union_inside_closedSquare ▸ hFF.mapsTo (Or.inl hx)
  have key : GP.symm ⟨F x, hmem⟩ = ⟨φ ⟨x, hx⟩, hφP⟩ := by
    rw [Homeomorph.symm_apply_eq]
    apply Subtype.ext
    show F x = _
    rw [hEq hx, hf x hx]
    rfl
  exact congrArg Subtype.val key

end MathlibExt.Rado
