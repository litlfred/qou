import HeckeTemperleyLieb.BraidedStrandAction
import HeckeTemperleyLieb.PermLength
import Mathlib.Tactic.CategoryTheory.Monoidal.Basic

/-!
# The braid group on every tensor power of an object of a braided category

For an object `X` of a braided monoidal category write `X^{⊗n}` for the right-nested tensor power
(`strandPow`). This file proves, for every number of strands:

1. **The action** (`braidAut`). `σᵢ ↦ id ⊗ β_{X,X} ⊗ id`, with the braiding on the strands `i` and
   `i + 1`, extends to a homomorphism `BraidGroup n →* Aut (X^{⊗(n+1)})`. The braid relation is
   the Yang–Baxter equation, which follows from the hexagon axioms and the naturality of the
   braiding; far commutation is the interchange law.
2. **When it is an action of the symmetric group** (`braidAut_factors_iff`). Suppose the unit is a
   retract of `X ⊗ W` for some `W` (`UnitRetract`). Then, on at least two strands, the action
   factors through the permutation of the strands exactly when `β_{X,X} ≫ β_{X,X} = 𝟙`.

The retract hypothesis is what makes tensoring with `X` faithful. It holds for every object with a
dual whose loop value is invertible (`UnitRetract.of_isIso`), so for every simple object of a fusion
category. One direction does not use it: a symmetric braiding always gives an action of the
symmetric group (`braidAut_factors_of_symmetric`).

`BraidedStrandAction` treats three strands; this is the general case.

-- Ref: [kassel1995] Ch. XIII, §XIII.2 (the braid group action on the powers of an object)
-- Ref: [joyal1993] (the braid category as the free braided monoidal category on one object)
-/

set_option autoImplicit false

namespace QOU.HeckeTemperleyLieb.BraidedTensorPowerAction

open CategoryTheory MonoidalCategory QOU.MathlibExt.Braid
open QOU.HeckeTemperleyLieb.BraidedStrandAction
open QOU.Hecke.SymmetricCoxeter (permCoxeterSystem)

/-! ## 1. Factoring a braid group homomorphism through the permutations -/

section Group

variable {G : Type*} [Group G]

theorem σ_comm {n : ℕ} {i j : Fin n} (h : (i : ℕ) + 2 ≤ j) :
    (σ i : BraidGroup n) * σ j = σ j * σ i := by
  have hr := PresentedGroup.one_of_mem (rels := braidRelators n) (Or.inl ⟨i, j, h, rfl⟩)
  simp only [map_mul, map_inv] at hr
  rwa [mul_inv_eq_one, mul_inv_eq_iff_eq_mul] at hr

theorem σ_braid {n : ℕ} {i j : Fin n} (h : (i : ℕ) + 1 = j) :
    (σ i : BraidGroup n) * σ j * σ i = σ j * σ i * σ j := by
  obtain ⟨j, hj⟩ := j
  obtain rfl : (i : ℕ) + 1 = j := h
  have hr := PresentedGroup.one_of_mem (rels := braidRelators n) (Or.inr ⟨i, hj, rfl⟩)
  simp only [map_mul, map_inv] at hr
  rwa [mul_inv_eq_one] at hr

/-- A homomorphism out of the braid group factors through the permutation of the strands exactly
when it sends every generator to an element of square one. -/
theorem factors_iff_sq {n : ℕ} (ρ : BraidGroup n →* G) :
    (∃ φ : Equiv.Perm (Fin (n + 1)) →* G, ρ = φ.comp (braidPerm n)) ↔
      ∀ i : Fin n, ρ (σ i) * ρ (σ i) = 1 := by
  constructor
  · rintro ⟨φ, rfl⟩ i
    rw [← map_mul, MonoidHom.comp_apply, map_mul, braidPerm_σ, Equiv.swap_mul_self, map_one]
  · intro hsq
    have hlift : (CoxeterMatrix.A n).IsLiftable fun i => ρ (σ i) := by
      intro i j
      have hcomm : ∀ i j : Fin n, (i : ℕ) + 2 ≤ j → (ρ (σ i) * ρ (σ j)) ^ 2 = 1 := by
        intro i j hij
        have h : (σ i : BraidGroup n) * σ j = σ j * σ i := σ_comm hij
        have h' : ρ (σ i) * ρ (σ j) = ρ (σ j) * ρ (σ i) := by rw [← map_mul, h, map_mul]
        rw [pow_two]
        nth_rewrite 2 [h']
        rw [mul_assoc, ← mul_assoc (ρ (σ j)), hsq, one_mul, hsq]
      have hbraid : ∀ i j : Fin n, (i : ℕ) + 1 = j → (ρ (σ i) * ρ (σ j)) ^ 3 = 1 := by
        intro i j hij
        have h' : ρ (σ i) * ρ (σ j) * ρ (σ i) = ρ (σ j) * ρ (σ i) * ρ (σ j) := by
          simp only [← map_mul, σ_braid hij]
        calc (ρ (σ i) * ρ (σ j)) ^ 3
            = (ρ (σ i) * ρ (σ j) * ρ (σ i)) * (ρ (σ j) * ρ (σ i) * ρ (σ j)) := by
              simp only [pow_succ, pow_zero, one_mul, mul_assoc]
          _ = (ρ (σ j) * ρ (σ i) * ρ (σ j)) * (ρ (σ j) * ρ (σ i) * ρ (σ j)) := by rw [h']
          _ = ρ (σ j) * (ρ (σ i) * (ρ (σ j) * ρ (σ j)) * ρ (σ i)) * ρ (σ j) := by
              simp only [mul_assoc]
          _ = 1 := by rw [hsq, mul_one, hsq, mul_one, hsq]
      rw [QOU.Hecke.SymmetricCoxeter.An_val]
      split_ifs with h1 h2
      · rw [Fin.ext h1, pow_one, hsq]
      · rcases h2 with h2 | h2
        · exact QOU.Hecke.SymmetricCoxeter.pow_three_swap _ _ (hbraid j i h2)
        · exact hbraid i j h2
      · rcases Nat.lt_or_ge (i : ℕ) j with h | h
        · exact hcomm i j (by omega)
        · have := hcomm j i (by omega)
          rw [← inv_inj, inv_one, ← inv_pow, mul_inv_rev,
            inv_eq_of_mul_eq_one_left (hsq i), inv_eq_of_mul_eq_one_left (hsq j)]
          exact this
    refine ⟨(permCoxeterSystem n).lift ⟨_, hlift⟩, ?_⟩
    refine PresentedGroup.ext fun i => ?_
    have hs : braidPerm n (σ i) = (permCoxeterSystem n).simple i := by
      rw [braidPerm_σ, QOU.Hecke.Inversions.permCox_simple]
      rfl
    show ρ (σ i) = (permCoxeterSystem n).lift ⟨_, hlift⟩ (braidPerm n (σ i))
    rw [hs, CoxeterSystem.lift_apply_simple]

end Group

variable {C : Type*} [Category C] [MonoidalCategory C]

/-- The right-nested tensor power: `X^{⊗0} = 𝟙`, `X^{⊗(n+1)} = X ⊗ X^{⊗n}`. -/
def strandPow (X : C) : ℕ → C
  | 0 => 𝟙_ C
  | n + 1 => X ⊗ strandPow X n

/-! ## 2. Tensoring with an object that has the unit as a retract is faithful -/

/-- The unit object is a retract of `X ⊗ W` for some `W`. -/
def UnitRetract (X : C) : Prop :=
  ∃ (W : C) (s : 𝟙_ C ⟶ X ⊗ W) (r : X ⊗ W ⟶ 𝟙_ C), s ≫ r = 𝟙 _

/-- An invertible loop value is enough: if some `𝟙 ⟶ X ⊗ W ⟶ 𝟙` is an isomorphism, for instance
the quantum dimension of an object with a dual, then the unit is a retract of `X ⊗ W`. -/
theorem UnitRetract.of_isIso {X W : C} (s : 𝟙_ C ⟶ X ⊗ W) (r : X ⊗ W ⟶ 𝟙_ C) [IsIso (s ≫ r)] :
    UnitRetract X :=
  ⟨W, s, r ≫ inv (s ≫ r), by rw [← Category.assoc, IsIso.hom_inv_id]⟩

variable [BraidedCategory C]

theorem UnitRetract.whiskerLeft_injective {X : C} (hX : UnitRetract X) {A B : C} {f g : A ⟶ B}
    (h : X ◁ f = X ◁ g) : f = g := by
  obtain ⟨W, s, r, hsr⟩ := hX
  have key : ∀ k : A ⟶ B, k = (λ_ A).inv ≫ (s ≫ (β_ X W).hom) ▷ A ≫ (α_ W X A).hom ≫
      W ◁ (X ◁ k) ≫ (α_ W X B).inv ≫ ((β_ X W).inv ≫ r) ▷ B ≫ (λ_ B).hom := by
    intro k
    have e : (α_ W X A).hom ≫ W ◁ (X ◁ k) ≫ (α_ W X B).inv = (W ⊗ X) ◁ k := by monoidal
    rw [reassoc_of% e, whisker_exchange_assoc, ← comp_whiskerRight_assoc]
    simp [hsr]
  rw [key f, key g, h]

theorem UnitRetract.whiskerRight_injective {X : C} (hX : UnitRetract X) {A B : C} {f g : A ⟶ B}
    (h : f ▷ X = g ▷ X) : f = g := by
  refine hX.whiskerLeft_injective ?_
  have e : ∀ k : A ⟶ B, X ◁ k = (β_ X A).hom ≫ k ▷ X ≫ (β_ X B).inv := by
    intro k
    rw [← BraidedCategory.braiding_naturality_right_assoc, Iso.hom_inv_id, Category.comp_id]
  rw [e f, e g, h]

theorem UnitRetract.whiskerRight_strandPow_injective {X : C} (hX : UnitRetract X) :
    ∀ (n : ℕ) {A B : C} {f g : A ⟶ B}, f ▷ strandPow X n = g ▷ strandPow X n → f = g
  | 0, _, _, f, g, h => by
      have h' : f ▷ 𝟙_ C = g ▷ 𝟙_ C := h
      simpa using h'
  | n + 1, _, _, f, g, h => by
      have h' : f ▷ (X ⊗ strandPow X n) = g ▷ (X ⊗ strandPow X n) := h
      rw [whiskerRight_tensor, whiskerRight_tensor] at h'
      have h'' : (f ▷ X) ▷ strandPow X n = (g ▷ X) ▷ strandPow X n := by simpa using h'
      exact hX.whiskerRight_injective (whiskerRight_strandPow_injective hX n h'')

/-! ## 3. The crossings -/

/-- Crossing of the first two strands, with `Y` behind them. -/
def headCross (X Y : C) : X ⊗ (X ⊗ Y) ≅ X ⊗ (X ⊗ Y) :=
  (α_ X X Y).symm ≪≫ whiskerRightIso (β_ X X) Y ≪≫ α_ X X Y

theorem headCross_hom (X Y : C) :
    (headCross X Y).hom = (α_ X X Y).inv ≫ (β_ X X).hom ▷ Y ≫ (α_ X X Y).hom := rfl

/-- The braid relation for the first three strands: Yang–Baxter with `Y` behind. -/
theorem headCross_braid (X Y : C) :
    (headCross X (X ⊗ Y)).hom ≫ X ◁ (headCross X Y).hom ≫ (headCross X (X ⊗ Y)).hom =
      X ◁ (headCross X Y).hom ≫ (headCross X (X ⊗ Y)).hom ≫ X ◁ (headCross X Y).hom := by
  have yb := BraidedCategory.yang_baxter X X X
  calc _ = 𝟙 _ ⊗≫ ((α_ X X X).inv ≫ (β_ X X).hom ▷ X ≫ (α_ X X X).hom ≫ X ◁ (β_ X X).hom ≫
          (α_ X X X).inv ≫ (β_ X X).hom ▷ X ≫ (α_ X X X).hom) ▷ Y ⊗≫ 𝟙 _ := by
        simp only [headCross_hom]; monoidal
    _ = 𝟙 _ ⊗≫ (X ◁ (β_ X X).hom ≫ (α_ X X X).inv ≫ (β_ X X).hom ▷ X ≫ (α_ X X X).hom ≫
          X ◁ (β_ X X).hom) ▷ Y ⊗≫ 𝟙 _ := by rw [yb]
    _ = _ := by simp only [headCross_hom]; monoidal

/-- Naturality: the first crossing commutes with everything behind it. -/
theorem headCross_naturality (X : C) {Y Z : C} (f : Y ⟶ Z) :
    (headCross X Y).hom ≫ X ◁ X ◁ f = X ◁ X ◁ f ≫ (headCross X Z).hom := by
  have e : ∀ {Y Z : C} (f : Y ⟶ Z), X ◁ X ◁ f = (α_ X X Y).inv ≫ (X ⊗ X) ◁ f ≫ (α_ X X Z).hom := by
    intro Y Z f; monoidal
  simp only [headCross_hom, e, Category.assoc, Iso.hom_inv_id_assoc]
  rw [whisker_exchange_assoc]

/-- The crossing of the strands `i` and `i + 1` of `X^{⊗(n+1)}`: `id ⊗ β_{X,X} ⊗ id`. -/
def cross (X : C) : (n : ℕ) → Fin n → (strandPow X (n + 1) ≅ strandPow X (n + 1))
  | 0, i => i.elim0
  | n + 1, i => Fin.cases (headCross X (strandPow X n))
      (fun j => whiskerLeftIso X (cross X n j)) i

@[simp] theorem cross_zero (X : C) (n : ℕ) :
    cross X (n + 1) 0 = headCross X (strandPow X n) := rfl

@[simp] theorem cross_succ (X : C) (n : ℕ) (j : Fin n) :
    cross X (n + 1) j.succ = whiskerLeftIso X (cross X n j) := rfl

/-- Far commutation: crossings with no strand in common commute. -/
theorem cross_comm (X : C) : ∀ (n : ℕ) (i j : Fin n), (i : ℕ) + 2 ≤ j →
    (cross X n i).hom ≫ (cross X n j).hom = (cross X n j).hom ≫ (cross X n i).hom
  | 0, i, _, _ => i.elim0
  | 1, i, j, h => by omega
  | n + 2, i, j, h => by
      obtain ⟨j, rfl⟩ := Fin.exists_succ_eq_of_ne_zero (x := j) (by rintro rfl; simp at h)
      rcases Fin.eq_zero_or_eq_succ i with rfl | ⟨i, rfl⟩
      · obtain ⟨k, rfl⟩ := Fin.exists_succ_eq_of_ne_zero (x := j) (by rintro rfl; simp at h)
        exact headCross_naturality X (cross X n k).hom
      · have ih := cross_comm X (n + 1) i j (by simpa using h)
        show X ◁ _ ≫ X ◁ _ = X ◁ _ ≫ X ◁ _
        rw [← whiskerLeft_comp, ih, whiskerLeft_comp]

/-- The braid relation for neighbouring crossings. -/
theorem cross_braid (X : C) : ∀ (n : ℕ) (i j : Fin n), (i : ℕ) + 1 = j →
    (cross X n i).hom ≫ (cross X n j).hom ≫ (cross X n i).hom =
      (cross X n j).hom ≫ (cross X n i).hom ≫ (cross X n j).hom
  | 0, i, _, _ => i.elim0
  | 1, i, j, h => by omega
  | n + 2, i, j, h => by
      obtain ⟨j, rfl⟩ := Fin.exists_succ_eq_of_ne_zero (x := j) (by rintro rfl; simp at h)
      rcases Fin.eq_zero_or_eq_succ i with rfl | ⟨i, rfl⟩
      · obtain rfl : j = 0 := Fin.ext (by simpa using h.symm)
        exact headCross_braid X (strandPow X n)
      · have ih := cross_braid X (n + 1) i j (by simpa using h)
        show X ◁ _ ≫ X ◁ _ ≫ X ◁ _ = X ◁ _ ≫ X ◁ _ ≫ X ◁ _
        simp only [← whiskerLeft_comp, ih]

/-! ## 4. The action -/

theorem cross_relators (X : C) (n : ℕ) :
    ∀ r ∈ braidRelators n, FreeGroup.lift (fun i => Aut.of (cross X n i)) r = 1 := by
  rintro r (⟨i, j, hij, rfl⟩ | ⟨i, h, rfl⟩)
  · simp only [map_mul, map_inv, FreeGroup.lift_apply_of]
    rw [mul_inv_eq_one, mul_inv_eq_iff_eq_mul]
    exact Aut.ext (Iso.ext (cross_comm X n i j hij).symm)
  · simp only [map_mul, map_inv, FreeGroup.lift_apply_of]
    rw [mul_inv_eq_one]
    exact Aut.ext (Iso.ext (cross_braid X n i ⟨(i : ℕ) + 1, h⟩ rfl))

/-- **The braid group acts on every tensor power.** On `n + 1` strands, `σᵢ` acts as
`id ⊗ β_{X,X} ⊗ id`, with the braiding on the strands `i` and `i + 1`. -/
def braidAut (X : C) (n : ℕ) : BraidGroup n →* Aut (strandPow X (n + 1)) :=
  PresentedGroup.toGroup (cross_relators X n)

@[simp] theorem braidAut_σ (X : C) {n : ℕ} (i : Fin n) : braidAut X n (σ i) = Aut.of (cross X n i) :=
  PresentedGroup.toGroup.of _

/-! ## 5. When the action is one of the symmetric group -/

theorem headCross_sq (X Y : C) :
    (headCross X Y).hom ≫ (headCross X Y).hom =
      (α_ X X Y).inv ≫ ((β_ X X).hom ≫ (β_ X X).hom) ▷ Y ≫ (α_ X X Y).hom := by
  simp [headCross_hom]

/-- If the braiding on `X ⊗ X` squares to the identity, so does every crossing. -/
theorem cross_sq_of_symmetric {X : C} (h : (β_ X X).hom ≫ (β_ X X).hom = 𝟙 _) :
    ∀ (n : ℕ) (i : Fin n), (cross X n i).hom ≫ (cross X n i).hom = 𝟙 _
  | 0, i => i.elim0
  | n + 1, i => by
      rcases Fin.eq_zero_or_eq_succ i with rfl | ⟨i, rfl⟩
      · show (headCross X _).hom ≫ (headCross X _).hom = _
        rw [headCross_sq, h]
        simp
        rfl
      · show X ◁ _ ≫ X ◁ _ = _
        rw [← whiskerLeft_comp, cross_sq_of_symmetric h n i, whiskerLeft_id]
        rfl

/-- If one crossing squares to the identity, so does the braiding on `X ⊗ X`, provided tensoring
with `X` is faithful. -/
theorem symmetric_of_cross_sq {X : C} (hX : UnitRetract X) :
    ∀ (n : ℕ) (i : Fin n), (cross X n i).hom ≫ (cross X n i).hom = 𝟙 _ →
      (β_ X X).hom ≫ (β_ X X).hom = 𝟙 _
  | 0, i, _ => i.elim0
  | n + 1, i, h => by
      rcases Fin.eq_zero_or_eq_succ i with rfl | ⟨i, rfl⟩
      · have h' : (headCross X (strandPow X n)).hom ≫ (headCross X (strandPow X n)).hom = 𝟙 _ := h
        rw [headCross_sq] at h'
        refine hX.whiskerRight_strandPow_injective n ?_
        rw [← cancel_epi (α_ X X (strandPow X n)).inv, ← cancel_mono (α_ X X (strandPow X n)).hom]
        simpa using h'
      · refine symmetric_of_cross_sq hX n i (hX.whiskerLeft_injective ?_)
        rw [whiskerLeft_comp, whiskerLeft_id]
        exact h

/-- A symmetric braiding gives an action of the symmetric group, for any object. -/
theorem braidAut_factors_of_symmetric {X : C} (h : (β_ X X).hom ≫ (β_ X X).hom = 𝟙 _) (n : ℕ) :
    ∃ φ : Equiv.Perm (Fin (n + 1)) →* Aut (strandPow X (n + 1)),
      braidAut X n = φ.comp (braidPerm n) :=
  (factors_iff_sq _).2 fun i => by
    rw [braidAut_σ]
    exact Aut.ext (Iso.ext (cross_sq_of_symmetric h n i))

/-- **The action factors through the symmetric group exactly when the braiding is symmetric.**
Here `X` has the unit as a retract of some `X ⊗ W`, and there are at least two strands. -/
theorem braidAut_factors_iff {X : C} (hX : UnitRetract X) {n : ℕ} (hn : 0 < n) :
    (∃ φ : Equiv.Perm (Fin (n + 1)) →* Aut (strandPow X (n + 1)),
      braidAut X n = φ.comp (braidPerm n)) ↔ (β_ X X).hom ≫ (β_ X X).hom = 𝟙 _ := by
  refine ⟨fun h => ?_, fun h => braidAut_factors_of_symmetric h n⟩
  have hs := (factors_iff_sq _).1 h ⟨0, hn⟩
  rw [braidAut_σ] at hs
  exact symmetric_of_cross_sq hX n ⟨0, hn⟩ (congrArg (fun a : Aut _ => a.asIso.hom) hs)

end QOU.HeckeTemperleyLieb.BraidedTensorPowerAction
