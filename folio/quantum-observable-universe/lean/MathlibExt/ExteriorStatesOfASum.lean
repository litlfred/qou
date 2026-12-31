import MathlibExt.StrandAntisymmetriser
import MathlibExt.RigidTensorDual
import Mathlib.CategoryTheory.Preadditive.Biproducts

/-!
# The exterior states of a sum of two strands

`X` and `Y` are two strands with antisymmetry scalars `c` and `c'`. A word in the letters `X`, `Y`
with `i` letters `X` and `j` letters `Y` is an element of `Word i j`.

* `Family`: a family of morphisms, one for each word, that is antisymmetric in neighbours of the
  same letter and carries a `Y` past the `X` on its right by the crossing.
* `sort`: carry every `Y` to the right past every `X` that follows it. It is an isomorphism.
* `family_eq_sort`: a family is the same as one morphism on the sorted word that is antisymmetric in
  the two groups of letters.
* `exterior_states_of_a_sum`: `Λⁱ X ⊗ Λʲ Y` is universal for the words with `i` letters `X` and `j`
  letters `Y`, and it is zero, or the product of the determinants, at and above the top level.
* `sum_splits`: the direct sum over `i + j = n` is universal for all words of length `n`.
* `mixed_rule`: with only scalar endomorphisms of `X ⊗ Y` the rule for mixed neighbours is the
  crossing up to a scalar, and a unit there gives the same families.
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

/-- A sequence of steps that carry a `Y` past an `X`. -/
inductive Path (X Y : C) : ∀ {i j : ℕ} (w w' : Word i j), (obj X Y w ⟶ obj X Y w') → Prop
  | refl {i j : ℕ} (w : Word i j) : Path X Y w w (𝟙 _)
  | step {i j : ℕ} {w w' w'' : Word i j} {g h} (s : Swap X Y w w' g) (p : Path X Y w' w'' h) :
      Path X Y w w'' (g ≫ h)

theorem Path.consX {i j : ℕ} {w w' : Word i j} {g} (p : Path X Y w w' g) :
    Path X Y (x w) (x w') (X ◁ g) := by
  induction p with
  | refl => rw [MonoidalCategory.whiskerLeft_id]; exact .refl _
  | step s _ ih => rw [MonoidalCategory.whiskerLeft_comp]; exact .step (.x s) ih

theorem Path.consY {i j : ℕ} {w w' : Word i j} {g} (p : Path X Y w w' g) :
    Path X Y (y w) (y w') (Y ◁ g) := by
  induction p with
  | refl => rw [MonoidalCategory.whiskerLeft_id]; exact .refl _
  | step s _ ih => rw [MonoidalCategory.whiskerLeft_comp]; exact .step (.y s) ih

theorem Path.trans {i j : ℕ} {w w' w'' : Word i j} {g h} (p : Path X Y w w' g)
    (r : Path X Y w' w'' h) : Path X Y w w'' (g ≫ h) := by
  induction p with
  | refl => rw [Category.id_comp]; exact r
  | step s _ ih => rw [Category.assoc]; exact .step s (ih r)

theorem path_insert (X Y : C) (i j : ℕ) :
    ∃ g, Path X Y (y (sorted i j)) (sorted i (j + 1)) g := by
  induction i with
  | zero => exact ⟨_, .refl _⟩
  | succ i ih => obtain ⟨g, p⟩ := ih; exact ⟨_, .step (.first _) p.consX⟩

/-- Every word can be sorted. -/
theorem path_sorted (X Y : C) {i j : ℕ} (w : Word i j) : ∃ g, Path X Y w (sorted i j) g := by
  induction w with
  | nil => exact ⟨_, .refl _⟩
  | x _ ih => obtain ⟨g, p⟩ := ih; exact ⟨_, p.consX⟩
  | y _ ih =>
    obtain ⟨g, p⟩ := ih; obtain ⟨h, r⟩ := path_insert X Y _ _; exact ⟨_, p.consY.trans r⟩

theorem Path.sort {i j : ℕ} {w w' : Word i j} {g} (p : Path X Y w w' g) :
    g ≫ sort X Y w' = sort X Y w := by
  induction p with
  | refl => simp
  | step s _ ih => rw [Category.assoc, ih, sort_swap s]

end Word

open Word

variable {C : Type u} [Category.{v} C] [MonoidalCategory C] [BraidedCategory C]
variable [Preadditive C] [MonoidalPreadditive C]
variable {R : Type w} [CommRing R] [Linear R C] [MonoidalLinear R C] {X Y : C}

/-- **An antisymmetric family** on the words with `i` letters `X` and `j` letters `Y`. The mixed
rule uses `z` times the crossing. -/
structure Family (c c' z : R) (X Y : C) {i j : ℕ} {Z : C} (f : ∀ w : Word i j, obj X Y w ⟶ Z) :
    Prop where
  sameX : ∀ {w g}, SameX X Y w g → g ≫ f w = c • f w
  sameY : ∀ {w g}, SameY X Y w g → g ≫ f w = c' • f w
  mixed : ∀ {w w' g}, Swap X Y w w' g → f w = z • (g ≫ f w')

/-- Antisymmetric in the first `i` and in the last `j` factors. -/
structure TwoGroups (c c' : R) {i j : ℕ} {Z : C} (F : copies X i ⊗ copies Y j ⟶ Z) : Prop where
  left : ∀ g, Crossing X i g → g ▷ copies Y j ≫ F = c • F
  right : ∀ g, Crossing Y j g → copies X i ◁ g ≫ F = c' • F

theorem TwoGroups.family {c c' : R} {i j : ℕ} {Z : C} {F : copies X i ⊗ copies Y j ⟶ Z}
    (h : TwoGroups c c' F) : Family c c' 1 X Y fun w : Word i j => sort X Y w ≫ F where
  sameX hg := by
    obtain ⟨g', hg', e⟩ := sort_sameX hg
    rw [← Category.assoc, e, Category.assoc, h.left _ hg', Linear.comp_smul]
  sameY hg := by
    obtain ⟨g', hg', e⟩ := sort_sameY hg
    rw [← Category.assoc, e, Category.assoc, h.right _ hg', Linear.comp_smul]
  mixed hg := by rw [one_smul, ← Category.assoc, sort_swap hg]

theorem Family.path {c c' : R} {i j : ℕ} {Z : C} {f : ∀ w : Word i j, obj X Y w ⟶ Z}
    (h : Family c c' 1 X Y f) {w w' : Word i j} {g} (p : Path X Y w w' g) : f w = g ≫ f w' := by
  induction p with
  | refl => simp
  | step s _ ih => rw [h.mixed s, one_smul, ih, Category.assoc]

/-- **A family is one morphism on the sorted word**, antisymmetric in the two groups. -/
theorem family_eq_sort {c c' : R} {i j : ℕ} {Z : C} {f : ∀ w : Word i j, obj X Y w ⟶ Z}
    (h : Family c c' 1 X Y f) :
    ∃ F : copies X i ⊗ copies Y j ⟶ Z, TwoGroups c c' F ∧ ∀ w, f w = sort X Y w ≫ F := by
  refine ⟨inv (sort X Y (sorted i j)) ≫ f (sorted i j), ⟨fun g hg => ?_, fun g hg => ?_⟩, fun w => ?_⟩
  · obtain ⟨g', hg', e⟩ := exists_sameX (Y := Y) j hg
    rw [← cancel_epi (sort X Y (sorted i j)), ← Category.assoc, ← e, Category.assoc,
      IsIso.hom_inv_id_assoc, h.sameX hg', Linear.comp_smul, IsIso.hom_inv_id_assoc]
  · obtain ⟨g', hg', e⟩ := exists_sameY (X := X) i hg
    rw [← cancel_epi (sort X Y (sorted i j)), ← Category.assoc, ← e, Category.assoc,
      IsIso.hom_inv_id_assoc, h.sameY hg', Linear.comp_smul, IsIso.hom_inv_id_assoc]
  · obtain ⟨g, p⟩ := path_sorted X Y w
    rw [h.path p, ← p.sort, Category.assoc, IsIso.hom_inv_id_assoc]

omit [BraidedCategory C] [Preadditive C] [MonoidalPreadditive C] in
theorem curry_left {A A' B D Z : C} [ExactPairing B D] (g : A' ⟶ A) (F : A ⊗ B ⟶ Z) :
    tensorRightHomEquiv A' B D Z (g ▷ B ≫ F) = g ≫ tensorRightHomEquiv A B D Z F := by
  rw [← (tensorRightHomEquiv A' B D Z).symm.injective.eq_iff, Equiv.symm_apply_apply,
    tensorRightHomEquiv_symm_naturality, Equiv.symm_apply_apply]

omit [BraidedCategory C] [Preadditive C] [MonoidalPreadditive C] in
theorem curry_right {A B B' D Z : C} [ExactPairing D A] (g : B' ⟶ B) (F : A ⊗ B ⟶ Z) :
    tensorLeftHomEquiv B' D A Z (A ◁ g ≫ F) = g ≫ tensorLeftHomEquiv B D A Z F := by
  rw [← (tensorLeftHomEquiv B' D A Z).symm.injective.eq_iff, Equiv.symm_apply_apply,
    tensorLeftHomEquiv_symm_naturality, Equiv.symm_apply_apply]

theorem curry_left_smul {A B D Z : C} [ExactPairing B D] (r : R) (F : A ⊗ B ⟶ Z) :
    tensorRightHomEquiv A B D Z (r • F) = r • tensorRightHomEquiv A B D Z F := by
  have e : r • F = F ≫ (r • 𝟙 Z) := by simp
  rw [e, tensorRightHomEquiv_naturality]
  simp [MonoidalLinear.smul_whiskerRight]

theorem curry_right_smul {A B D Z : C} [ExactPairing D A] (r : R) (F : A ⊗ B ⟶ Z) :
    tensorLeftHomEquiv B D A Z (r • F) = r • tensorLeftHomEquiv B D A Z F := by
  have e : r • F = F ≫ (r • 𝟙 Z) := by simp
  rw [e, tensorLeftHomEquiv_naturality]
  simp [MonoidalLinear.whiskerLeft_smul]

section Universal

variable {c c' : R} {i j : ℕ} {Z : C}

theorem TwoGroups.curryLeft {D : C} [ExactPairing (copies Y j) D]
    {F : copies X i ⊗ copies Y j ⟶ Z} (h : TwoGroups c c' F) :
    Antisymm c (tensorRightHomEquiv (copies X i) (copies Y j) D Z F) := fun g hg => by
  rw [← curry_left, h.left g hg, curry_left_smul]

theorem TwoGroups.curryRight {D : C} [ExactPairing D (copies X i)]
    {F : copies X i ⊗ copies Y j ⟶ Z} (h : TwoGroups c c' F) :
    Antisymm c' (tensorLeftHomEquiv (copies Y j) D (copies X i) Z F) := fun g hg => by
  rw [← curry_right, h.right g hg, curry_right_smul]

/-- With too many letters `X` there is only the zero family. -/
theorem TwoGroups.zero_left {D : C} [ExactPairing (copies Y j) D]
    (hz : ∀ {Z : C} (f : copies X i ⟶ Z), Antisymm c f → f = 0)
    {F : copies X i ⊗ copies Y j ⟶ Z} (h : TwoGroups c c' F) : F = 0 := by
  apply (tensorRightHomEquiv (copies X i) (copies Y j) D Z).injective
  rw [hz _ h.curryLeft, ← zero_smul R (0 : copies X i ⊗ copies Y j ⟶ Z), curry_left_smul, zero_smul]

/-- With too many letters `Y` there is only the zero family. -/
theorem TwoGroups.zero_right {D : C} [ExactPairing D (copies X i)]
    (hz : ∀ {Z : C} (f : copies Y j ⟶ Z), Antisymm c' f → f = 0)
    {F : copies X i ⊗ copies Y j ⟶ Z} (h : TwoGroups c c' F) : F = 0 := by
  apply (tensorLeftHomEquiv (copies Y j) D (copies X i) Z).injective
  rw [hz _ h.curryRight, ← zero_smul R (0 : copies X i ⊗ copies Y j ⟶ Z), curry_right_smul,
    zero_smul]

theorem cancel_quotient_left (E : ExteriorPower c X i) {B D : C} [ExactPairing B D]
    {f g : E.obj ⊗ B ⟶ Z} (h : E.π ▷ B ≫ f = E.π ▷ B ≫ g) : f = g := by
  apply (tensorRightHomEquiv E.obj B D Z).injective
  apply E.uniq
  rw [← curry_left, ← curry_left, h]

theorem cancel_quotient_right (E : ExteriorPower c' Y j) {A D : C} [ExactPairing D A]
    {f g : A ⊗ E.obj ⟶ Z} (h : A ◁ E.π ≫ f = A ◁ E.π ≫ g) : f = g := by
  apply (tensorLeftHomEquiv E.obj D A Z).injective
  apply E.uniq
  rw [← curry_right, ← curry_right, h]

/-- The word `w` as a state in `Λⁱ X ⊗ Λʲ Y`: sort it, then take both quotients. -/
def state (E : ExteriorPower c X i) (E' : ExteriorPower c' Y j) (w : Word i j) :
    obj X Y w ⟶ E.obj ⊗ E'.obj :=
  sort X Y w ≫ E.π ▷ copies Y j ≫ E.obj ◁ E'.π

theorem twoGroups_state (E : ExteriorPower c X i) (E' : ExteriorPower c' Y j) :
    TwoGroups c c' (E.π ▷ copies Y j ≫ E.obj ◁ E'.π) where
  left g hg := by
    rw [← Category.assoc, ← comp_whiskerRight, E.anti g hg, MonoidalLinear.smul_whiskerRight,
      Linear.smul_comp]
  right g hg := by
    rw [whisker_exchange_assoc, ← MonoidalCategory.whiskerLeft_comp, E'.anti g hg,
      MonoidalLinear.whiskerLeft_smul, Linear.comp_smul]

/-- **`Λⁱ X ⊗ Λʲ Y` is universal** for families on words with `i` letters `X` and `j` letters
`Y`. -/
theorem state_universal (E : ExteriorPower c X i) (E' : ExteriorPower c' Y j) {D D' : C}
    [ExactPairing (copies Y j) D] [ExactPairing D' E.obj] {f : ∀ w : Word i j, obj X Y w ⟶ Z}
    (h : Family c c' 1 X Y f) : ∃! m : E.obj ⊗ E'.obj ⟶ Z, ∀ w, state E E' w ≫ m = f w := by
  obtain ⟨F, hF, e⟩ := family_eq_sort h
  let G := (tensorRightHomEquiv E.obj (copies Y j) D Z).symm (E.desc _ (hF.curryLeft (D := D)))
  have hG : E.π ▷ copies Y j ≫ G = F := by
    rw [← tensorRightHomEquiv_symm_naturality, E.fac, Equiv.symm_apply_apply]
  have aG : Antisymm c' (tensorLeftHomEquiv (copies Y j) D' E.obj Z G) := fun g hg => by
    rw [← curry_right, ← curry_right_smul]
    congr 1
    apply cancel_quotient_left (D := D) E
    rw [← whisker_exchange_assoc, hG, hF.right g hg, Linear.comp_smul, hG]
  let m := (tensorLeftHomEquiv E'.obj D' E.obj Z).symm (E'.desc _ aG)
  have hm : E.obj ◁ E'.π ≫ m = G := by
    rw [← tensorLeftHomEquiv_symm_naturality, E'.fac, Equiv.symm_apply_apply]
  refine ⟨m, fun w => ?_, fun m' hm' => ?_⟩
  · simp only [state, Category.assoc]; rw [hm, hG, e]
  · apply cancel_quotient_right (D := D') E'
    apply cancel_quotient_left (D := D) E
    rw [hm, hG, ← cancel_epi (sort X Y (sorted i j)), ← e, ← hm' (sorted i j)]
    simp only [state, Category.assoc]

end Universal

/-- **The exterior states of a sum of two strands**, for words with `i` letters `X` and `j`
letters `Y`: `Λⁱ X ⊗ Λʲ Y` is universal, families vanish beyond the degree of either strand, two
trivial determinants have a trivial product, and a natural phase acts by `xⁱ yʲ`. -/
theorem exterior_states_of_a_sum {c c' : R} {i j : ℕ} (E : ExteriorPower c X i)
    (E' : ExteriorPower c' Y j) {DX DY D D' DE : C} [ExactPairing X DX] [ExactPairing Y DY]
    [ExactPairing (copies Y j) D] [ExactPairing D' (copies X i)] [ExactPairing DE E.obj] :
    Family c c' 1 X Y (state E E') ∧
    (∀ {Z : C} {f : ∀ w : Word i j, obj X Y w ⟶ Z}, Family c c' 1 X Y f →
      ∃! m : E.obj ⊗ E'.obj ⟶ Z, ∀ w, state E E' w ≫ m = f w) ∧
    (∀ {k l : ℕ}, HasDegree c X k → HasDegree c' Y l → k + l < i + j →
      ∀ {Z : C} {f : ∀ w : Word i j, obj X Y w ⟶ Z}, Family c c' 1 X Y f → ∀ w, f w = 0) ∧
    (Nonempty (E.obj ≅ 𝟙_ C) → Nonempty (E'.obj ≅ 𝟙_ C) → Nonempty (E.obj ⊗ E'.obj ≅ 𝟙_ C)) ∧
    (∀ (φ : CategoryPhase C) {r s : R}, φ.app X = r • 𝟙 X → φ.app Y = s • 𝟙 Y →
      φ.app (E.obj ⊗ E'.obj) = (r ^ i * s ^ j) • 𝟙 _) := by
  refine ⟨(twoGroups_state E E').family, fun h => state_universal (D := D) (D' := DE) E E' h,
    fun {k l} hX hY hl Z f h w => ?_, fun ⟨a⟩ ⟨b⟩ => ⟨(a ⊗ᵢ b) ≪≫ λ_ _⟩, fun φ r s hr hs => ?_⟩
  · obtain ⟨F, hF, e⟩ := family_eq_sort h
    have z : F = 0 := by
      rcases (by omega : k < i ∨ l < j) with hi | hj
      · exact hF.zero_left (D := D) fun f hf => antisymm_zero_of_lt (D := DX) hX hi f hf
      · exact hF.zero_right (D := D') fun f hf => antisymm_zero_of_lt (D := DY) hY hj f hf
    rw [e, z, Limits.comp_zero]
  · rw [φ.tensor, state_phase φ hr E, state_phase φ hs E', tensorHom_def,
      MonoidalLinear.smul_whiskerRight, MonoidalLinear.whiskerLeft_smul]
    simp [smul_smul, mul_comm]

/-- **The splitting** `Λⁿ (X ⊕ Y) = ⊕ Λⁱ X ⊗ Λʲ Y` over `i + j = n`: the direct sum is universal
for families on all words of length `n`. -/
theorem sum_splits {c c' : R} {n : ℕ} (E : ∀ i, ExteriorPower c X i)
    (E' : ∀ j, ExteriorPower c' Y j) {D DE : ℕ → C} [∀ j, ExactPairing (copies Y j) (D j)]
    [∀ i, ExactPairing (DE i) (E i).obj]
    [Limits.HasBiproduct fun p : {p : ℕ × ℕ // p.1 + p.2 = n} => (E p.1.1).obj ⊗ (E' p.1.2).obj] {Z : C}
    {f : ∀ (p : {p : ℕ × ℕ // p.1 + p.2 = n}) (w : Word p.1.1 p.1.2), obj X Y w ⟶ Z}
    (h : ∀ p, Family c c' 1 X Y (f p)) :
    ∃! m : (Limits.biproduct fun p : {p : ℕ × ℕ // p.1 + p.2 = n} => (E p.1.1).obj ⊗ (E' p.1.2).obj) ⟶ Z,
      ∀ p w, state (E p.1.1) (E' p.1.2) w ≫
        Limits.biproduct.ι (fun p : {p : ℕ × ℕ // p.1 + p.2 = n} => (E p.1.1).obj ⊗ (E' p.1.2).obj) p ≫ m
          = f p w := by
  choose m hm hu using fun p : {p : ℕ × ℕ // p.1 + p.2 = n} =>
    state_universal (D := D p.1.2) (D' := DE p.1.1) (E p.1.1) (E' p.1.2) (h p)
  refine ⟨Limits.biproduct.desc m, fun p w => ?_, fun m' h' => ?_⟩
  · rw [Limits.biproduct.ι_desc]; exact hm p w
  · refine Limits.biproduct.hom_ext' _ _ fun p => ?_
    rw [Limits.biproduct.ι_desc]; exact hu p _ (h' p)

/-- If `X ⊗ Y` has only scalar endomorphisms, every morphism `Y ⊗ X ⟶ X ⊗ Y` is a scalar multiple
of the crossing. -/
theorem mixed_rule_unique (hs : ∀ e : X ⊗ Y ⟶ X ⊗ Y, ∃ s : R, e = s • 𝟙 _)
    (g : Y ⊗ X ⟶ X ⊗ Y) : ∃ s : R, g = s • (β_ Y X).hom := by
  obtain ⟨s, e⟩ := hs ((β_ Y X).inv ≫ g)
  exact ⟨s, by rw [← cancel_epi (β_ Y X).inv, e, Linear.comp_smul, Iso.inv_hom_id]⟩

/-- The number of pairs with a `Y` to the left of an `X`. -/
def Word.inversions : ∀ {i j : ℕ}, Word i j → ℕ
  | _, _, .nil => 0
  | _, _, .x w => w.inversions
  | i, _, .y w => w.inversions + i

theorem Word.inversions_swap {i j : ℕ} {w w' : Word i j} {g} (h : Swap X Y w w' g) :
    w.inversions = w'.inversions + 1 := by
  induction h with
  | first w => simp only [inversions]; omega
  | x _ ih => exact ih
  | y _ ih => simp only [inversions, ih]; omega

/-- **A unit in the mixed rule does not matter**: counting inversions turns the families for the
crossing into the families for `z` times the crossing. -/
theorem mixed_rule_unit {c c' z : R} (hz : IsUnit z) {i j : ℕ} {Z : C}
    (f : ∀ w : Word i j, obj X Y w ⟶ Z) :
    Family c c' 1 X Y f ↔ Family c c' z X Y fun w => z ^ w.inversions • f w := by
  have key : ∀ (w : Word i j) {A : C} {u v : A ⟶ Z},
      z ^ w.inversions • u = z ^ w.inversions • v ↔ u = v :=
    fun w _ _ _ => (hz.pow _).smul_left_cancel
  constructor
  · refine fun h => ⟨fun {w _} hg => ?_, fun {w _} hg => ?_, fun {w w' _} hg => ?_⟩
    · rw [Linear.comp_smul, h.sameX hg, smul_comm]
    · rw [Linear.comp_smul, h.sameY hg, smul_comm]
    · rw [Word.inversions_swap hg, h.mixed hg, one_smul, Linear.comp_smul, smul_smul, pow_succ']
  · refine fun h => ⟨fun {w _} hg => ?_, fun {w _} hg => ?_, fun {w w' _} hg => ?_⟩
    · have := h.sameX hg
      rwa [Linear.comp_smul, smul_comm c, key] at this
    · have := h.sameY hg
      rwa [Linear.comp_smul, smul_comm c', key] at this
    · have := h.mixed hg
      rw [Linear.comp_smul, smul_smul, ← pow_succ', ← Word.inversions_swap hg, key] at this
      rw [one_smul]; exact this

/-- **A product of two lines is a line**: if `L₁` and `L₂` each have an exact dual pairing whose
evaluation is an isomorphism, then `MathlibExt.tensorExactPairing` equips `L₁ ⊗ L₂` with dual
`D₂ ⊗ D₁` whose evaluation is an isomorphism. -/
theorem IsLine.tensor {L₁ L₂ : C} (h₁ : IsLine L₁) (h₂ : IsLine L₂) : IsLine (L₁ ⊗ L₂) := by
  obtain ⟨D₁, p₁, i₁⟩ := h₁
  obtain ⟨D₂, p₂, i₂⟩ := h₂
  let _ : ExactPairing L₁ D₁ := p₁
  let _ : ExactPairing L₂ D₂ := p₂
  let _ : IsIso (ε_ L₁ D₁) := i₁
  let _ : IsIso (ε_ L₂ D₂) := i₂
  refine ⟨D₂ ⊗ D₁, MathlibExt.tensorExactPairing L₁ D₁ L₂ D₂, ?_⟩
  have heq : (𝟙 ((D₂ ⊗ D₁) ⊗ L₁ ⊗ L₂) ⊗≫ D₂ ◁ ε_ L₁ D₁ ▷ L₂ ⊗≫ ε_ L₂ D₂) =
      (α_ D₂ D₁ (L₁ ⊗ L₂)).hom ≫ (D₂ ◁ (α_ D₁ L₁ L₂).inv) ≫ (D₂ ◁ (ε_ L₁ D₁ ▷ L₂)) ≫
        (D₂ ◁ (λ_ L₂).hom) ≫ ε_ L₂ D₂ := by monoidal
  change IsIso (𝟙 ((D₂ ⊗ D₁) ⊗ L₁ ⊗ L₂) ⊗≫ D₂ ◁ ε_ L₁ D₁ ▷ L₂ ⊗≫ ε_ L₂ D₂)
  rw [heq]
  infer_instance

/-- **Complete package for `prop:exterior-states-of-a-sum-splitting`**:
1. Direct-sum splitting `Λⁿ(X ⊕ Y) ≅ ⨁_{i+j=n} Λⁱ X ⊗ Λʲ Y` by universal property (`sum_splits`);
2. Individual `(i, j)` universality, sector vanishing whenever `k < i ∨ l < j` (so every sector
   above level `k + l`, and every off-diagonal sector `(i, j) ≠ (k, l)` at level `i + j = k + l`,
   vanishes, leaving `det X ⊗ det Y` at top level `k + l`), closure of lines under tensor product
   (`IsLine (det X ⊗ det Y)`), triviality of `det X ⊗ det Y` when `det X` and `det Y` are trivial,
   and factorization of the sum's volume form as the tensor product of the two volume forms;
3. Multiplicative natural phases `φ_X = r • 𝟙_X`, `φ_Y = s • 𝟙_Y` acting on `Λⁱ X ⊗ Λʲ Y` by `rⁱ sʲ`;
4. Uniqueness of the mixed rule up to a scalar when `End(X ⊗ Y)` is scalar (`mixed_rule_unique`),
   and invariance of the exterior states up to isomorphism when `β_{Y,X}` is scaled by a unit `z`
   (`mixed_rule_unit` and universal property for `Family c c' z`). -/
theorem exterior_states_of_a_sum_complete {c c' : R} {n : ℕ}
    (E : ∀ i, ExteriorPower c X i) (E' : ∀ j, ExteriorPower c' Y j)
    {DX DY : C} {D DXc DE : ℕ → C}
    [ExactPairing X DX] [ExactPairing Y DY]
    [∀ j, ExactPairing (copies Y j) (D j)]
    [∀ i, ExactPairing (DXc i) (copies X i)]
    [∀ i, ExactPairing (DE i) (E i).obj]
    [Limits.HasBiproduct fun p : {p : ℕ × ℕ // p.1 + p.2 = n} => (E p.1.1).obj ⊗ (E' p.1.2).obj] :
    (∀ {Z : C} {f : ∀ (p : {p : ℕ × ℕ // p.1 + p.2 = n}) (w : Word p.1.1 p.1.2), obj X Y w ⟶ Z},
      (∀ p, Family c c' 1 X Y (f p)) →
      ∃! m : (Limits.biproduct fun p : {p : ℕ × ℕ // p.1 + p.2 = n} =>
          (E p.1.1).obj ⊗ (E' p.1.2).obj) ⟶ Z,
        ∀ p w, state (E p.1.1) (E' p.1.2) w ≫
          Limits.biproduct.ι (fun p : {p : ℕ × ℕ // p.1 + p.2 = n} =>
            (E p.1.1).obj ⊗ (E' p.1.2).obj) p ≫ m = f p w) ∧
    (∀ i j : ℕ,
      Family c c' 1 X Y (state (E i) (E' j)) ∧
      (∀ {Z : C} {f : ∀ w : Word i j, obj X Y w ⟶ Z}, Family c c' 1 X Y f →
        ∃! m : (E i).obj ⊗ (E' j).obj ⟶ Z, ∀ w, state (E i) (E' j) w ≫ m = f w) ∧
      (∀ {k l : ℕ}, HasDegree c X k → HasDegree c' Y l →
        (k < i ∨ l < j) →
        ∀ {Z : C} {f : ∀ w : Word i j, obj X Y w ⟶ Z}, Family c c' 1 X Y f →
          (∀ w, f w = 0) ∧ 𝟙 ((E i).obj ⊗ (E' j).obj) = 0) ∧
      (∀ {k l : ℕ}, HasDegree c X k → HasDegree c' Y l →
        (k + l < i + j ∨ (i + j = k + l ∧ (i, j) ≠ (k, l))) →
        ∀ {Z : C} {f : ∀ w : Word i j, obj X Y w ⟶ Z}, Family c c' 1 X Y f →
          (∀ w, f w = 0) ∧ 𝟙 ((E i).obj ⊗ (E' j).obj) = 0) ∧
      (IsLine (E i).obj → IsLine (E' j).obj → IsLine ((E i).obj ⊗ (E' j).obj)) ∧
      (Nonempty ((E i).obj ≅ 𝟙_ C) → Nonempty ((E' j).obj ≅ 𝟙_ C) →
        Nonempty ((E i).obj ⊗ (E' j).obj ≅ 𝟙_ C)) ∧
      (∀ (a : (E i).obj ≅ 𝟙_ C) (b : (E' j).obj ≅ 𝟙_ C) (w : Word i j),
        state (E i) (E' j) w ≫ ((a ⊗ᵢ b) ≪≫ λ_ (𝟙_ C)).hom =
          sort X Y w ≫ (((E i).π ≫ a.hom) ⊗ₘ ((E' j).π ≫ b.hom)) ≫ (λ_ (𝟙_ C)).hom) ∧
      (∀ (φ : CategoryPhase C) {r s : R}, φ.app X = r • 𝟙 X → φ.app Y = s • 𝟙 Y →
        φ.app ((E i).obj ⊗ (E' j).obj) = (r ^ i * s ^ j) • 𝟙 _)) ∧
    ((∀ e : X ⊗ Y ⟶ X ⊗ Y, ∃ s : R, e = s • 𝟙 _) →
      ∀ g : Y ⊗ X ⟶ X ⊗ Y, ∃ s : R, g = s • (β_ Y X).hom) ∧
    (∀ {i j : ℕ} {z : R}, IsUnit z →
      (∀ {Z : C} (f : ∀ w : Word i j, obj X Y w ⟶ Z),
        Family c c' 1 X Y f ↔ Family c c' z X Y fun w => z ^ w.inversions • f w) ∧
      Family c c' z X Y (fun w => z ^ w.inversions • state (E i) (E' j) w) ∧
      (∀ {Z : C} {f : ∀ w : Word i j, obj X Y w ⟶ Z}, Family c c' z X Y f →
        ∃! m : (E i).obj ⊗ (E' j).obj ⟶ Z,
          ∀ w, (z ^ w.inversions • state (E i) (E' j) w) ≫ m = f w)) := by
  refine ⟨fun h => sum_splits (D := D) (DE := DE) E E' h, fun i j => ?_, mixed_rule_unique,
    fun {i j z} hz => ?_⟩
  · obtain ⟨h1, h2, _, h4, h5⟩ :=
      exterior_states_of_a_sum (DX := DX) (DY := DY) (D := D j) (D' := DXc i) (DE := DE i)
        (E i) (E' j)
    have hvan : ∀ {k l : ℕ}, HasDegree c X k → HasDegree c' Y l → (k < i ∨ l < j) →
        ∀ {Z : C} {f : ∀ w : Word i j, obj X Y w ⟶ Z}, Family c c' 1 X Y f →
          (∀ w, f w = 0) ∧ 𝟙 ((E i).obj ⊗ (E' j).obj) = 0 := by
      intro k l hX hY hij Z f hf
      have hfz : ∀ w, f w = 0 := fun w => by
        obtain ⟨F, hF, e⟩ := family_eq_sort hf
        have z : F = 0 := by
          rcases hij with hi | hj
          · exact hF.zero_left (D := D j) fun g hg => antisymm_zero_of_lt (D := DX) hX hi g hg
          · exact hF.zero_right (D := DXc i) fun g hg => antisymm_zero_of_lt (D := DY) hY hj g hg
        rw [e, z, Limits.comp_zero]
      have hstz : ∀ w, state (E i) (E' j) w = 0 := fun w => by
        obtain ⟨F, hF, e⟩ := family_eq_sort h1
        have z : F = 0 := by
          rcases hij with hi | hj
          · exact hF.zero_left (D := D j) fun g hg => antisymm_zero_of_lt (D := DX) hX hi g hg
          · exact hF.zero_right (D := DXc i) fun g hg => antisymm_zero_of_lt (D := DY) hY hj g hg
        rw [e, z, Limits.comp_zero]
      obtain ⟨_, _, huniq⟩ := h2 h1
      have hid0 : 𝟙 ((E i).obj ⊗ (E' j).obj) = 0 :=
        (huniq (𝟙 _) (fun w => Category.comp_id _)).trans
          (huniq 0 (fun w => by rw [Limits.comp_zero, hstz w])).symm
      exact ⟨hfz, hid0⟩
    refine ⟨h1, h2, fun hX hY hij _ _ hf => hvan hX hY hij hf,
      fun {k l} hX hY htop _ _ hf => hvan hX hY ?_ hf,
      IsLine.tensor, h4, fun a b w => ?_, h5⟩
    · rcases htop with hgt | ⟨heq, hne⟩
      · omega
      · by_contra hc
        have hi : i ≤ k := by omega
        have hj : j ≤ l := by omega
        exact hne (Prod.ext (by omega) (by omega))
    · simp only [state, Iso.trans_hom, tensorIso_hom, Category.assoc]
      congr 1
      rw [← Category.assoc ((E i).π ▷ copies Y j), ← tensorHom_def, ← Category.assoc,
        tensorHom_comp_tensorHom]
  · have h1 := (exterior_states_of_a_sum (DX := DX) (DY := DY) (D := D j) (D' := DXc i)
      (DE := DE i) (E i) (E' j)).1
    refine ⟨fun f => mixed_rule_unit hz f, (mixed_rule_unit hz _).1 h1, fun {Z f} hf => ?_⟩
    obtain ⟨u, rfl⟩ := hz
    have hf' : Family c c' 1 X Y (fun w => ((u⁻¹ : Rˣ) : R) ^ w.inversions • f w) := by
      refine (mixed_rule_unit (Units.isUnit u) _).2 ?_
      have heq : (fun w => (u : R) ^ w.inversions • ((u⁻¹ : Rˣ) : R) ^ w.inversions • f w) = f := by
        funext w
        rw [smul_smul, ← mul_pow, Units.mul_inv, one_pow, one_smul]
      rwa [heq]
    obtain ⟨m, hm, huniq⟩ :=
      state_universal (D := D j) (D' := DE i) (E i) (E' j) hf'
    refine ⟨m, fun w => ?_, fun m' hm' => huniq m' fun w => ?_⟩
    · rw [Linear.smul_comp, hm w, smul_smul, ← mul_pow, Units.mul_inv, one_pow, one_smul]
    · rw [← hm' w, Linear.smul_comp, smul_smul, ← mul_pow, Units.inv_mul, one_pow, one_smul]

end MathlibExt.ForceOfAStrand
