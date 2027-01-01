import QOU.BraidsAndKnots.AssociatorLaws.Hexagon

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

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
  natural : ∀ {X Y : C} (f : X ⟶ Y), (c X).asHom ≫ f = f ≫ (c Y).asHom
  /-- `c_{X⊗Y} = c_X ⊗ 1 + 1 ⊗ c_Y + 2 t_{X,Y}`. -/
  tensor : ∀ X Y : C, c (X ⊗ Y) =
    whiskerRightHom X Y (c X) + whiskerLeftHom X Y (c Y) + (I.t X Y + I.t X Y)

variable {Ψ : CatAssociator C} {I : InfBraiding C} (F : AdmFamily Ψ I) (T : InfTwist I)
  (hT : ∀ X : C, T.c X ∈ Ψ.Dom X)

/-- **The double braiding** of the deformed category is `e(−t)²`. -/
theorem braid_braid (X Y : C) : (braid F X Y).hom ≫ (braid F Y X).hom =
    E Ψ (-I.t X Y) ≫ E Ψ (-I.t X Y) := by
  have h : (β_ X Y).hom ≫ E Ψ (-I.t Y X) = E Ψ (-I.t X Y) ≫ (β_ X Y).hom :=
    slide_e (β_ X Y) _ _ (F.dom (neg_mem (F.t_mem _ _))) (F.dom (neg_mem (F.t_mem _ _)))
      (by rw [← conj_neg, I.symm])
  change (E Ψ (-I.t X Y) ≫ (β_ X Y).hom) ≫ E Ψ (-I.t Y X) ≫ (β_ Y X).hom = _
  rw [Category.assoc, reassoc_of% h, SymmetricCategory.symmetry, Category.comp_id]

/-- The twist `θ_X = e(−c_X)`. -/
def twist (X : C) : X ≅ X where
  hom := E Ψ (-T.c X)
  inv := E Ψ (T.c X)
  hom_inv_id := congrArg End.asHom (Ψ.mul_neg (X := X) (hT X))
  inv_hom_id := congrArg End.asHom (Ψ.neg_mul (X := X) (hT X))

/-- The twist is natural. -/
theorem twist_natural {X Y : C} (f : X ⟶ Y) :
    (twist T hT X).hom ≫ f = f ≫ (twist T hT Y).hom :=
  Ψ.e_comp f (-T.c X) (-T.c Y) (neg_mem (hT X)) (neg_mem (hT Y)) (by
    change (-(T.c X).asHom) ≫ f = f ≫ (-(T.c Y).asHom)
    rw [Preadditive.neg_comp, Preadditive.comp_neg]; exact congrArg _ (T.natural f))

/-- **The twist is balanced**: `θ_{X⊗Y}` is the double braiding followed by `θ_X ⊗ θ_Y`. -/
theorem twist_tensor (X Y : C) : (twist T hT (X ⊗ Y)).hom =
    ((braid F X Y).hom ≫ (braid F Y X).hom) ≫
      ((twist T hT X).hom ⊗ₘ (twist T hT Y).hom) := by
  set a := whiskerRightHom X Y (T.c X) with ha
  set b := whiskerLeftHom X Y (T.c Y) with hb
  set t := I.t X Y with ht
  have hab : Commute a b := End.ext (whisker_exchange (T.c X).asHom (T.c Y).asHom)
  have hat : Commute a t := by
    have := I.natural (T.c X).asHom (𝟙 Y)
    rw [tensorHom_id] at this
    exact End.ext this.symm
  have hbt : Commute b t := by
    have := I.natural (𝟙 X) (T.c Y).asHom
    rw [id_tensorHom] at this
    exact End.ext this.symm
  have da : a ∈ Ψ.Dom (X ⊗ Y) := Ψ.dom_map (X := X) (Y := X ⊗ Y) _ (.right X Y) (hT X)
  have db : b ∈ Ψ.Dom (X ⊗ Y) := Ψ.dom_map (X := Y) (Y := X ⊗ Y) _ (.left X Y) (hT Y)
  have dt : t ∈ Ψ.Dom (X ⊗ Y) := F.dom (F.t_mem X Y)
  have e1 : Ψ.e (X := X ⊗ Y) (-T.c (X ⊗ Y)) =
      Ψ.e (X := X ⊗ Y) (-b) * Ψ.e (X := X ⊗ Y) (-a) *
        (Ψ.e (X := X ⊗ Y) (-t) * Ψ.e (X := X ⊗ Y) (-t)) := by
    rw [← Ψ.add (X := X ⊗ Y) (neg_mem dt) (neg_mem dt) (Commute.refl (-t)),
      ← Ψ.add (X := X ⊗ Y) (neg_mem db) (neg_mem da) hab.symm.neg_left.neg_right,
      ← Ψ.add (X := X ⊗ Y) (add_mem (neg_mem db) (neg_mem da)) (add_mem (neg_mem dt) (neg_mem dt))]
    · congr 1
      rw [T.tensor]
      abel
    · have h := hbt.neg_left.neg_right.add_left hat.neg_left.neg_right
      exact h.add_right h
  have wa : E Ψ (-T.c X) ▷ Y = E Ψ (-a) :=
    (congrArg End.asHom
      (Ψ.map (X := X) (Y := X ⊗ Y) _ (.right X Y) (-T.c X) (neg_mem (hT X)))).trans
      (congrArg (E Ψ) (map_neg (whiskerRightHom X Y) (T.c X)))
  have wb : X ◁ E Ψ (-T.c Y) = E Ψ (-b) :=
    (congrArg End.asHom
      (Ψ.map (X := Y) (Y := X ⊗ Y) _ (.left X Y) (-T.c Y) (neg_mem (hT Y)))).trans
      (congrArg (E Ψ) (map_neg (whiskerLeftHom X Y) (T.c Y)))
  rw [braid_braid, MonoidalCategory.tensorHom_def]
  change E Ψ (-T.c (X ⊗ Y)) = _ ≫ E Ψ (-T.c X) ▷ Y ≫ X ◁ E Ψ (-T.c Y)
  rw [wa, wb]
  exact congrArg End.asHom e1

end QOU.KZ.AssociatorLaws
