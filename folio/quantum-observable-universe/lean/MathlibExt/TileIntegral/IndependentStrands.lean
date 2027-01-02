import MathlibExt.StrandsSplit

/-!
# A crossing of two independent strands is a phase

Two strands `X` and `Y` are side by side if every process of `X ⊗ Y` is a combination of processes of `X` beside processes of
`Y`. By `MathlibExt.StrandsSplit.separated_iff_split` this holds for strands of two kinds that are separated by the vacuum,
so for strands with independent parameters. If also each strand alone has only the multiples of the identity, then every
process of `X ⊗ Y` is a multiple of the identity (`scalar_of_split`). The full turn of `X` about `Y` is then a phase
(`fullTurn_eq_phase`). No quantum passes from one strand to the other, so such a crossing has no tile. In the state sum of a
diagram only crossings of strands of one kind have tiles.
-/

set_option autoImplicit false

namespace MathlibExt.TileIntegral

open CategoryTheory MonoidalCategory BraidedCategory MathlibExt.StrandsSplit
open scoped TensorProduct

universe v u w

variable {C : Type u} [Category.{v} C] [MonoidalCategory C] [Preadditive C] (R : Type w) [CommRing R] [Linear R C]
  [MonoidalPreadditive C] [MonoidalLinear R C]

theorem scalar_of_split {X Y : C} (h : Function.Surjective (sideBySide R X X Y Y)) (hX : ∀ f : X ⟶ X, ∃ r : R, f = r • 𝟙 X)
    (hY : ∀ f : Y ⟶ Y, ∃ r : R, f = r • 𝟙 Y) (φ : X ⊗ Y ⟶ X ⊗ Y) : ∃ r : R, φ = r • 𝟙 (X ⊗ Y) := by
  obtain ⟨t, rfl⟩ := h φ
  induction t with
  | tmul f g =>
    obtain ⟨r, rfl⟩ := hX f
    obtain ⟨s, rfl⟩ := hY g
    refine ⟨r * s, ?_⟩
    rw [← TensorProduct.smul_tmul', TensorProduct.tmul_smul, map_smul, map_smul, sideBySide_tmul, id_tensorHom_id, smul_smul]
  | add a b ha hb =>
    obtain ⟨r, hr⟩ := ha
    obtain ⟨s, hs⟩ := hb
    exact ⟨r + s, by rw [map_add, hr, hs, add_smul]⟩

/-- **The full turn of two independent strands is a phase.** -/
theorem fullTurn_eq_phase [BraidedCategory C] {X Y : C} (h : Function.Surjective (sideBySide R X X Y Y))
    (hX : ∀ f : X ⟶ X, ∃ r : R, f = r • 𝟙 X) (hY : ∀ f : Y ⟶ Y, ∃ r : R, f = r • 𝟙 Y) :
    ∃ r : R, (β_ X Y).hom ≫ (β_ Y X).hom = r • 𝟙 (X ⊗ Y) :=
  scalar_of_split R h hX hY _

end MathlibExt.TileIntegral
