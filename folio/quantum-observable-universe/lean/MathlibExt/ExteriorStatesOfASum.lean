import MathlibExt.StrandAntisymmetriser

/-!
# The exterior states of a sum of two strands

`X` and `Y` are two strands with antisymmetry scalars `c` and `c'`. A word in the letters `X`, `Y`
with `i` letters `X` and `j` letters `Y` is an element of `Word i j`.

* `Family`: a family of morphisms, one for each word, that is antisymmetric in neighbours of the
  same letter and carries a `Y` past the `X` on its right by the crossing.
* `sort`: carry every `Y` to the right past every `X` that follows it. It is an isomorphism.
* `family_iff`: a family is the same as one morphism on the sorted word that is antisymmetric in the
  two groups of letters.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.ForceOfAStrand

open CategoryTheory MonoidalCategory BraidedCategory MugerCentre

universe v u w

/-- Words with `i` letters `X` and `j` letters `Y`. -/
inductive Word : ℕ → ℕ → Type
  | nil : Word 0 0
  | x {i j : ℕ} (w : Word i j) : Word (i + 1) j
  | y {i j : ℕ} (w : Word i j) : Word i (j + 1)

namespace Word

variable {C : Type u} [Category.{v} C] [MonoidalCategory C] [BraidedCategory C]

/-- The product of the letters. -/
@[reducible] def obj (X Y : C) : ∀ {i j : ℕ}, Word i j → C
  | _, _, nil => 𝟙_ C
  | _, _, x w => X ⊗ obj X Y w
  | _, _, y w => Y ⊗ obj X Y w

/-- The crossing of the first two letters of a word. -/
def cross (P Q W : C) : P ⊗ (Q ⊗ W) ⟶ Q ⊗ (P ⊗ W) :=
  (α_ P Q W).inv ≫ (β_ P Q).hom ▷ W ≫ (α_ Q P W).hom

theorem cross_natural (P Q : C) {W W' : C} (g : W ⟶ W') :
    P ◁ (Q ◁ g) ≫ cross P Q W' = cross P Q W ≫ Q ◁ (P ◁ g) := by
  simp only [cross, Category.assoc]
  rw [associator_inv_naturality_right_assoc, whisker_exchange_assoc]
  simp

instance (P Q W : C) : IsIso (cross P Q W) := by unfold cross; infer_instance

/-- A `Y` directly to the left of an `X` is carried past it. -/
inductive Swap (X Y : C) : ∀ {i j : ℕ} (w w' : Word i j), (obj X Y w ⟶ obj X Y w') → Prop
  | first {i j : ℕ} (w : Word i j) : Swap X Y (y (x w)) (x (y w)) (cross Y X (obj X Y w))
  | x {i j : ℕ} {w w' : Word i j} {g} (h : Swap X Y w w' g) : Swap X Y (x w) (x w') (X ◁ g)
  | y {i j : ℕ} {w w' : Word i j} {g} (h : Swap X Y w w' g) : Swap X Y (y w) (y w') (Y ◁ g)

/-- Two neighbours `X`, `X` are crossed. -/
inductive SameX (X Y : C) : ∀ {i j : ℕ} (w : Word i j), (obj X Y w ⟶ obj X Y w) → Prop
  | first {i j : ℕ} (w : Word i j) : SameX X Y (x (x w)) (cross X X (obj X Y w))
  | x {i j : ℕ} {w : Word i j} {g} (h : SameX X Y w g) : SameX X Y (x w) (X ◁ g)
  | y {i j : ℕ} {w : Word i j} {g} (h : SameX X Y w g) : SameX X Y (y w) (Y ◁ g)

/-- Two neighbours `Y`, `Y` are crossed. -/
inductive SameY (X Y : C) : ∀ {i j : ℕ} (w : Word i j), (obj X Y w ⟶ obj X Y w) → Prop
  | first {i j : ℕ} (w : Word i j) : SameY X Y (y (y w)) (cross Y Y (obj X Y w))
  | x {i j : ℕ} {w : Word i j} {g} (h : SameY X Y w g) : SameY X Y (x w) (X ◁ g)
  | y {i j : ℕ} {w : Word i j} {g} (h : SameY X Y w g) : SameY X Y (y w) (Y ◁ g)

/-- Carry a letter `Y` past all letters `X`. -/
def pass (Y A B : C) : Y ⊗ (A ⊗ B) ⟶ A ⊗ (Y ⊗ B) := cross Y A B

/-- Carry every `Y` to the right past every `X` that follows it. -/
def sort (X Y : C) : ∀ {i j : ℕ} (w : Word i j), obj X Y w ⟶ copies X i ⊗ copies Y j
  | _, _, nil => (λ_ (𝟙_ C)).inv
  | _, _, x w => X ◁ sort X Y w ≫ (α_ _ _ _).inv
  | _, _, y w => Y ◁ sort X Y w ≫ cross Y _ _

instance sort_iso (X Y : C) : ∀ {i j : ℕ} (w : Word i j), IsIso (sort X Y w)
  | _, _, nil => by unfold sort; infer_instance
  | _, _, x w => by have := sort_iso X Y w; unfold sort; infer_instance
  | _, _, y w => by have := sort_iso X Y w; unfold sort; infer_instance

theorem cross_left (Y : C) {A A' : C} (B : C) (h : A ⟶ A') :
    Y ◁ (h ▷ B) ≫ cross Y A' B = cross Y A B ≫ h ▷ (Y ⊗ B) := by
  simp only [cross, Category.assoc]
  rw [associator_inv_naturality_middle_assoc, ← comp_whiskerRight_assoc,
    braiding_naturality_right, comp_whiskerRight_assoc, associator_naturality_left]

theorem cross_right (Y A : C) {B B' : C} (h : B ⟶ B') :
    Y ◁ (A ◁ h) ≫ cross Y A B' = cross Y A B ≫ A ◁ (Y ◁ h) := cross_natural Y A h

/-- Passing a product is passing its factors one after the other. -/
theorem cross_tensor (Y P A B : C) :
    Y ◁ (α_ P A B).inv ≫ cross Y (P ⊗ A) B
      = cross Y P (A ⊗ B) ≫ P ◁ cross Y A B ≫ (α_ P A (Y ⊗ B)).inv := by
  simp only [cross, braiding_tensor_right_hom]; monoidal

theorem cross_pair (Y A B : C) :
    cross Y Y (A ⊗ B) ≫ Y ◁ cross Y A B ≫ cross Y A (Y ⊗ B)
      = Y ◁ cross Y A B ≫ cross Y A (Y ⊗ B) ≫ A ◁ cross Y Y B := by
  have e : ∀ B, Y ◁ cross Y A B ≫ cross Y A (Y ⊗ B)
      = (α_ Y Y (A ⊗ B)).inv ≫ cross (Y ⊗ Y) A B ≫ A ◁ (α_ Y Y B).hom := by
    intro B; simp only [cross, braiding_tensor_left_hom]; monoidal
  have n : (β_ Y Y).hom ▷ (A ⊗ B) ≫ cross (Y ⊗ Y) A B
      = cross (Y ⊗ Y) A B ≫ A ◁ ((β_ Y Y).hom ▷ B) := by
    simp only [cross, Category.assoc]
    rw [associator_inv_naturality_left_assoc, ← comp_whiskerRight_assoc,
      braiding_naturality_left, comp_whiskerRight_assoc, associator_naturality_middle]
  rw [e, ← Category.assoc (Y ◁ _), e]
  conv_lhs => rw [cross]
  simp only [Category.assoc, Iso.hom_inv_id_assoc]
  rw [reassoc_of% n]
  simp only [cross, MonoidalCategory.whiskerLeft_comp, whiskerLeft_hom_inv_assoc]

variable {X Y : C}

theorem sort_swap {i j : ℕ} {w w' : Word i j} {g : obj X Y w ⟶ obj X Y w'} (h : Swap X Y w w' g) :
    g ≫ sort X Y w' = sort X Y w := by
  induction h with
  | @first i j w =>
    simp only [sort, MonoidalCategory.whiskerLeft_comp, Category.assoc]
    have t := cross_tensor Y X (copies X i) (copies Y j)
    rw [← Category.assoc, ← cross_natural, Category.assoc]
    exact congrArg _ t.symm
  | x _ ih => simp only [sort]; rw [← MonoidalCategory.whiskerLeft_comp_assoc, ih]
  | y _ ih => simp only [sort]; rw [← MonoidalCategory.whiskerLeft_comp_assoc, ih]

theorem sort_consX {i j : ℕ} {w : Word i j} {g : obj X Y w ⟶ obj X Y w}
    {h : copies X i ⟶ copies X i} (e : g ≫ sort X Y w = sort X Y w ≫ h ▷ copies Y j) :
    X ◁ g ≫ sort X Y (x w) = sort X Y (x w) ≫ (X ◁ h) ▷ copies Y j := by
  simp only [sort]
  rw [← MonoidalCategory.whiskerLeft_comp_assoc, e, MonoidalCategory.whiskerLeft_comp_assoc,
    Category.assoc, associator_inv_naturality_middle]

theorem sort_consX' {i j : ℕ} {w : Word i j} {g : obj X Y w ⟶ obj X Y w}
    {h : copies Y j ⟶ copies Y j} (e : g ≫ sort X Y w = sort X Y w ≫ copies X i ◁ h) :
    X ◁ g ≫ sort X Y (x w) = sort X Y (x w) ≫ copies X (i + 1) ◁ h := by
  simp only [sort]
  rw [← MonoidalCategory.whiskerLeft_comp_assoc, e, MonoidalCategory.whiskerLeft_comp_assoc,
    Category.assoc, associator_inv_naturality_right]

theorem sort_consY {i j : ℕ} {w : Word i j} {g : obj X Y w ⟶ obj X Y w}
    {h : copies X i ⟶ copies X i} (e : g ≫ sort X Y w = sort X Y w ≫ h ▷ copies Y j) :
    Y ◁ g ≫ sort X Y (y w) = sort X Y (y w) ≫ h ▷ copies Y (j + 1) := by
  simp only [sort]
  rw [← MonoidalCategory.whiskerLeft_comp_assoc, e, MonoidalCategory.whiskerLeft_comp_assoc,
    Category.assoc, cross_left]

theorem sort_consY' {i j : ℕ} {w : Word i j} {g : obj X Y w ⟶ obj X Y w}
    {h : copies Y j ⟶ copies Y j} (e : g ≫ sort X Y w = sort X Y w ≫ copies X i ◁ h) :
    Y ◁ g ≫ sort X Y (y w) = sort X Y (y w) ≫ copies X i ◁ (Y ◁ h) := by
  simp only [sort]
  rw [← MonoidalCategory.whiskerLeft_comp_assoc, e, MonoidalCategory.whiskerLeft_comp_assoc,
    Category.assoc, cross_right]

theorem sort_firstX {i j : ℕ} (w : Word i j) :
    cross X X (obj X Y w) ≫ sort X Y (x (x w))
      = sort X Y (x (x w)) ≫ firstCrossing X i ▷ copies Y j := by
  simp only [sort, MonoidalCategory.whiskerLeft_comp, Category.assoc]
  rw [← Category.assoc, ← cross_natural, Category.assoc]
  congr 1
  simp only [cross, firstCrossing]; monoidal

theorem sort_firstY {i j : ℕ} (w : Word i j) :
    cross Y Y (obj X Y w) ≫ sort X Y (y (y w))
      = sort X Y (y (y w)) ≫ copies X i ◁ firstCrossing Y j := by
  simp only [sort, MonoidalCategory.whiskerLeft_comp, Category.assoc]
  rw [← Category.assoc, ← cross_natural, Category.assoc]
  congr 1
  exact cross_pair Y _ _

theorem sort_sameX {i j : ℕ} {w : Word i j} {g : obj X Y w ⟶ obj X Y w} (h : SameX X Y w g) :
    ∃ g', Crossing X i g' ∧ g ≫ sort X Y w = sort X Y w ≫ g' ▷ copies Y j := by
  induction h with
  | first w => exact ⟨_, .first _, sort_firstX w⟩
  | x _ ih => obtain ⟨g', h, e⟩ := ih; exact ⟨_, .later h, sort_consX e⟩
  | y _ ih => obtain ⟨g', h, e⟩ := ih; exact ⟨_, h, sort_consY e⟩

theorem sort_sameY {i j : ℕ} {w : Word i j} {g : obj X Y w ⟶ obj X Y w} (h : SameY X Y w g) :
    ∃ g', Crossing Y j g' ∧ g ≫ sort X Y w = sort X Y w ≫ copies X i ◁ g' := by
  induction h with
  | first w => exact ⟨_, .first _, sort_firstY w⟩
  | x _ ih => obtain ⟨g', h, e⟩ := ih; exact ⟨_, h, sort_consX' e⟩
  | y _ ih => obtain ⟨g', h, e⟩ := ih; exact ⟨_, .later h, sort_consY' e⟩

/-- The sorted word: all `X`, then all `Y`. -/
def sorted : ∀ i j, Word i j
  | 0, j => Nat.rec nil (fun _ w => y w) j
  | i + 1, j => x (sorted i j)

theorem exists_sameX {i : ℕ} (j : ℕ) {g : copies X i ⟶ copies X i} (h : Crossing X i g) :
    ∃ g', SameX X Y (sorted i j) g' ∧
      g' ≫ sort X Y (sorted i j) = sort X Y (sorted i j) ≫ g ▷ copies Y j := by
  induction h with
  | first k => exact ⟨_, .first _, sort_firstX _⟩
  | later _ ih =>
    obtain ⟨g', h, e⟩ := ih; exact ⟨_, .x h, sort_consX e⟩

theorem exists_sameY (i : ℕ) {j : ℕ} {g : copies Y j ⟶ copies Y j} (h : Crossing Y j g) :
    ∃ g', SameY X Y (sorted i j) g' ∧
      g' ≫ sort X Y (sorted i j) = sort X Y (sorted i j) ≫ copies X i ◁ g := by
  induction i with
  | zero =>
    induction h with
    | first k => exact ⟨_, .first _, sort_firstY _⟩
    | later _ ih =>
      obtain ⟨g', h, e⟩ := ih; exact ⟨_, .y h, sort_consY' e⟩
  | succ i ih => obtain ⟨g', h, e⟩ := ih; exact ⟨_, .x h, sort_consX' e⟩

end Word

end MathlibExt.ForceOfAStrand
