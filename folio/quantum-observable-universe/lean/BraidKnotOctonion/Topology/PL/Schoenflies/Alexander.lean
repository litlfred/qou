/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Schoenflies.Corners

set_option autoImplicit false

/-!
# A polyhedral sphere bounds a ball

Alexander's theorem (1924, *On the subdivision of 3-space by a polyhedron*): a triangulated sphere `S` in space divides it into
two sides. One piecewise-linear homeomorphism of space carries the closed inside onto a simplex and the closed outside onto the
closed outside of that simplex. So the inside is a ball with boundary `S`.

This file does not say that the homeomorphism is the identity far away. `CompactMove.lean` proves that one can choose it so
(`Triangles.TriSphere.exists_compact`). Then it extends to space with a point at infinity, and there the outside of `S` is a
piecewise-linear ball too. `SphereTriangulation.lean` proves that each piecewise-linear 2-sphere is a triangulated sphere.

* `mem_outside_iff` — the closed outside of a simplex.
* `Triangles.TriSphere.exists_sides` — the two sides of a triangulated sphere.
-/

namespace QOU.MathlibExt.PL

open Set Shelling

section Outside

variable {E ι : Type} [AddCommGroup E] [Module ℝ E] [Fintype ι] (b : AffineBasis ι ℝ E)

/-- The **closed outside** of the simplex on `b`: some barycentric coordinate is not positive. -/
def outside : Set E := {y | ∃ i, b.coord i y ≤ 0}

lemma mem_simplexBd_iff [DecidableEq ι] {y : E} : y ∈ simplexBd b ↔ (∀ i, 0 ≤ b.coord i y) ∧ ∃ i, b.coord i y = 0 := by
  constructor
  · intro h
    obtain ⟨i, h⟩ := mem_iUnion.1 h
    obtain ⟨h1, h2⟩ := (mem_facet_iff b i y).1 h
    exact ⟨h2, i, h1⟩
  · rintro ⟨h2, i, h1⟩
    exact mem_iUnion.2 ⟨i, (mem_facet_iff b i y).2 ⟨h1, h2⟩⟩

lemma hull_union_outside : convexHull ℝ (range b) ∪ outside b = univ := by
  refine eq_univ_of_forall fun y => ?_
  rw [mem_union, b.convexHull_eq_nonneg_coord]
  by_cases h : ∀ i, 0 ≤ b.coord i y
  · exact Or.inl h
  · obtain ⟨i, hi⟩ := not_forall.1 h
    exact Or.inr ⟨i, (not_le.1 hi).le⟩

lemma hull_inter_outside [DecidableEq ι] : convexHull ℝ (range b) ∩ outside b = simplexBd b := by
  ext y
  rw [mem_inter_iff, b.convexHull_eq_nonneg_coord, mem_simplexBd_iff]
  exact ⟨fun ⟨h, i, hi⟩ => ⟨h, i, le_antisymm hi (h i)⟩, fun ⟨h, i, hi⟩ => ⟨h, i, hi.le⟩⟩

end Outside

variable {T : Type} [Fintype T] [DecidableEq T] {Q : Triangles T}

/-- **A polyhedral sphere in space bounds a ball** (Alexander 1924). Let `S` be a triangulated sphere in space. Then space is the
union of two sets `X` and `Y` that meet exactly in `S`. The set `X` is a ball with boundary `S`. One piecewise-linear homeomorphism
of space carries `X` onto a given simplex, `Y` onto its closed outside, and `S` onto its boundary. -/
theorem Triangles.TriSphere.exists_sides (hQ : Q.TriSphere) (b : AffineBasis (Option (Option (Fin 2))) ℝ (Fin 3 → ℝ)) :
    ∃ X Y : Set (Fin 3 → ℝ), X ∪ Y = univ ∧ X ∩ Y = area ℝ Q.P Finset.univ ∧ IsBallPair ℝ 3 X (area ℝ Q.P Finset.univ) ∧
      ∃ H : (Fin 3 → ℝ) ≃ (Fin 3 → ℝ), IsPLHomeo ℝ H ∧ H '' X = convexHull ℝ (range b) ∧ H '' Y = outside b ∧
        H '' area ℝ Q.P Finset.univ = simplexBd b := by
  obtain ⟨H, hH, hS⟩ := hQ.isStandard b
  have h1 := H.image_preimage (convexHull ℝ (range b))
  refine ⟨H ⁻¹' convexHull ℝ (range b), H ⁻¹' outside b, ?_, ?_, ?_, H, hH, h1, H.image_preimage _, hS⟩
  · rw [← preimage_union, hull_union_outside, preimage_univ]
  · rw [← preimage_inter, hull_inter_outside, ← hS, preimage_image_eq _ H.injective]
  · exact (isBallPair_simplex b (Equiv.optionCongr (finSuccEquiv 2).symm)).of_image hH h1 hS

end QOU.MathlibExt.PL
