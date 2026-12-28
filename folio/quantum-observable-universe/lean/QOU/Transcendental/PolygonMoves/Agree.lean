import QOU.Core.PolygonMoves.Same
import QOU.Transcendental.PolygonMoves.AffineImage
import QOU.Transcendental.PolygonMoves.Run

/-!
# A certificate for two polygons gives a homeomorphism of space

* `exists_homeomorph_of_agree`: if two polygons agree after moves and affine maps, then there is a homeomorphism of space that takes the first one onto the second.

Archimedean step: T3 `exists_homeomorph_of_agree`
-/

set_option autoImplicit false

namespace QOU.Core.PolygonMoves

open Set

/-- **Polygons that agree after moves are related by a homeomorphism of space.** -/
theorem exists_homeomorph_of_agree {P Q : List Edge} {c : ℤ} {p q : List Pt} {ms ns : List Move} {A : Affine} (h : Agree P Q c p q ms ns A) :
    ∃ e : (Fin 3 → ℝ) ≃ₜ (Fin 3 → ℝ), e '' carrier ℝ P = carrier ℝ Q := by
  have same : ∀ {S T : List Edge}, SameEdges S T → carrier ℝ S = carrier ℝ T := by
    have : ∀ {S T : List Edge}, (∀ s ∈ S, s ∈ T ∨ (s.2, s.1) ∈ T) → carrier ℝ S ⊆ carrier ℝ T := by
      rintro S T h x ⟨s, hs, hx⟩
      rcases h s hs with h | h
      · exact ⟨s, h, hx⟩
      · exact ⟨_, h, (segment_symm ℝ _ _).subset hx⟩
    intro S T h
    exact (this h.1).antisymm (this h.2)
  obtain ⟨hc, hA, h1, h2, S, hS, T, hT, h3⟩ := h
  obtain ⟨e₁, he₁⟩ := exists_homeomorph_affine (Affine.scale c) (by
    have : (Affine.scale c).det = c ^ 3 := by simp [Affine.det, Affine.scale, dot, cross]; ring
    rw [this]; exact pow_ne_zero 3 hc)
  obtain ⟨e₂, he₂⟩ := exists_homeomorph_affine A hA
  obtain ⟨e₃, he₃⟩ := exists_homeomorph_of_run ms hS
  obtain ⟨e₄, he₄⟩ := exists_homeomorph_of_run ns hT
  refine ⟨((e₁.trans e₃).trans e₂.symm).trans e₄.symm, ?_⟩
  have k : ∀ (e : (Fin 3 → ℝ) ≃ₜ (Fin 3 → ℝ)) (s : Set (Fin 3 → ℝ)), e.symm '' (e '' s) = s := fun e s => by
    rw [← image_comp]; simp
  rw [Homeomorph.coe_trans, Homeomorph.coe_trans, Homeomorph.coe_trans, image_comp, image_comp, image_comp, he₁, same h1, he₃, same h3, ← he₂, k, ← he₄, k,
    ← same h2]

end QOU.Core.PolygonMoves
