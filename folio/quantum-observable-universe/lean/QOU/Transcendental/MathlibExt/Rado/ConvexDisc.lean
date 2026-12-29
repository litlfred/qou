/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.ConvexDisc.ExistsHomeomorphConvexClosedSquare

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

The earlier results, one per module, are in `ConvexDisc/`.

Archimedean step: T3 `exists_homeomorph_convex_extending`
-/

namespace MathlibExt.Rado

open Set Schoenflies Metric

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
