import MathlibExt.BiproductDuality
import MathlibExt.ExteriorStatesOfASum
import MathlibExt.PairTerms
import Mathlib.Basic.Finite.Prod

/-!
# The exterior powers of a charged strand, and of a sum

`Y` is a strand and `T` an object that `Y` does not see (`Transparent Y T`), whose crossing with itself is a scalar `t`.

* `shuffle`: `n` copies of `Y ⊗ T` are `n` copies of `Y` and `n` copies of `T`.
* `crossing_shuffle`: a crossing of two copies of `Y ⊗ T` is `t` times the crossing of the copies of `Y`.
* `chargedExterior`: so `Λⁿ (Y ⊗ T) = Λⁿ Y ⊗ Tⁿ`, where the scalar of `Y ⊗ T` is `c t`.
* `SumStates`: the exterior states of a sum `X ⊕ Y` at all levels `n` with `P n`, by their universal property. For
  `P n = (n = m)` this is `Λᵐ (X ⊕ Y)`; for `P = Even` and `P = Odd` it is the even and the odd exterior object.
* `SumStates.iso`: two such objects are isomorphic.
* `sumStates`: if the exterior powers of `X` end at `k` and those of `Y` at `l`, the finite sum of `Λⁱ X ⊗ Λʲ Y` over
  `i ≤ k`, `j ≤ l` with `P (i + j)` is such an object.
-/

set_option autoImplicit false

namespace MathlibExt.ForceOfAStrand

open CategoryTheory MonoidalCategory BraidedCategory MathlibExt.MugerCentre Word

universe v u w

variable {C : Type u} [Category.{v} C] [MonoidalCategory C] [BraidedCategory C]

/-- The exchange of middle factors as an isomorphism. -/
def middleIso (a x a' x' : C) : (a ⊗ x) ⊗ (a' ⊗ x') ≅ (a ⊗ a') ⊗ (x ⊗ x') where
  hom := tensorμ a x a' x'
  inv := tensorδ a x a' x'

/-- Copies of a product are a product of copies. -/
def shuffle (Y T : C) : ∀ n, copies (Y ⊗ T) n ≅ copies Y n ⊗ copies T n
  | 0 => (λ_ (𝟙_ C)).symm
  | n + 1 => whiskerLeftIso (Y ⊗ T) (shuffle Y T n) ≪≫ middleIso Y T (copies Y n) (copies T n)

/-- Two neighbouring copies of a product are exchanged as their factors are. -/
theorem first_shuffle {Y T : C} (h : Transparent Y T) (A B : C) :
    ((α_ (Y ⊗ T) (Y ⊗ T) (A ⊗ B)).inv ≫ (β_ (Y ⊗ T) (Y ⊗ T)).hom ▷ (A ⊗ B) ≫ (α_ (Y ⊗ T) (Y ⊗ T) (A ⊗ B)).hom) ≫
        (Y ⊗ T) ◁ tensorμ Y T A B ≫ tensorμ Y T (Y ⊗ A) (T ⊗ B) =
      ((Y ⊗ T) ◁ tensorμ Y T A B ≫ tensorμ Y T (Y ⊗ A) (T ⊗ B)) ≫
        (((α_ Y Y A).inv ≫ (β_ Y Y).hom ▷ A ≫ (α_ Y Y A).hom) ⊗ₘ
          ((α_ T T B).inv ≫ (β_ T T).hom ▷ B ≫ (α_ T T B).hom)) := by
  have a := tensor_associativity Y T Y T A B
  have a' : (Y ⊗ T) ◁ tensorμ Y T A B ≫ tensorμ Y T (Y ⊗ A) (T ⊗ B) = (α_ (Y ⊗ T) (Y ⊗ T) (A ⊗ B)).inv ≫
      tensorμ Y T Y T ▷ (A ⊗ B) ≫ tensorμ (Y ⊗ Y) (T ⊗ T) A B ≫ ((α_ Y Y A).hom ⊗ₘ (α_ T T B).hom) := by
    rw [a, Iso.inv_hom_id_assoc]
  rw [a']
  simp only [Category.assoc, Iso.hom_inv_id_assoc]
  rw [← comp_whiskerRight_assoc, braiding_split h, comp_whiskerRight_assoc, tensorμ_natural_left_assoc]
  simp only [tensorHom_comp_tensorHom, Iso.hom_inv_id_assoc]

variable [Preadditive C] [MonoidalPreadditive C]
variable {R : Type w} [CommRing R] [Linear R C] [MonoidalLinear R C]

section Charged

variable {Y T : C} {t : R}

theorem first_shuffle_smul (h : Transparent Y T) (ht : (β_ T T).hom = t • 𝟙 _) (n : ℕ) :
    ((α_ (Y ⊗ T) (Y ⊗ T) (copies (Y ⊗ T) n)).inv ≫ (β_ (Y ⊗ T) (Y ⊗ T)).hom ▷ copies (Y ⊗ T) n ≫
        (α_ (Y ⊗ T) (Y ⊗ T) (copies (Y ⊗ T) n)).hom) ≫ (shuffle Y T (n + 2)).hom =
      t • ((shuffle Y T (n + 2)).hom ≫
        ((α_ Y Y (copies Y n)).inv ≫ (β_ Y Y).hom ▷ copies Y n ≫ (α_ Y Y (copies Y n)).hom) ▷ copies T (n + 2)) := by
  have e : (shuffle Y T (n + 2)).hom = (Y ⊗ T) ◁ ((Y ⊗ T) ◁ (shuffle Y T n).hom) ≫
      ((Y ⊗ T) ◁ tensorμ Y T (copies Y n) (copies T n) ≫ tensorμ Y T (Y ⊗ copies Y n) (T ⊗ copies T n)) := by
    change (Y ⊗ T) ◁ ((Y ⊗ T) ◁ (shuffle Y T n).hom ≫ tensorμ Y T (copies Y n) (copies T n)) ≫
      tensorμ Y T (Y ⊗ copies Y n) (T ⊗ copies T n) = _
    rw [MonoidalCategory.whiskerLeft_comp, Category.assoc]
  have s : (α_ T T (copies T n)).inv ≫ (β_ T T).hom ▷ copies T n ≫ (α_ T T (copies T n)).hom = t • 𝟙 _ := by
    rw [ht, MonoidalLinear.smul_whiskerRight]; simp
  have c := cross_natural (Y ⊗ T) (Y ⊗ T) (shuffle Y T n).hom
  simp only [cross] at c
  rw [e, ← Category.assoc, ← c, Category.assoc, first_shuffle h, s]
  simp only [Category.assoc]
  rw [tensorHom_def, MonoidalLinear.whiskerLeft_smul]
  simp

/-- **A crossing of copies of `Y ⊗ T`** is `t` times the same crossing of the copies of `Y`. -/
theorem crossing_shuffle (h : Transparent Y T) (ht : (β_ T T).hom = t • 𝟙 _) {n : ℕ}
    {g : copies (Y ⊗ T) n ⟶ copies (Y ⊗ T) n} (hg : Crossing (Y ⊗ T) n g) :
    ∃ g', Crossing Y n g' ∧ g ≫ (shuffle Y T n).hom = t • ((shuffle Y T n).hom ≫ g' ▷ copies T n) := by
  induction hg with
  | first n => exact ⟨_, .first n, first_shuffle_smul h ht n⟩
  | @later n g _ ih =>
    obtain ⟨g', hg', e⟩ := ih
    refine ⟨_, .later hg', ?_⟩
    change (Y ⊗ T) ◁ g ≫ (Y ⊗ T) ◁ (shuffle Y T n).hom ≫ tensorμ Y T (copies Y n) (copies T n) =
      t • (((Y ⊗ T) ◁ (shuffle Y T n).hom ≫ tensorμ Y T (copies Y n) (copies T n)) ≫ (Y ◁ g') ▷ (T ⊗ copies T n))
    have m := tensorμ_natural_right Y T g' (𝟙 (copies T n))
    simp only [tensorHom_id, MonoidalCategory.whiskerLeft_id] at m
    rw [← MonoidalCategory.whiskerLeft_comp_assoc, e, MonoidalLinear.whiskerLeft_smul, Linear.smul_comp,
      MonoidalCategory.whiskerLeft_comp, Category.assoc, Category.assoc, m]

/-- Every crossing of copies of `Y` arises in this way. -/
theorem exists_crossing_shuffle (h : Transparent Y T) (ht : (β_ T T).hom = t • 𝟙 _) {n : ℕ}
    {g' : copies Y n ⟶ copies Y n} (hg : Crossing Y n g') :
    ∃ g, Crossing (Y ⊗ T) n g ∧ g ≫ (shuffle Y T n).hom = t • ((shuffle Y T n).hom ≫ g' ▷ copies T n) := by
  induction hg with
  | first n => exact ⟨_, .first n, first_shuffle_smul h ht n⟩
  | @later n g' _ ih =>
    obtain ⟨g, hg, e⟩ := ih
    refine ⟨_, .later hg, ?_⟩
    change (Y ⊗ T) ◁ g ≫ (Y ⊗ T) ◁ (shuffle Y T n).hom ≫ tensorμ Y T (copies Y n) (copies T n) =
      t • (((Y ⊗ T) ◁ (shuffle Y T n).hom ≫ tensorμ Y T (copies Y n) (copies T n)) ≫ (Y ◁ g') ▷ (T ⊗ copies T n))
    have m := tensorμ_natural_right Y T g' (𝟙 (copies T n))
    simp only [tensorHom_id, MonoidalCategory.whiskerLeft_id] at m
    rw [← MonoidalCategory.whiskerLeft_comp_assoc, e, MonoidalLinear.whiskerLeft_smul, Linear.smul_comp,
      MonoidalCategory.whiskerLeft_comp, Category.assoc, Category.assoc, m]

variable {c : R} {t : Rˣ} {n : ℕ}

/-- An antisymmetric map on copies of `Y ⊗ T` is one on copies of `Y`, with `Tⁿ` carried along. -/
theorem antisymm_curry (h : Transparent Y T) (ht : (β_ T T).hom = (t : R) • 𝟙 _) {D Z : C} [ExactPairing (copies T n) D]
    {f : copies (Y ⊗ T) n ⟶ Z} (hf : Antisymm (c * t) f) :
    Antisymm c (tensorRightHomEquiv (copies Y n) (copies T n) D Z ((shuffle Y T n).inv ≫ f)) := fun g' hg' => by
  obtain ⟨g, hg, e⟩ := exists_crossing_shuffle h ht hg'
  rw [← curry_left, ← curry_left_smul]
  congr 1
  have e' : g' ▷ copies T n ≫ (shuffle Y T n).inv = ((t⁻¹ : Rˣ) : R) • ((shuffle Y T n).inv ≫ g) := by
    rw [← cancel_mono (shuffle Y T n).hom, ← cancel_epi (shuffle Y T n).hom]
    simp only [Category.assoc, Iso.inv_hom_id, Category.comp_id, Linear.smul_comp, Linear.comp_smul, Iso.hom_inv_id_assoc]
    rw [e, smul_smul, Units.inv_mul, one_smul]
  rw [← Category.assoc, e', Linear.smul_comp, Category.assoc, hf g hg, Linear.comp_smul, smul_smul, mul_left_comm,
    Units.inv_mul, mul_one]

/-- **The exterior powers of a charged strand**: `Λⁿ (Y ⊗ T) = Λⁿ Y ⊗ Tⁿ`. -/
def chargedExterior (h : Transparent Y T) (ht : (β_ T T).hom = (t : R) • 𝟙 _) (E : ExteriorPower c Y n) (D : C)
    [ExactPairing (copies T n) D] : ExteriorPower (c * t) (Y ⊗ T) n where
  obj := E.obj ⊗ copies T n
  π := (shuffle Y T n).hom ≫ E.π ▷ copies T n
  anti g hg := by
    obtain ⟨g', hg', e⟩ := crossing_shuffle h ht hg
    rw [← Category.assoc, e, Linear.smul_comp, Category.assoc, ← comp_whiskerRight, E.anti g' hg',
      MonoidalLinear.smul_whiskerRight, Linear.comp_smul, smul_smul, mul_comm]
  desc {Z} f hf := (tensorRightHomEquiv E.obj (copies T n) D Z).symm (E.desc _ (antisymm_curry (D := D) h ht hf))
  fac {Z} f hf := by
    rw [Category.assoc, ← tensorRightHomEquiv_symm_naturality, E.fac, Equiv.symm_apply_apply, Iso.hom_inv_id_assoc]
  uniq g g' e := by
    rw [Category.assoc, Category.assoc, cancel_epi] at e
    exact cancel_quotient_left (D := D) E e

/-- If copies of `Y` have no antisymmetric map, neither have copies of `Y ⊗ T`. -/
theorem charged_zero (h : Transparent Y T) (ht : (β_ T T).hom = (t : R) • 𝟙 _) (D : C) [ExactPairing (copies T n) D]
    (hz : ∀ {Z : C} (f : copies Y n ⟶ Z), Antisymm c f → f = 0) {Z : C} (f : copies (Y ⊗ T) n ⟶ Z)
    (hf : Antisymm (c * t) f) : f = 0 := by
  have h1 := hz _ (antisymm_curry (D := D) h ht hf)
  have h2 : (shuffle Y T n).inv ≫ f = 0 := by
    apply (tensorRightHomEquiv (copies Y n) (copies T n) D Z).injective
    rw [h1, ← zero_smul R (0 : copies Y n ⊗ copies T n ⟶ Z), curry_left_smul, zero_smul]
  rw [← cancel_epi (shuffle Y T n).inv, h2, Limits.comp_zero]

omit [MonoidalPreadditive C] [MonoidalLinear R C] in
/-- An isomorphic object crosses itself by the same scalar. -/
theorem braiding_scalar_of_iso {A B : C} (e : A ≅ B) {r : R} (h : (β_ B B).hom = r • 𝟙 _) : (β_ A A).hom = r • 𝟙 _ := by
  have n := BraidedCategory.braiding_naturality e.hom e.hom
  rw [h, Linear.comp_smul, Category.comp_id] at n
  rw [← cancel_mono (e.hom ⊗ₘ e.hom), ← n, Linear.smul_comp, Category.id_comp]

end Charged

omit [BraidedCategory C] [Preadditive C] [MonoidalPreadditive C] in
/-- Copies of isomorphic objects are isomorphic. -/
def copiesIso {A B : C} (e : A ≅ B) : ∀ n, copies A n ≅ copies B n
  | 0 => Iso.refl _
  | n + 1 => e ⊗ᵢ copiesIso e n

section Sum

variable {c c' : R} {X Y : C}

omit [MonoidalPreadditive C] [MonoidalLinear R C] in
theorem Family.comp {i j : ℕ} {Z Z' : C} {f : ∀ w : Word i j, Word.obj X Y w ⟶ Z} (h : Family c c' 1 X Y f) (m : Z ⟶ Z') :
    Family c c' 1 X Y fun w => f w ≫ m where
  sameX hg := by rw [← Category.assoc, h.sameX hg, Linear.smul_comp]
  sameY hg := by rw [← Category.assoc, h.sameY hg, Linear.smul_comp]
  mixed hg := by rw [h.mixed hg, one_smul, one_smul, Category.assoc]

omit [MonoidalPreadditive C] [MonoidalLinear R C] in
theorem Family.zero {i j : ℕ} (Z : C) : Family c c' 1 X Y fun w : Word i j => (0 : Word.obj X Y w ⟶ Z) where
  sameX _ := by simp
  sameY _ := by simp
  mixed _ := by simp

variable (c c' X Y) in
/-- **The exterior states of `X ⊕ Y` at the levels `n` with `P n`**: the universal antisymmetric family on all words of
these lengths. -/
structure SumStates (P : ℕ → Prop) where
  /-- the object -/
  obj : C
  /-- a word as a state -/
  ι : ∀ (p : ℕ × ℕ) (_ : P (p.1 + p.2)) (w : Word p.1 p.2), Word.obj X Y w ⟶ obj
  family : ∀ p h, Family c c' 1 X Y (ι p h)
  /-- the map induced by an antisymmetric family -/
  desc : ∀ {Z : C} (f : ∀ (p : ℕ × ℕ) (_ : P (p.1 + p.2)) (w : Word p.1 p.2), Word.obj X Y w ⟶ Z),
    (∀ p h, Family c c' 1 X Y (f p h)) → (obj ⟶ Z)
  fac : ∀ {Z : C} (f : ∀ (p : ℕ × ℕ) (_ : P (p.1 + p.2)) (w : Word p.1 p.2), Word.obj X Y w ⟶ Z)
    (hf : ∀ p h, Family c c' 1 X Y (f p h)) (p h w), ι p h w ≫ desc f hf = f p h w
  uniq : ∀ {Z : C} (g g' : obj ⟶ Z), (∀ p h w, ι p h w ≫ g = ι p h w ≫ g') → g = g'

/-- **Two such objects are isomorphic.** -/
def SumStates.iso {P : ℕ → Prop} (E F : SumStates c c' X Y P) : E.obj ≅ F.obj where
  hom := E.desc F.ι F.family
  inv := F.desc E.ι E.family
  hom_inv_id := E.uniq _ _ fun p h w => by rw [← Category.assoc, E.fac, F.fac, Category.comp_id]
  inv_hom_id := F.uniq _ _ fun p h w => by rw [← Category.assoc, F.fac, E.fac, Category.comp_id]

/-- An isomorphic object holds the same states. -/
def SumStates.ofIso {P : ℕ → Prop} (E : SumStates c c' X Y P) {A : C} (e : E.obj ≅ A) : SumStates c c' X Y P where
  obj := A
  ι p h w := E.ι p h w ≫ e.hom
  family p h := (E.family p h).comp e.hom
  desc f hf := e.inv ≫ E.desc f hf
  fac f hf p h w := by rw [Category.assoc, Iso.hom_inv_id_assoc, E.fac]
  uniq g g' H := by
    rw [← cancel_epi e.hom]
    exact E.uniq _ _ fun p h w => by rw [← Category.assoc, ← Category.assoc, H]

open Limits

variable [HasFiniteBiproducts C] (E : ∀ i, ExteriorPower c X i) (E' : ∀ j, ExteriorPower c' Y j) (k l : ℕ) (P : ℕ → Prop)

/-- The positions `(i, j)` with `i ≤ k`, `j ≤ l` and `P (i + j)`. -/
abbrev Place := {p : Fin (k + 1) × Fin (l + 1) // P (p.1.val + p.2.val)}

/-- The sum of `Λⁱ X ⊗ Λʲ Y` over the positions. -/
noncomputable def sumObj : C := ⨁ fun p : Place k l P => (E p.1.1).obj ⊗ (E' p.1.2).obj

variable {k l}

/-- The summand at the position `(i, j)`. -/
noncomputable def sumIncl (i j : ℕ) (hi : i < k + 1) (hj : j < l + 1) (h : P (i + j)) :
    (E i).obj ⊗ (E' j).obj ⟶ sumObj E E' k l P :=
  biproduct.ι (fun p : Place k l P => (E p.1.1).obj ⊗ (E' p.1.2).obj) ⟨(⟨i, hi⟩, ⟨j, hj⟩), h⟩

/-- A map out of the sum from its parts. -/
noncomputable def sumDesc {Z : C} (m : ∀ p : Place k l P, (E p.1.1).obj ⊗ (E' p.1.2).obj ⟶ Z) : sumObj E E' k l P ⟶ Z :=
  biproduct.desc m

omit [MonoidalPreadditive C] [MonoidalLinear R C] in
theorem sumIncl_desc {Z : C} (m : ∀ p : Place k l P, (E p.1.1).obj ⊗ (E' p.1.2).obj ⟶ Z) (i j : ℕ) (hi : i < k + 1)
    (hj : j < l + 1) (h : P (i + j)) : sumIncl E E' P i j hi hj h ≫ sumDesc E E' P m = m ⟨(⟨i, hi⟩, ⟨j, hj⟩), h⟩ :=
  biproduct.ι_desc _ _

variable (k l) in
/-- A word as a state of the sum. -/
noncomputable def sumState (p : ℕ × ℕ) (h : P (p.1 + p.2)) (w : Word p.1 p.2) : Word.obj X Y w ⟶ sumObj E E' k l P :=
  if hp : p.1 < k + 1 ∧ p.2 < l + 1 then state (E p.1) (E' p.2) w ≫ sumIncl E E' P p.1 p.2 hp.1 hp.2 h else 0

omit [MonoidalPreadditive C] [MonoidalLinear R C] in
theorem sumState_of (p : ℕ × ℕ) (h : P (p.1 + p.2)) (hp : p.1 < k + 1 ∧ p.2 < l + 1) (w : Word p.1 p.2) :
    sumState E E' k l P p h w = state (E p.1) (E' p.2) w ≫ sumIncl E E' P p.1 p.2 hp.1 hp.2 h := dite_eq_left hp

omit [MonoidalPreadditive C] [MonoidalLinear R C] in
theorem sumState_not (p : ℕ × ℕ) (h : P (p.1 + p.2)) (hp : ¬ (p.1 < k + 1 ∧ p.2 < l + 1)) (w : Word p.1 p.2) :
    sumState E E' k l P p h w = 0 := dite_eq_right hp

/-- **The exterior states of a sum** as a finite sum, if the exterior powers of `X` end at `k` and those of `Y` at `l`. -/
noncomputable def sumStates (DX DY DE : ℕ → C) [∀ i, ExactPairing (DX i) (copies X i)] [∀ j, ExactPairing (copies Y j) (DY j)]
    [∀ i, ExactPairing (DE i) (E i).obj]
    (hX : ∀ i, k < i → ∀ {Z : C} (f : copies X i ⟶ Z), Antisymm c f → f = 0)
    (hY : ∀ j, l < j → ∀ {Z : C} (f : copies Y j ⟶ Z), Antisymm c' f → f = 0) : SumStates c c' X Y P where
  obj := sumObj E E' k l P
  ι := sumState E E' k l P
  family p h := by
    by_cases hp : p.1 < k + 1 ∧ p.2 < l + 1
    · rw [funext (sumState_of E E' P p h hp)]
      exact (twoGroups_state (E p.1) (E' p.2)).family.comp _
    · rw [funext (sumState_not E E' P p h hp)]
      exact .zero _
  desc f hf := sumDesc E E' P fun p : Place k l P =>
    (state_universal (D := DY p.1.2) (D' := DE p.1.1) (E p.1.1) (E' p.1.2) (hf (p.1.1.val, p.1.2.val) p.2)).choose
  fac f hf p h w := by
    by_cases hp : p.1 < k + 1 ∧ p.2 < l + 1
    · rw [sumState_of E E' P p h hp, Category.assoc, sumIncl_desc]
      exact (state_universal (D := DY p.2) (D' := DE p.1) (E p.1) (E' p.2) (hf p h)).choose_spec.1 w
    · rw [sumState_not E E' P p h hp, zero_comp]
      obtain ⟨F, hF, e⟩ := family_eq_sort (hf p h)
      have z : F = 0 := by
        rcases (by omega : k < p.1 ∨ l < p.2) with hi | hj
        · exact hF.zero_left (D := DY p.2) fun f hf => hX _ hi f hf
        · exact hF.zero_right (D := DX p.1) fun f hf => hY _ hj f hf
      rw [e, z, comp_zero]
  uniq {Z} g g' H := biproduct.hom_ext' _ _ fun p => by
    have hp : p.1.1.val < k + 1 ∧ p.1.2.val < l + 1 := ⟨p.1.1.isLt, p.1.2.isLt⟩
    refine (state_universal (D := DY p.1.2) (D' := DE p.1.1) (E p.1.1) (E' p.1.2)
      ((twoGroups_state (E p.1.1) (E' p.1.2)).family.comp
        (sumIncl E E' P p.1.1 p.1.2 hp.1 hp.2 p.2 ≫ g'))).unique (fun w => ?_) fun w => rfl
    have := H (p.1.1.val, p.1.2.val) p.2 w
    rw [sumState_of E E' P _ _ hp, Category.assoc, Category.assoc] at this
    exact this

end Sum

end MathlibExt.ForceOfAStrand
