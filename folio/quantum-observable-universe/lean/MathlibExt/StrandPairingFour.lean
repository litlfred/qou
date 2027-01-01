import MathlibExt.StrandSnakeFour

/-!
# The perfect pairing of level two with itself at degree four

A pairing `ev : B ⊗ A ⟶ 𝟙` with a copairing `coev : 𝟙 ⟶ A ⊗ B` has two zigzags, one on `A`
(`zigzagL`) and one on `B`. In a braided category the zigzag on `A` of one pair is the zigzag on
`A` of the swapped pair up to the numbers by which the braiding acts on the forms
(`zigzag_swap`): slide the strand over the copairing, split the braiding by the hexagon, and
slide back over the pairing. For a volume pair of degree four the braiding of two blocks of two
copies is four crossings (`blockBraid_two`), so it acts on both forms by `b⁴`; both zigzags of
the volume pair split as two and two are then the snake over two strands, a unit times `p₂`
(`pairing_two`).
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.ForceOfAStrand

open CategoryTheory MonoidalCategory BraidedCategory MugerCentre

universe v u w

variable {C : Type u} [Category.{v} C] [MonoidalCategory C] [BraidedCategory C]

/-- The zigzag on `A` with the copairing on the left. -/
def zigzagL {A B : C} (coev : 𝟙_ C ⟶ A ⊗ B) (ev : B ⊗ A ⟶ 𝟙_ C) : A ⟶ A :=
  (λ_ A).inv ≫ coev ▷ A ≫ (α_ A B A).hom ≫ A ◁ ev ≫ (ρ_ A).hom

/-- The zigzag on `A` with the copairing on the right. -/
def zigzagR {A B : C} (coev : 𝟙_ C ⟶ B ⊗ A) (ev : A ⊗ B ⟶ 𝟙_ C) : A ⟶ A :=
  (ρ_ A).inv ≫ A ◁ coev ≫ (α_ A B A).inv ≫ ev ▷ A ≫ (λ_ A).hom

/-- The four crossings that carry a block of two copies over another block of two. -/
theorem blockBraid_two (Y : C) :
    (app Y 2 2).inv ≫ (β_ (copies Y 2) (copies Y 2)).hom ≫ (app Y 2 2).hom
      = Y ◁ firstCrossing Y 1 ≫ firstCrossing Y 2 ≫ Y ◁ Y ◁ firstCrossing Y 0 ≫
          Y ◁ firstCrossing Y 1 := by
  simp only [app, Iso.trans_hom, Iso.trans_inv, whiskerLeftIso_hom, whiskerLeftIso_inv,
    braiding_tensor_left_hom, braiding_tensor_right_hom, braiding_tensorUnit_left,
    braiding_tensorUnit_right, firstCrossing, copies, Category.assoc]
  monoidal

variable [Preadditive C] [MonoidalPreadditive C]
variable {R : Type w} [CommRing R] [Linear R C] [MonoidalLinear R C]

/-- **Swapping the zigzag**: the zigzag on `A` with the copairing on the left is the zigzag with
the copairing on the right, once the braiding acts on the forms by numbers. -/
theorem zigzag_swap {A B : C} (coev : 𝟙_ C ⟶ A ⊗ B) (ev : B ⊗ A ⟶ 𝟙_ C)
    (coev' : 𝟙_ C ⟶ B ⊗ A) (ev' : A ⊗ B ⟶ 𝟙_ C) (s t : R)
    (h1 : coev' ≫ (β_ B A).hom = s • coev) (h2 : (β_ A B).hom ≫ ev = t • ev') :
    s • zigzagL coev ev = t • zigzagR coev' ev' := by
  have e1 : (λ_ A).inv ≫ coev ▷ A = (ρ_ A).inv ≫ A ◁ coev ≫ (β_ A (A ⊗ B)).hom := by
    rw [braiding_naturality_right, braiding_tensorUnit_right]; simp
  have e2 : (β_ (A ⊗ B) A).hom ≫ A ◁ ev' = ev' ▷ A ≫ (λ_ A).hom ≫ (ρ_ A).inv := by
    rw [← braiding_naturality_left, braiding_tensorUnit_left]
  have z1 : zigzagL coev ev = t • ((ρ_ A).inv ≫ A ◁ coev ≫ (α_ A A B).inv ≫
      (β_ A A).hom ▷ B ≫ (α_ A A B).hom ≫ A ◁ ev' ≫ (ρ_ A).hom) := by
    rw [zigzagL, reassoc_of% e1, braiding_tensor_right_hom]
    simp only [Category.assoc, Iso.inv_hom_id_assoc]
    rw [← MonoidalCategory.whiskerLeft_comp_assoc, h2, MonoidalLinear.whiskerLeft_smul]
    simp
  have z2 : (ρ_ A).inv ≫ A ◁ (coev' ≫ (β_ B A).hom) ≫ (α_ A A B).inv ≫
      (β_ A A).hom ▷ B ≫ (α_ A A B).hom ≫ A ◁ ev' ≫ (ρ_ A).hom = zigzagR coev' ev' := by
    have hex : A ◁ (β_ B A).hom ≫ (α_ A A B).inv ≫ (β_ A A).hom ▷ B ≫ (α_ A A B).hom
        = (α_ A B A).inv ≫ (β_ (A ⊗ B) A).hom := by
      rw [braiding_tensor_left_hom]; simp
    rw [MonoidalCategory.whiskerLeft_comp, Category.assoc, reassoc_of% hex, reassoc_of% e2,
      zigzagR]
    simp
  rw [z1, smul_comm, ← z2, h1]
  simp [MonoidalLinear.whiskerLeft_smul]

theorem zigzagL_smul {A B : C} (coev : 𝟙_ C ⟶ A ⊗ B) (ev : B ⊗ A ⟶ 𝟙_ C) (r : R) :
    zigzagL coev (r • ev) = r • zigzagL coev ev := by
  simp [zigzagL, MonoidalLinear.whiskerLeft_smul]

theorem zigzagR_smul {A B : C} (coev : 𝟙_ C ⟶ B ⊗ A) (ev : A ⊗ B ⟶ 𝟙_ C) (r : R) :
    zigzagR coev (r • ev) = r • zigzagR coev ev := by
  simp [zigzagR, MonoidalLinear.smul_whiskerRight]

variable {a b : R} {Y : C}

/-- The four crossings act on antisymmetric maps by `(-b)⁴`. -/
theorem blockBraid_two_acts (Y : C) :
    Acts (-b) Y 4 (Y ◁ firstCrossing Y 1 ≫ firstCrossing Y 2 ≫ Y ◁ Y ◁ firstCrossing Y 0 ≫
      Y ◁ firstCrossing Y 1) ((-b) * ((-b) * ((-b) * (-b)))) :=
  .comp (.crossing (.later (.first 1)))
    (.comp (.crossing (.first 2))
      (.comp (.crossing (.later (.later (.first 0)))) (.crossing (.later (.first 1)))))

namespace VolumePair

variable (S : VolumePair a b Y 4)

/-- The snake over two strands is the zigzag of the split volume pair with the coform on the
right. -/
theorem snakeM_two_eq : S.snakeM 2 2 rfl rfl = zigzagR (S.covolSplit 2 2 rfl) (S.volSplit 2 2 rfl) :=
  rfl

/-- **Both zigzags of the split volume pair are the snake over two strands.** -/
theorem zigzagL_two {b' : R} (hb : b * b' = 1) :
    zigzagL (S.covolSplit 2 2 rfl) (S.volSplit 2 2 rfl) = S.snakeM 2 2 rfl rfl := by
  set s : R := (-b) * ((-b) * ((-b) * (-b)))
  have W := blockBraid_two (Y := Y)
  have A := blockBraid_two_acts (b := b) Y
  rw [← W] at A
  have h1 : S.covolSplit 2 2 rfl ≫ (β_ (copies Y 2) (copies Y 2)).hom = s • S.covolSplit 2 2 rfl := by
    have e := A.antisymm_comp S.coanti
    have e' := e =≫ (app Y 2 2).inv
    simp only [Category.assoc, Iso.hom_inv_id, Category.comp_id, Linear.smul_comp] at e'
    simp only [covolSplit, castIso, eqToIso_refl, Iso.refl_inv, Category.id_comp, Category.assoc]
    exact e'
  have h2 : (β_ (copies Y 2) (copies Y 2)).hom ≫ S.volSplit 2 2 rfl = s • S.volSplit 2 2 rfl := by
    have e := A.comp_antisymm S.anti
    have e' := (app Y 2 2).hom ≫= e
    simp only [Category.assoc, Iso.hom_inv_id_assoc, Linear.comp_smul] at e'
    simp only [volSplit, castIso, eqToIso_refl, Iso.refl_hom, Category.id_comp]
    exact e'
  have z := zigzag_swap _ _ _ _ s s h1 h2
  rw [← snakeM_two_eq] at z
  have hs : (b' ^ 4) * s = 1 := by
    simp only [s]; linear_combination (b' ^ 3 * b ^ 3 + b' ^ 2 * b ^ 2 + b' * b + 1) * hb
  have z' := congrArg (fun f => (b' ^ 4) • f) z
  simp only [smul_smul, hs, one_smul] at z'
  exact z'

/-- **The perfect pairing of level two with itself at degree four.** The volume form and the coform,
each split as two strands and two strands, pair `Λ² Y` with itself: after scaling the pairing by a
unit both zigzags are the antisymmetriser `p₂`. -/
theorem pairing_two (h : TwoEigenvalues a b Y) {a' b' : R} (ha : a * a' = 1) (hb : b * b' = 1)
    (hu : ∀ i, 0 < i → i ≤ 4 → IsUnit (qnum a b i))
    (top : ∀ {Z : C} (f : copies Y 5 ⟶ Z), Antisymm (-b) f → f = 0) :
    ∃ r : R, zigzagL (S.covolSplit 2 2 rfl) (r • S.volSplit 2 2 rfl) = antisymmetriser a b Y 2 ∧
      zigzagR (S.covolSplit 2 2 rfl) (r • S.volSplit 2 2 rfl) = antisymmetriser a b Y 2 := by
  have s2 := S.snake_two h ha hb hu top
  have hd : IsUnit (b' * qnum a b 2) :=
    (IsUnit.of_mul_eq_one _ (by rw [mul_comm]; exact hb)).mul (hu 2 (by norm_num) (by norm_num))
  refine ⟨Ring.inverse (b' * qnum a b 2) * (a ^ 3 * qnum a b 4 * qnum a b 3), ?_, ?_⟩
  · rw [zigzagL_smul, S.zigzagL_two hb, ← smul_smul, s2, smul_smul, Ring.inverse_mul_cancel _ hd,
      one_smul]
  · rw [zigzagR_smul, ← snakeM_two_eq, ← smul_smul, s2, smul_smul, Ring.inverse_mul_cancel _ hd,
      one_smul]

end VolumePair

end MathlibExt.ForceOfAStrand
