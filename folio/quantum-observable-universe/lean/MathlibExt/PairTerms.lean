import MathlibExt.GeneratedByStrands

/-!
# The terms two bodies can have

`X = a ⊗ (b ⊗ e)` and `X' = a' ⊗ (b' ⊗ e')` are bodies with one factor in each of three sectors. The
double braiding of `X` with `X'` is what one does to the other when it goes around it once.

* `braiding_split`, `doubleBraiding_split`: two factors. If the cross pairs are transparent, the double
  braiding of the products is the product of the double braidings, up to exchanging the middle factors.
* `pair_terms`: three independent sectors. The double braiding is the product of one factor for each
  sector, with no mixed factor.
* `transparent_of_vacuum`: what the vacuum builds is transparent to everything.
* `pair_terms_neutral`: if the third factor of one body is built from the vacuum, the third sector
  contributes the identity to the pair.
* `line_pair_scalar`: for `m` and `n` copies of a line whose double braiding is `z`, the pair factor is
  the scalar `z ^ (m * n)`.

The braiding is not assumed symmetric, and only the cross pairs named in a statement are transparent.
-/

set_option autoImplicit false

namespace MathlibExt.ForceOfAStrand

open CategoryTheory MonoidalCategory BraidedCategory MathlibExt.MugerCentre

universe v u w

variable {C : Type u} [Category.{v} C] [MonoidalCategory C] [BraidedCategory C]

/-- **One crossing splits.** If `a` and `x'` are transparent, `a ⊗ x` crosses `a' ⊗ x'` as `a` crosses
`a'` and `x` crosses `x'`, after the middle factors are exchanged. -/
theorem braiding_split {a x a' x' : C} (h : Transparent a x') :
    (β_ (a ⊗ x) (a' ⊗ x')).hom ≫ tensorμ a' x' a x
      = tensorμ a x a' x' ≫ ((β_ a a').hom ⊗ₘ (β_ x x').hom) := by
  have h' : (β_ a x').hom ≫ (β_ x' a).hom = 𝟙 _ := h
  have k {Z : C} (g : a' ⊗ (a ⊗ x') ⊗ x ⟶ Z) :
      a' ◁ (β_ a x').hom ▷ x ≫ a' ◁ (β_ x' a).hom ▷ x ≫ g = g := by
    rw [← MonoidalCategory.whiskerLeft_comp_assoc, ← comp_whiskerRight, h']; simp
  have c {Z : C} (g : a' ⊗ (x' ⊗ a) ⊗ x ⟶ Z) : a' ◁ (α_ x' a x).hom ≫ (α_ a' x' (a ⊗ x)).inv ≫
      (α_ a' x' (a ⊗ x)).hom ≫ a' ◁ (α_ x' a x).inv ≫ g = g := by simp
  simp only [tensorμ, braiding_tensor_left_hom, braiding_tensor_right_hom, tensorHom_def,
    MonoidalCategory.whiskerLeft_comp, comp_whiskerRight, Category.assoc, c, k]
  monoidal

/-- **Going around splits.** If the cross pairs are transparent, the double braiding of two products is
the product of the double braidings, after the middle factors are exchanged. -/
theorem doubleBraiding_split {a x a' x' : C} (h : Transparent a x') (h' : Transparent x a') :
    doubleBraiding (a ⊗ x) (a' ⊗ x') ≫ tensorμ a x a' x'
      = tensorμ a x a' x' ≫ (doubleBraiding a a' ⊗ₘ doubleBraiding x x') := by
  unfold doubleBraiding
  rw [Category.assoc, braiding_split (transparent_symm h'), ← Category.assoc, braiding_split h,
    Category.assoc, tensorHom_comp_tensorHom]

/-- The exchange of middle factors, for three factors. It is an isomorphism. -/
def sortSectors (a b e a' b' e' : C) :
    (a ⊗ (b ⊗ e)) ⊗ (a' ⊗ (b' ⊗ e')) ≅ (a ⊗ a') ⊗ ((b ⊗ b') ⊗ (e ⊗ e')) where
  hom := tensorμ a (b ⊗ e) a' (b' ⊗ e') ≫ (a ⊗ a') ◁ tensorμ b e b' e'
  inv := (a ⊗ a') ◁ tensorδ b e b' e' ≫ tensorδ a (b ⊗ e) a' (b' ⊗ e')
  hom_inv_id := by
    rw [Category.assoc, ← Category.assoc (_ ◁ _), ← MonoidalCategory.whiskerLeft_comp]; simp
  inv_hom_id := by
    rw [Category.assoc, ← Category.assoc (tensorδ _ _ _ _), tensorδ_tensorμ, Category.id_comp,
      ← MonoidalCategory.whiskerLeft_comp, tensorδ_tensorμ, MonoidalCategory.whiskerLeft_id]

/-- Transparency of a product with an object. -/
theorem transparent_tensor_left {X Y Z : C} (hX : Transparent X Z) (hY : Transparent Y Z) :
    Transparent (X ⊗ Y) Z :=
  transparent_symm (transparent_tensor_right (transparent_symm hX) (transparent_symm hY))

/-- **Three factors.** With the six cross pairs transparent, a pair of bodies has one factor for each
sector and no other. -/
theorem doubleBraiding_three {a b e a' b' e' : C}
    (h₁ : Transparent a b') (h₂ : Transparent a e') (h₃ : Transparent b a') (h₄ : Transparent e a')
    (h₅ : Transparent b e') (h₆ : Transparent e b') :
    doubleBraiding (a ⊗ (b ⊗ e)) (a' ⊗ (b' ⊗ e')) ≫ (sortSectors a b e a' b' e').hom
      = (sortSectors a b e a' b' e').hom ≫
        (doubleBraiding a a' ⊗ₘ (doubleBraiding b b' ⊗ₘ doubleBraiding e e')) := by
  have s := doubleBraiding_split (transparent_tensor_right h₁ h₂) (transparent_tensor_left h₃ h₄)
  have t := doubleBraiding_split h₅ h₆
  dsimp only [sortSectors]
  rw [← Category.assoc, s, Category.assoc, Category.assoc]
  congr 1
  rw [← id_tensorHom, tensorHom_comp_tensorHom, tensorHom_comp_tensorHom, t]
  simp

/-- `e` is a summand of what the vacuum builds: it is transparent to everything. -/
theorem transparent_of_vacuum [Preadditive C] [MonoidalPreadditive C] {e : C}
    (h : InSector (𝟙_ C) (𝟙_ C) e) (Z : C) : Transparent Z e := by
  have u : Transparent Z (𝟙_ C) := transparent_symm (transparent_unit_left Z)
  induction h with
  | vacuum => exact u
  | strand => exact u
  | dual => exact u
  | tensor _ _ a b => exact transparent_tensor_right a b
  | summand _ _ i p j r e a b => exact transparent_summand a b i p j r e

section Sectors

variable [Preadditive C] [MonoidalPreadditive C]

omit [MonoidalPreadditive C] in
/-- **The terms of a pair.** Let the sectors of `L`, `V` and `W` be independent in pairs, and let two
bodies each have one factor in each sector. Then what one body does to the other is one factor for each
sector: there is no mixed term. -/
theorem pair_terms {L L' V V' W W' : C} (hLV : Independent L L' V V') (hLW : Independent L L' W W')
    (hVW : Independent V V' W W') {a a' b b' e e' : C}
    (ha : InSector L L' a) (ha' : InSector L L' a') (hb : InSector V V' b) (hb' : InSector V V' b')
    (he : InSector W W' e) (he' : InSector W W' e') :
    doubleBraiding (a ⊗ (b ⊗ e)) (a' ⊗ (b' ⊗ e')) ≫ (sortSectors a b e a' b' e').hom
      = (sortSectors a b e a' b' e').hom ≫
        (doubleBraiding a a' ⊗ₘ (doubleBraiding b b' ⊗ₘ doubleBraiding e e')) :=
  doubleBraiding_three (hLV.transparent ha hb') (hLW.transparent ha he')
    (transparent_symm (hLV.transparent ha' hb)) (transparent_symm (hLW.transparent ha' he))
    (hVW.transparent hb he') (transparent_symm (hVW.transparent hb' he))

/-- **Neutral bodies have no term in the sector they are neutral in.** If the factor of one body in the
sector of `W` is built from the vacuum, the pair has no factor from `W`. -/
theorem pair_terms_neutral {L L' V V' W W' : C} (hLV : Independent L L' V V')
    (hLW : Independent L L' W W') (hVW : Independent V V' W W') {a a' b b' e e' : C}
    (ha : InSector L L' a) (ha' : InSector L L' a') (hb : InSector V V' b) (hb' : InSector V V' b')
    (he : InSector W W' e) (he' : InSector W W' e') (n : InSector (𝟙_ C) (𝟙_ C) e') :
    doubleBraiding (a ⊗ (b ⊗ e)) (a' ⊗ (b' ⊗ e')) ≫ (sortSectors a b e a' b' e').hom
      = (sortSectors a b e a' b' e').hom ≫
        (doubleBraiding a a' ⊗ₘ (doubleBraiding b b' ⊗ₘ 𝟙 (e ⊗ e'))) := by
  rw [pair_terms hLV hLW hVW ha ha' hb hb' he he',
    show doubleBraiding e e' = 𝟙 _ from transparent_of_vacuum n e]

variable {R : Type w} [CommRing R] [Linear R C] [MonoidalLinear R C]

/-- **The term of a line is a number.** If `L` meets itself by the scalar `z`, then `m` copies of `L`
meet `n` copies by `z ^ (m * n)`: the exponent is the product of the two charges. -/
theorem line_pair_scalar {L : C} {z : R}
    (h : doubleBraiding L L = z • 𝟙 _) (m n : ℕ) :
    doubleBraiding (copies L m) (copies L n) = (z ^ (m * n)) • 𝟙 _ := by
  have one : ∀ k : ℕ, doubleBraiding L (copies L k) = (z ^ k) • 𝟙 _ := by
    intro k
    induction k with
    | zero => simpa using doubleBraiding_unit L
    | succ k ih => rw [pow_succ']; exact scalar_tensor h ih
  induction n with
  | zero => simpa using doubleBraiding_unit (copies L m)
  | succ n ih =>
    rw [Nat.mul_succ, pow_add, mul_comm]
    exact scalar_tensor (doubleBraiding_symm_scalar (one m)) ih

end Sectors

end MathlibExt.ForceOfAStrand
