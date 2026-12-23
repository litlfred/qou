import QOU.BraidsAndKnots.AssociatorLaws.Hexagon

/-!
# The twist of the deformed braided category

Bean `qou-tnz5`. Let `t` be an infinitesimal braiding of an additive symmetric monoidal category
`C`. An **infinitesimal twist** (`InfTwist`) is a natural endomorphism `c` of the identity with
`c_{X⊗Y} = c_X ⊗ 1 + 1 ⊗ c_Y + 2 t_{X,Y}`. For modules over a metric Lie algebra it is the action of
the quadratic Casimir element.

The half-twist rule of an associator turns `c` into a natural automorphism `θ_X = e(−c_X)`
(`twist`), and `θ` is a twist of the deformed braiding: `θ_{X⊗Y}` is the double braiding followed by
`θ_X ⊗ θ_Y` (`twist_tensor`). The four terms of `c_{X⊗Y}` commute, so `e` turns the sum into a
product, and `e(−t)²` is the double braiding (`braid_braid`).

Base ring (§7c): none; `C` is an additive category. Sorry-free.

-- Ref: [kassel1995] Quantum Groups, Ch. XX
-/

universe v u

namespace QOU.KZ.AssociatorLaws

open CategoryTheory MonoidalCategory AdmFamily

variable {C : Type u} [Category.{v} C] [Preadditive C] [MonoidalCategory C]
  [MonoidalPreadditive C] [SymmetricCategory C]

/-- An **infinitesimal twist** of an infinitesimal braiding. -/
structure InfTwist (I : InfBraiding C) where
  /-- The endomorphism `c_X`. -/
  c : ∀ X : C, End X
  /-- Naturality. -/
  natural : ∀ {X Y : C} (f : X ⟶ Y), (show X ⟶ X from c X) ≫ f = f ≫ (show Y ⟶ Y from c Y)
  /-- `c_{X⊗Y} = c_X ⊗ 1 + 1 ⊗ c_Y + 2 t_{X,Y}`. -/
  tensor : ∀ X Y : C, c (X ⊗ Y) =
    whiskerRightHom X Y (c X) + whiskerLeftHom X Y (c Y) + (I.t X Y + I.t X Y)

variable (Ψ : CatAssociator C) {I : InfBraiding C} (T : InfTwist I)

/-- **The double braiding** of the deformed category is `e(−t)²`. -/
theorem braid_braid (X Y : C) : (braid Ψ I X Y).hom ≫ (braid Ψ I Y X).hom =
    E Ψ (-I.t X Y) ≫ E Ψ (-I.t X Y) := by
  have h : (β_ X Y).hom ≫ E Ψ (-I.t Y X) = E Ψ (-I.t X Y) ≫ (β_ X Y).hom :=
    slide_e (β_ X Y) _ _ (by rw [← conj_neg, I.symm])
  change (E Ψ (-I.t X Y) ≫ (β_ X Y).hom) ≫ E Ψ (-I.t Y X) ≫ (β_ Y X).hom = _
  rw [Category.assoc, reassoc_of% h, SymmetricCategory.symmetry, Category.comp_id]

/-- The twist `θ_X = e(−c_X)`. -/
def twist (X : C) : X ≅ X where
  hom := E Ψ (-T.c X)
  inv := E Ψ (T.c X)
  hom_inv_id := Ψ.mul_neg (X := X) (T.c X)
  inv_hom_id := Ψ.neg_mul (X := X) (T.c X)

/-- The twist is natural. -/
theorem twist_natural {X Y : C} (f : X ⟶ Y) :
    (twist Ψ T X).hom ≫ f = f ≫ (twist Ψ T Y).hom :=
  Ψ.e_comp f (-(T.c X : X ⟶ X)) (-(T.c Y : Y ⟶ Y)) (by
    rw [Preadditive.neg_comp, Preadditive.comp_neg]; exact congrArg _ (T.natural f))

/-- **The twist is balanced**: `θ_{X⊗Y}` is the double braiding followed by `θ_X ⊗ θ_Y`. -/
theorem twist_tensor (X Y : C) : (twist Ψ T (X ⊗ Y)).hom =
    ((braid Ψ I X Y).hom ≫ (braid Ψ I Y X).hom) ≫
      ((twist Ψ T X).hom ⊗ₘ (twist Ψ T Y).hom) := by
  set a := whiskerRightHom X Y (T.c X) with ha
  set b := whiskerLeftHom X Y (T.c Y) with hb
  set t := I.t X Y with ht
  have hab : Commute a b := whisker_exchange (T.c X) (T.c Y)
  have hat : Commute a t := by
    have := I.natural (T.c X) (𝟙 Y)
    rw [tensorHom_id] at this
    exact this.symm
  have hbt : Commute b t := by
    have := I.natural (𝟙 X) (T.c Y)
    rw [id_tensorHom] at this
    exact this.symm
  have e1 : Ψ.e (X := X ⊗ Y) (-T.c (X ⊗ Y)) =
      Ψ.e (X := X ⊗ Y) (-b) * Ψ.e (X := X ⊗ Y) (-a) *
        (Ψ.e (X := X ⊗ Y) (-t) * Ψ.e (X := X ⊗ Y) (-t)) := by
    rw [← Ψ.add (X := X ⊗ Y) (Commute.refl (-t)),
      ← Ψ.add (X := X ⊗ Y) hab.symm.neg_left.neg_right, ← Ψ.add (X := X ⊗ Y)]
    · congr 1
      rw [T.tensor]
      abel
    · have h := hbt.neg_left.neg_right.add_left hat.neg_left.neg_right
      exact h.add_right h
  have wa : E Ψ (-T.c X) ▷ Y = E Ψ (-a) :=
    (Ψ.map (X := X) (Y := X ⊗ Y) _ (.right X Y) (-T.c X)).trans
      (congrArg (E Ψ) (map_neg (whiskerRightHom X Y) (T.c X)))
  have wb : X ◁ E Ψ (-T.c Y) = E Ψ (-b) :=
    (Ψ.map (X := Y) (Y := X ⊗ Y) _ (.left X Y) (-T.c Y)).trans
      (congrArg (E Ψ) (map_neg (whiskerLeftHom X Y) (T.c Y)))
  rw [braid_braid, MonoidalCategory.tensorHom_def]
  change E Ψ (-T.c (X ⊗ Y)) = _ ≫ E Ψ (-T.c X) ▷ Y ≫ X ◁ E Ψ (-T.c Y)
  rw [wa, wb]
  exact e1

end QOU.KZ.AssociatorLaws
