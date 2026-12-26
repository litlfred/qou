import MathlibExt.ModifiedTrace.LeftTrace

/-!
# Ambidextrous objects and the cyclicity of their partial traces

An object `J` is ambidextrous if the two partial traces of every endomorphism of `J ⊗ J` agree.
`IsAmbidextrous.cyclic`: then `tr_Z (u ≫ v) = tr_Z' (v ≫ u)` in `End J`, for `u : J ⊗ Z ⟶ J ⊗ Z'`
and `v : J ⊗ Z' ⟶ J ⊗ Z`. This needs no field, no simplicity and no linear structure.

The proof crosses `u` over `v` (`crossed`). The result is an endomorphism of `(J ⊗ Z) ⊗ (J ⊗ Z')`
whose two partial traces are `u ≫ v` and `v ≫ u`. Closing `Z` and `Z'` as well leaves an
endomorphism of `J ⊗ J`, closed on one side or on the other.

Reference: N. Geer, B. Patureau-Mirand, V. Turaev, *Modified quantum dimensions and re-normalized link
invariants*, Compos. Math. 145 (2009) (arXiv:0711.4229).
-/

set_option autoImplicit false

namespace MathlibExt

open CategoryTheory MonoidalCategory BraidedCategory BalancedCategory

namespace RibbonTrace

variable {C : Type*} [Category C] [MonoidalCategory C] [BraidedCategory C] [RightRigidCategory C]
  [RibbonCategory C]

/-- **An ambidextrous object**: the two partial traces of every endomorphism of `J ⊗ J` agree. -/
def IsAmbidextrous (J : C) : Prop := ∀ f : J ⊗ J ⟶ J ⊗ J, ptrL f = ptrR f

/-- Conjugating the closed strand does not change the partial trace. -/
theorem ptrR_conj {X Y Z : C} (e : Y ≅ Z) (f : X ⊗ Z ⟶ X ⊗ Z) :
    ptrR (X ◁ e.hom ≫ f ≫ X ◁ e.inv) = ptrR f := by
  rw [← Category.assoc, ptrR_comp_comm, ← MonoidalCategory.whiskerLeft_comp_assoc, e.inv_hom_id,
    whiskerLeft_id, Category.id_comp]

/-- Closing `B` and then `A` is closing `A ⊗ B`. -/
theorem ptrR_ptrR {X A B : C} (g : (X ⊗ A) ⊗ B ⟶ (X ⊗ A) ⊗ B) :
    ptrR (ptrR g) = ptrR ((α_ X A B).inv ≫ g ≫ (α_ X A B).hom) := by
  rw [ptrR_tensor]; simp

/-- Two morphisms `u : X ⟶ Y`, `v : Y ⟶ X` crossed over each other: an endomorphism of `X ⊗ Y`
whose two partial traces are `u ≫ v` and `v ≫ u`. -/
noncomputable def crossed {X Y : C} (u : X ⟶ Y) (v : Y ⟶ X) : X ⊗ Y ⟶ X ⊗ Y :=
  u ▷ Y ≫ (β_ Y Y).hom ≫ (v ≫ inv (twist X)) ▷ Y

theorem ptrR_crossed {X Y : C} (u : X ⟶ Y) (v : Y ⟶ X) : ptrR (crossed u v) = u ≫ v := by
  rw [crossed, ptrR_whiskerRight, ptrR_braiding, ← inv_twist_naturality]; simp

theorem ptrL_crossed {X Y : C} (u : X ⟶ Y) (v : Y ⟶ X) : ptrL (crossed u v) = v ≫ u := by
  have h : (β_ Y X).hom ≫ crossed u v ≫ (β_ Y X).inv =
      ((v ≫ inv (twist X)) ▷ X ≫ (β_ X X).hom ≫ u ▷ X) := by
    rw [crossed, ← Category.assoc, ← Category.assoc, Iso.comp_inv_eq]
    simp only [Category.assoc]
    rw [← braiding_naturality_right_assoc, ← braiding_naturality_right,
      ← braiding_naturality_left_assoc, whisker_exchange_assoc, ← braiding_naturality_right_assoc]
  rw [ptrL_eq_ptrR, h, ptrR_whiskerRight, ptrR_braiding]; simp

/-- **The key exchange**: if `J` is ambidextrous, an endomorphism of `(J ⊗ Z) ⊗ (J ⊗ Z')` may be
closed so as to leave either copy of `J` open, with the same result. -/
theorem IsAmbidextrous.exchange {J : C} (hJ : IsAmbidextrous J) {Z Z' : C}
    (T : (J ⊗ Z) ⊗ (J ⊗ Z') ⟶ (J ⊗ Z) ⊗ (J ⊗ Z')) : ptrR (ptrR T) = ptrR (ptrL T) := by
  let e : J ⊗ (Z ⊗ Z') ≅ Z ⊗ (J ⊗ Z') :=
    (α_ J Z Z').symm ≪≫ whiskerRightIso (β_ J Z) Z' ≪≫ α_ Z J Z'
  let e' : J ⊗ (Z ⊗ Z') ≅ Z' ⊗ (J ⊗ Z) := (α_ J Z Z').symm ≪≫ (β_ Z' (J ⊗ Z)).symm
  let R : (J ⊗ J) ⊗ (Z ⊗ Z') ⟶ (J ⊗ J) ⊗ (Z ⊗ Z') := (α_ _ _ _).hom ≫ (J ◁ e.hom ≫
    ((α_ _ _ _).inv ≫ T ≫ (α_ _ _ _).hom) ≫ J ◁ e.inv) ≫ (α_ _ _ _).inv
  have h1 : ptrR (ptrR T) = ptrR (ptrR R) := by
    rw [ptrR_ptrR, ptrR_ptrR R, ← ptrR_conj e]
    congr 1; simp [R]
  have h2 : ptrR (ptrL T) = ptrR (ptrR ((β_ J J).hom ▷ (Z ⊗ Z') ≫ R ≫ (β_ J J).inv ▷ (Z ⊗ Z'))) := by
    let P₁ : J ⊗ (J ⊗ (Z ⊗ Z')) ≅ (J ⊗ Z) ⊗ (J ⊗ Z') := (α_ _ _ _).symm ≪≫
      whiskerRightIso (β_ J J) (Z ⊗ Z') ≪≫ α_ _ _ _ ≪≫ whiskerLeftIso J e ≪≫ (α_ _ _ _).symm
    let P₂ : J ⊗ (J ⊗ (Z ⊗ Z')) ≅ (J ⊗ Z) ⊗ (J ⊗ Z') :=
      whiskerLeftIso J e' ≪≫ (α_ _ _ _).symm ≪≫ β_ (J ⊗ Z') (J ⊗ Z)
    have hP : P₁ = P₂ := by
      ext
      simp only [P₁, P₂, e, e', Iso.trans_hom, Iso.symm_hom, whiskerLeftIso_hom,
        whiskerRightIso_hom, braiding_tensor_left_hom, MonoidalCategory.whiskerLeft_comp,
        Category.assoc]
      rw [Iso.inv_hom_id_assoc, whiskerLeft_inv_hom_assoc, braiding_tensor_right_hom]
      monoidal
    rw [ptrL_eq_ptrR, ptrR_ptrR, ptrR_ptrR, ← ptrR_conj e']
    have a : ∀ P : J ⊗ (J ⊗ (Z ⊗ Z')) ≅ (J ⊗ Z) ⊗ (J ⊗ Z'), P = P₁ →
      ptrR (P.hom ≫ T ≫ P.inv) = ptrR (P₁.hom ≫ T ≫ P₁.inv) := by rintro _ rfl; rfl
    have b := a P₂ hP.symm
    simpa [P₁, P₂, R] using b
  rw [h1, h2, ptrR_whiskerRight, ← ptrL_eq_ptrR, hJ]

/-- **Cyclicity of the modified trace** of an ambidextrous object. -/
theorem IsAmbidextrous.cyclic {J : C} (hJ : IsAmbidextrous J) {Z Z' : C}
    (u : J ⊗ Z ⟶ J ⊗ Z') (v : J ⊗ Z' ⟶ J ⊗ Z) : ptrR (u ≫ v) = ptrR (v ≫ u) := by
  rw [← ptrR_crossed u v, hJ.exchange, ptrL_crossed]

end RibbonTrace
end MathlibExt
