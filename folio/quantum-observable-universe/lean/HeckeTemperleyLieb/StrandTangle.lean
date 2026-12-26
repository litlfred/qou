import HeckeTemperleyLieb.BraidedTensorPowerAction
import Mathlib.CategoryTheory.Monoidal.Rigid.Basic

/-!
# The tangle relations on the tensor powers of a self-dual object

Bean `qou-kzjb`. Let `X` be an object of a monoidal category. An endomorphism `f` of `X ⊗ X` acts on
the strands `i`, `i + 1` of `X^{⊗(n+1)}` (`strand`). This is functorial in `f`, and the actions on
disjoint pairs of strands commute (`strand_comm`). An endomorphism of `X ⊗ X ⊗ X` acts on three
neighbouring strands (`triple`), so a relation between endomorphisms of `X ⊗ X ⊗ X` holds on every
number of strands.

Now let the category be braided and let `X` be its own dual, with unit `η : 𝟙 ⟶ X ⊗ X` and counit
`ε : X ⊗ X ⟶ 𝟙`. Put `e = ε ≫ η` (`capCup`) and `β = β_{X,X}`. For neighbouring pairs `i`, `j` of
strands,

* `capCup_capCup`: `e_i e_j e_i = e_i`, by the zigzag identities;
* `cross_cross_capCup`, `capCup_cross_cross`: `β_i β_j e_i = e_j e_i` and `e_i β_j β_i = e_i e_j`,
  because the braiding is natural and a cup or a cap can be moved past a strand.

These are the tangle relations of the Birman–Murakami–Wenzl algebra. No linear structure, no twist
and no semisimplicity is used, and `X` is any self-dual object of any braided category.

Base ring (§7c): none. Sorry-free.

-- Ref: [birmanwenzl1989] Trans. Amer. Math. Soc. 313 (1989) 249–273
-- Ref: [kassel1995] Quantum Groups, Ch. XIV
-/

set_option autoImplicit false

universe v u

namespace QOU.HeckeTemperleyLieb.BraidedTensorPowerAction

open CategoryTheory MonoidalCategory

variable {C : Type u} [Category.{v} C] [MonoidalCategory C]

/-! ## 1. Endomorphisms on neighbouring strands -/

/-- `f` on the first two strands, with `Y` behind them. -/
def head {X : C} (f : X ⊗ X ⟶ X ⊗ X) (Y : C) : X ⊗ (X ⊗ Y) ⟶ X ⊗ (X ⊗ Y) :=
  (α_ X X Y).inv ≫ f ▷ Y ≫ (α_ X X Y).hom

theorem head_comp {X : C} (f g : X ⊗ X ⟶ X ⊗ X) (Y : C) :
    head f Y ≫ head g Y = head (f ≫ g) Y := by
  simp [head]

theorem head_id (X Y : C) : head (𝟙 (X ⊗ X)) Y = 𝟙 _ := by simp [head]

theorem head_natural {X : C} (f : X ⊗ X ⟶ X ⊗ X) {Y Z : C} (g : Y ⟶ Z) :
    head f Y ≫ X ◁ X ◁ g = X ◁ X ◁ g ≫ head f Z := by
  have e : ∀ {Y Z : C} (g : Y ⟶ Z), X ◁ X ◁ g = (α_ X X Y).inv ≫ (X ⊗ X) ◁ g ≫ (α_ X X Z).hom := by
    intro Y Z g; monoidal
  simp only [head, e, Category.assoc, Iso.hom_inv_id_assoc]
  rw [whisker_exchange_assoc]

/-- `f` on the strands `i`, `i + 1` of `X^{⊗(n+1)}`. -/
def strand {X : C} (f : X ⊗ X ⟶ X ⊗ X) :
    (n : ℕ) → Fin n → (strandPow X (n + 1) ⟶ strandPow X (n + 1))
  | 0, i => i.elim0
  | n + 1, i => Fin.cases (head f (strandPow X n)) (fun j => X ◁ strand f n j) i

theorem strand_zero {X : C} (f : X ⊗ X ⟶ X ⊗ X) (n : ℕ) :
    strand f (n + 1) 0 = head f (strandPow X n) := rfl

theorem strand_succ {X : C} (f : X ⊗ X ⟶ X ⊗ X) (n : ℕ) (j : Fin n) :
    strand f (n + 1) j.succ = X ◁ strand f n j := rfl

theorem strand_comp {X : C} (f g : X ⊗ X ⟶ X ⊗ X) :
    ∀ (n : ℕ) (i : Fin n), strand f n i ≫ strand g n i = strand (f ≫ g) n i
  | 0, i => i.elim0
  | n + 1, i => by
      rcases Fin.eq_zero_or_eq_succ i with rfl | ⟨i, rfl⟩
      · exact head_comp f g _
      · exact (whiskerLeft_comp _ _ _).symm.trans (congrArg (X ◁ ·) (strand_comp f g n i))

theorem strand_id (X : C) : ∀ (n : ℕ) (i : Fin n), strand (𝟙 (X ⊗ X)) n i = 𝟙 _
  | 0, i => i.elim0
  | n + 1, i => by
      rcases Fin.eq_zero_or_eq_succ i with rfl | ⟨i, rfl⟩
      · exact head_id X _
      · exact (congrArg (X ◁ ·) (strand_id X n i)).trans (whiskerLeft_id _ _)

/-- **Far commutation**: endomorphisms on disjoint pairs of strands commute. -/
theorem strand_comm {X : C} (f g : X ⊗ X ⟶ X ⊗ X) : ∀ (n : ℕ) (i j : Fin n), (i : ℕ) + 2 ≤ j →
    strand f n i ≫ strand g n j = strand g n j ≫ strand f n i
  | 0, i, _, _ => i.elim0
  | 1, i, j, h => by omega
  | n + 2, i, j, h => by
      obtain ⟨j, rfl⟩ := Fin.exists_succ_eq_of_ne_zero (x := j) (by rintro rfl; simp at h)
      rcases Fin.eq_zero_or_eq_succ i with rfl | ⟨i, rfl⟩
      · obtain ⟨k, rfl⟩ := Fin.exists_succ_eq_of_ne_zero (x := j) (by rintro rfl; simp at h)
        exact head_natural f (strand g n k)
      · have ih := strand_comm f g (n + 1) i j (by simpa using h)
        change X ◁ _ ≫ X ◁ _ = X ◁ _ ≫ X ◁ _
        rw [← whiskerLeft_comp, ih, whiskerLeft_comp]

/-- `f` on three strands, with `Y` behind them. -/
def head₃ {X : C} (f : X ⊗ X ⊗ X ⟶ X ⊗ X ⊗ X) (Y : C) : X ⊗ X ⊗ X ⊗ Y ⟶ X ⊗ X ⊗ X ⊗ Y :=
  𝟙 _ ⊗≫ f ▷ Y ⊗≫ 𝟙 _

/-- `f` on the strands `i`, `i + 1`, `i + 2` of `X^{⊗(n+2)}`. -/
def triple {X : C} (f : X ⊗ X ⊗ X ⟶ X ⊗ X ⊗ X) :
    (n : ℕ) → Fin n → (strandPow X (n + 2) ⟶ strandPow X (n + 2))
  | 0, i => i.elim0
  | n + 1, i => Fin.cases (head₃ f (strandPow X n)) (fun j => X ◁ triple f n j) i

theorem triple_comp {X : C} (f g : X ⊗ X ⊗ X ⟶ X ⊗ X ⊗ X) :
    ∀ (n : ℕ) (i : Fin n), triple f n i ≫ triple g n i = triple (f ≫ g) n i
  | 0, i => i.elim0
  | n + 1, i => by
      rcases Fin.eq_zero_or_eq_succ i with rfl | ⟨i, rfl⟩
      · change head₃ f _ ≫ head₃ g _ = head₃ (f ≫ g) _
        simp only [head₃]; monoidal
      · exact (whiskerLeft_comp _ _ _).symm.trans (congrArg (X ◁ ·) (triple_comp f g n i))

/-- An endomorphism of the first two of three strands. -/
theorem triple_head {X : C} (f : X ⊗ X ⟶ X ⊗ X) :
    ∀ (n : ℕ) (i : Fin n), triple (head f X) n i = strand f (n + 1) i.castSucc
  | 0, i => i.elim0
  | n + 1, i => by
      rcases Fin.eq_zero_or_eq_succ i with rfl | ⟨i, rfl⟩
      · change head₃ (head f X) _ = head f (X ⊗ strandPow X n)
        simp only [head₃, head]; monoidal
      · exact congrArg (X ◁ ·) (triple_head f n i)

/-- An endomorphism of the last two of three strands. -/
theorem triple_tail {X : C} (f : X ⊗ X ⟶ X ⊗ X) :
    ∀ (n : ℕ) (i : Fin n), triple (X ◁ f) n i = strand f (n + 1) i.succ
  | 0, i => i.elim0
  | n + 1, i => by
      rcases Fin.eq_zero_or_eq_succ i with rfl | ⟨i, rfl⟩
      · change head₃ (X ◁ f) _ = X ◁ head f (strandPow X n)
        simp only [head₃, head]; monoidal
      · exact congrArg (X ◁ ·) (triple_tail f n i)

/-- Neighbouring pairs of strands lie in three strands. -/
theorem exists_triple {n : ℕ} {i j : Fin n} (h : (i : ℕ) + 1 = j) :
    ∃ (m : ℕ) (k : Fin m) (hm : n = m + 1), i = Fin.cast hm.symm k.castSucc ∧
      j = Fin.cast hm.symm k.succ := by
  obtain _ | m := n
  · exact i.elim0
  · exact ⟨m, ⟨i, by omega⟩, rfl, Fin.ext rfl, Fin.ext h.symm⟩

/-! ## 2. The tangle relations -/

section Tangle

variable (X : C) [ExactPairing X X]

/-- The cap followed by the cup of a self-dual object. -/
def capCup : X ⊗ X ⟶ X ⊗ X := ε_ X X ≫ η_ X X

theorem capCup_capCup : ∀ {n : ℕ} {i j : Fin n}, (i : ℕ) + 1 = j →
    strand (capCup X) n i ≫ strand (capCup X) n j ≫ strand (capCup X) n i = strand (capCup X) n i ∧
      strand (capCup X) n j ≫ strand (capCup X) n i ≫ strand (capCup X) n j =
        strand (capCup X) n j := by
  intro n i j h
  obtain ⟨m, k, rfl, rfl, rfl⟩ := exists_triple h
  have h1 := ExactPairing.evaluation_coevaluation X X
  have h2 := ExactPairing.coevaluation_evaluation X X
  constructor
  · change strand _ _ k.castSucc ≫ strand _ _ k.succ ≫ strand _ _ k.castSucc = strand _ _ k.castSucc
    rw [← triple_head, ← triple_tail, triple_comp, triple_comp]
    congr 1
    simp only [head, capCup, comp_whiskerRight, MonoidalCategory.whiskerLeft_comp, Category.assoc]
    rw [reassoc_of% h1, reassoc_of% h2]
    simp
  · change strand _ _ k.succ ≫ strand _ _ k.castSucc ≫ strand _ _ k.succ = strand _ _ k.succ
    rw [← triple_head, ← triple_tail, triple_comp, triple_comp]
    congr 1
    simp only [head, capCup, comp_whiskerRight, MonoidalCategory.whiskerLeft_comp, Category.assoc]
    rw [reassoc_of% h2, reassoc_of% h1]
    simp

variable [BraidedCategory C]

theorem cross_hom_eq_strand (X : C) : ∀ (n : ℕ) (i : Fin n),
    (cross X n i).hom = strand (β_ X X).hom n i
  | 0, i => i.elim0
  | n + 1, i => by
      rcases Fin.eq_zero_or_eq_succ i with rfl | ⟨i, rfl⟩
      · rfl
      · exact congrArg (X ◁ ·) (cross_hom_eq_strand X n i)

/-- A cup moves past a strand. -/
theorem cup_slide : η_ X X ▷ X ≫ (α_ X X X).hom ≫ X ◁ (β_ X X).hom ≫ (α_ X X X).inv ≫
    (β_ X X).hom ▷ X ≫ (α_ X X X).hom = (λ_ X).hom ≫ (ρ_ X).inv ≫ X ◁ η_ X X := by
  have := BraidedCategory.braiding_naturality_left (η_ X X) X
  rw [BraidedCategory.braiding_tensor_left_hom] at this
  simpa using this

/-- A cup moves past a strand, from the other side. -/
theorem cup_slide' : X ◁ η_ X X ≫ (α_ X X X).inv ≫ (β_ X X).hom ▷ X ≫ (α_ X X X).hom ≫
    X ◁ (β_ X X).hom = (ρ_ X).hom ≫ (λ_ X).inv ≫ η_ X X ▷ X ≫ (α_ X X X).hom := by
  have := BraidedCategory.braiding_naturality_right X (η_ X X)
  rw [BraidedCategory.braiding_tensor_right_hom] at this
  rw [← cancel_mono (α_ X X X).inv]
  simpa using this

/-- A cap moves past a strand. -/
theorem cap_slide : (α_ X X X).inv ≫ (β_ X X).hom ▷ X ≫ (α_ X X X).hom ≫ X ◁ (β_ X X).hom ≫
    (α_ X X X).inv ≫ ε_ X X ▷ X = X ◁ ε_ X X ≫ (ρ_ X).hom ≫ (λ_ X).inv := by
  have := BraidedCategory.braiding_naturality_right X (ε_ X X)
  rw [BraidedCategory.braiding_tensor_right_hom] at this
  simpa using this.symm

/-- A cap moves past a strand, from the other side. -/
theorem cap_slide' : X ◁ (β_ X X).hom ≫ (α_ X X X).inv ≫ (β_ X X).hom ▷ X ≫ (α_ X X X).hom ≫
    X ◁ ε_ X X = (α_ X X X).inv ≫ ε_ X X ▷ X ≫ (λ_ X).hom ≫ (ρ_ X).inv := by
  have := BraidedCategory.braiding_naturality_left (ε_ X X) X
  rw [BraidedCategory.braiding_tensor_left_hom] at this
  rw [← cancel_epi (α_ X X X).hom]
  simpa using this.symm

theorem capCup_cross_cross {n : ℕ} {i j : Fin n} (h : (i : ℕ) + 1 = j) :
    strand (capCup X) n i ≫ strand (β_ X X).hom n j ≫ strand (β_ X X).hom n i =
        strand (capCup X) n i ≫ strand (capCup X) n j ∧
      strand (capCup X) n j ≫ strand (β_ X X).hom n i ≫ strand (β_ X X).hom n j =
        strand (capCup X) n j ≫ strand (capCup X) n i := by
  obtain ⟨m, k, rfl, rfl, rfl⟩ := exists_triple h
  have h1 := ExactPairing.evaluation_coevaluation X X
  have h2 := ExactPairing.coevaluation_evaluation X X
  constructor
  · change strand _ _ k.castSucc ≫ strand _ _ k.succ ≫ strand _ _ k.castSucc =
      strand _ _ k.castSucc ≫ strand _ _ k.succ
    simp only [← triple_head, ← triple_tail, triple_comp]
    congr 1
    simp only [head, capCup, comp_whiskerRight, MonoidalCategory.whiskerLeft_comp, Category.assoc]
    rw [reassoc_of% h1, cup_slide]
  · change strand _ _ k.succ ≫ strand _ _ k.castSucc ≫ strand _ _ k.succ =
      strand _ _ k.succ ≫ strand _ _ k.castSucc
    simp only [← triple_head, ← triple_tail, triple_comp]
    congr 1
    simp only [head, capCup, comp_whiskerRight, MonoidalCategory.whiskerLeft_comp, Category.assoc]
    rw [reassoc_of% h2, cup_slide']

theorem cross_cross_capCup {n : ℕ} {i j : Fin n} (h : (i : ℕ) + 1 = j) :
    strand (β_ X X).hom n i ≫ strand (β_ X X).hom n j ≫ strand (capCup X) n i =
        strand (capCup X) n j ≫ strand (capCup X) n i ∧
      strand (β_ X X).hom n j ≫ strand (β_ X X).hom n i ≫ strand (capCup X) n j =
        strand (capCup X) n i ≫ strand (capCup X) n j := by
  obtain ⟨m, k, rfl, rfl, rfl⟩ := exists_triple h
  have h1 := ExactPairing.evaluation_coevaluation X X
  have h2 := ExactPairing.coevaluation_evaluation X X
  constructor
  · change strand _ _ k.castSucc ≫ strand _ _ k.succ ≫ strand _ _ k.castSucc =
      strand _ _ k.succ ≫ strand _ _ k.castSucc
    simp only [← triple_head, ← triple_tail, triple_comp]
    congr 1
    simp only [head, capCup, comp_whiskerRight, MonoidalCategory.whiskerLeft_comp, Category.assoc]
    rw [reassoc_of% h2, reassoc_of% cap_slide X]
  · change strand _ _ k.succ ≫ strand _ _ k.castSucc ≫ strand _ _ k.succ =
      strand _ _ k.castSucc ≫ strand _ _ k.succ
    simp only [← triple_head, ← triple_tail, triple_comp]
    congr 1
    simp only [head, capCup, comp_whiskerRight, MonoidalCategory.whiskerLeft_comp, Category.assoc]
    rw [reassoc_of% h1, reassoc_of% cap_slide' X]

end Tangle

end QOU.HeckeTemperleyLieb.BraidedTensorPowerAction
