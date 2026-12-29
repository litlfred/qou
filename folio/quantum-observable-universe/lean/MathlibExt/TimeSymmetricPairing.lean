import MathlibExt.Ribbon
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Rigid.Braided

/-!
# Pairings that are symmetric up to one turn, and invariant integrals

Let `T` be the twist of a balanced braided category.

* `traces_eq`: if `k : A ⊗ A ⟶ 𝟙` has a coevaluation, `(T ⊗ 1) ≫ β ≫ k = k` and
  `(T ⊗ 1) ≫ k = (1 ⊗ T) ≫ k`, then the left and right traces of every endomorphism of `A` agree.
* `exchange_restrict`, `selfAdjoint_restrict`: both conditions pass to subobjects.
* `right_invariant`, `antipode_integral`, `integral_unique`: on a Hopf object, a left-invariant integral with
  invertible value on the unit is right-invariant, is preserved by the antipode, and is unique up to a scalar.
-/

set_option autoImplicit false

open CategoryTheory MonoidalCategory

namespace MathlibExt.TimeSymmetric

universe v u
variable {C : Type u} [Category.{v} C] [MonoidalCategory C] [BraidedCategory C]

section Pairing

variable [BalancedCategory C]

local notation "T" => BalancedCategory.twist

/-- Exchanging the two factors of the pairing costs one turn. -/
def Exchange {A : C} (k : A ⊗ A ⟶ 𝟙_ C) : Prop := T A ▷ A ≫ (β_ A A).hom ≫ k = k

/-- The twist is self-adjoint for the pairing. -/
def SelfAdjoint {A : C} (k : A ⊗ A ⟶ 𝟙_ C) : Prop := T A ▷ A ≫ k = A ◁ T A ≫ k

theorem exchange_restrict {A B : C} {k : A ⊗ A ⟶ 𝟙_ C} (h : Exchange k) (j : B ⟶ A) :
    Exchange ((j ⊗ₘ j) ≫ k) := by
  unfold Exchange at *
  rw [← BraidedCategory.braiding_naturality_assoc, ← tensorHom_id, tensorHom_comp_tensorHom_assoc,
    BalancedCategory.twist_naturality, Category.id_comp]
  conv_rhs => rw [← h, ← tensorHom_id, tensorHom_comp_tensorHom_assoc, Category.comp_id]

theorem selfAdjoint_restrict {A B : C} {k : A ⊗ A ⟶ 𝟙_ C} (h : SelfAdjoint k) (j : B ⟶ A) :
    SelfAdjoint ((j ⊗ₘ j) ≫ k) := by
  unfold SelfAdjoint at *
  have h1 : T B ▷ B ≫ (j ⊗ₘ j) = (j ⊗ₘ j) ≫ T A ▷ A := by
    rw [← tensorHom_id, ← tensorHom_id, tensorHom_comp_tensorHom, tensorHom_comp_tensorHom,
      BalancedCategory.twist_naturality, Category.id_comp, Category.comp_id]
  have h2 : B ◁ T B ≫ (j ⊗ₘ j) = (j ⊗ₘ j) ≫ A ◁ T A := by
    rw [← id_tensorHom, ← id_tensorHom, tensorHom_comp_tensorHom, tensorHom_comp_tensorHom,
      BalancedCategory.twist_naturality, Category.id_comp, Category.comp_id]
  rw [← Category.assoc, h1, ← Category.assoc, h2, Category.assoc, Category.assoc, h]

variable {A : C}

/-- The coevaluation of a pairing, moved through the inverse braiding, is the coevaluation after one turn. -/
theorem coev_braid {k : A ⊗ A ⟶ 𝟙_ C} {c : 𝟙_ C ⟶ A ⊗ A}
    (hl : A ◁ c ≫ (α_ A A A).inv ≫ k ▷ A = (ρ_ A).hom ≫ (λ_ A).inv)
    (hr : c ▷ A ≫ (α_ A A A).hom ≫ A ◁ k = (λ_ A).hom ≫ (ρ_ A).inv)
    (he : Exchange k) (hs : SelfAdjoint k) : c ≫ (β_ A A).inv = c ≫ T A ▷ A := by
  have : IsIso (T A) := BalancedCategory.twist_isIso A
  let P : ExactPairing A A := ⟨c, k, hl, hr⟩
  let P' : ExactPairing A A := BraidedCategory.exactPairing_swap A A
  have hk : (β_ A A).hom ≫ k = A ◁ inv (T A) ≫ k := by
    have h1 : inv (T A) ▷ A ≫ k = A ◁ inv (T A) ≫ k := by
      rw [← cancel_epi (T A ▷ A), ← cancel_epi (A ◁ T A)]
      rw [← comp_whiskerRight_assoc, IsIso.hom_inv_id, id_whiskerRight, Category.id_comp,
        whisker_exchange_assoc, ← MonoidalCategory.whiskerLeft_comp_assoc, IsIso.hom_inv_id, MonoidalCategory.whiskerLeft_id,
        Category.id_comp]
      exact hs.symm
    rw [← h1, ← cancel_epi (T A ▷ A), ← comp_whiskerRight_assoc, IsIso.hom_inv_id, id_whiskerRight, Category.id_comp]
    exact he
  have h1 : A ◁ (c ≫ (β_ A A).inv) ≫ (α_ A A A).inv ≫ ((β_ A A).hom ≫ k) ▷ A = (ρ_ A).hom ≫ (λ_ A).inv :=
    P'.coevaluation_evaluation'
  have h2 : A ◁ (c ≫ T A ▷ A) ≫ (α_ A A A).inv ≫ ((β_ A A).hom ≫ k) ▷ A = (ρ_ A).hom ≫ (λ_ A).inv := by
    rw [hk, ← hl]
    simp only [MonoidalCategory.whiskerLeft_comp, comp_whiskerRight, Category.assoc]
    rw [associator_inv_naturality_middle_assoc, ← comp_whiskerRight_assoc, ← MonoidalCategory.whiskerLeft_comp,
      IsIso.hom_inv_id, MonoidalCategory.whiskerLeft_id, id_whiskerRight, Category.id_comp]
  apply (tensorLeftHomEquiv (𝟙_ C) A A A).symm.injective
  have h3 : ∀ x : 𝟙_ C ⟶ A ⊗ A, (tensorLeftHomEquiv (𝟙_ C) A A A).symm x =
      A ◁ x ≫ (α_ A A A).inv ≫ ((β_ A A).hom ≫ k) ▷ A ≫ (λ_ A).hom := fun x => rfl
  rw [h3, h3]
  have h4 := congrArg (· ≫ (λ_ A).hom) (h1.trans h2.symm)
  simpa only [Category.assoc] using h4

/-- **The two closures of a loop agree.** If exchanging the factors of a perfect pairing costs one turn and
the twist is self-adjoint, then the left and right traces of every endomorphism agree. -/
theorem traces_eq {k : A ⊗ A ⟶ 𝟙_ C} {c : 𝟙_ C ⟶ A ⊗ A}
    (hl : A ◁ c ≫ (α_ A A A).inv ≫ k ▷ A = (ρ_ A).hom ≫ (λ_ A).inv)
    (hr : c ▷ A ≫ (α_ A A A).hom ≫ A ◁ k = (λ_ A).hom ≫ (ρ_ A).inv)
    (he : Exchange k) (hs : SelfAdjoint k) (f : A ⟶ A) : c ≫ f ▷ A ≫ k = c ≫ A ◁ f ≫ k := by
  have : IsIso (T A) := BalancedCategory.twist_isIso A
  have h1 := coev_braid hl hr he hs
  have h2 : c = (c ≫ (β_ A A).hom) ≫ A ◁ T A := by
    rw [Category.assoc, ← BraidedCategory.braiding_naturality_left, ← Category.assoc, ← h1, Category.assoc,
      Iso.inv_hom_id, Category.comp_id]
  have h3 : c ≫ (β_ A A).hom = c ≫ A ◁ inv (T A) := by
    conv_rhs => rw [h2, Category.assoc, ← MonoidalCategory.whiskerLeft_comp, IsIso.hom_inv_id,
      MonoidalCategory.whiskerLeft_id, Category.comp_id]
  calc c ≫ f ▷ A ≫ k = c ≫ (f ≫ T A) ▷ A ≫ (β_ A A).hom ≫ k := by
        rw [comp_whiskerRight, Category.assoc]
        exact congrArg (fun x => c ≫ f ▷ A ≫ x) he.symm
    _ = (c ≫ (β_ A A).hom) ≫ A ◁ (f ≫ T A) ≫ k := by
        rw [BraidedCategory.braiding_naturality_left_assoc, Category.assoc]
    _ = c ≫ A ◁ (inv (T A) ≫ f ≫ T A) ≫ k := by
        rw [h3, Category.assoc, MonoidalCategory.whiskerLeft_comp A (inv (T A)), Category.assoc]
    _ = _ := by rw [← BalancedCategory.twist_naturality, IsIso.inv_hom_id_assoc]

end Pairing

/-! ### Invariant integrals on a Hopf object -/

section Integral

open MonObj ComonObj HopfObj

variable {A : C} [HopfObj A] {I : A ⟶ 𝟙_ C}

/-- `a₁ ∫ a₂ = ∫ a`. -/
def LeftInvariant (I : A ⟶ 𝟙_ C) : Prop := Δ[A] ≫ A ◁ I ≫ (ρ_ A).hom = I ≫ η[A]
/-- `(∫ a₁) a₂ = ∫ a`. -/
def RightInvariant (I : A ⟶ 𝟙_ C) : Prop := Δ[A] ≫ I ▷ A ≫ (λ_ A).hom = I ≫ η[A]

theorem unit_antipode_integral : η[A] ≫ 𝒮[A] ≫ I = η[A] ≫ I := by
  rw [← Category.assoc, HopfObj.one_antipode]

/-- `∫ S(a₁) · S(a₂) = ∫ S(a)`. -/
theorem antipode_shift (h : LeftInvariant I) :
    Δ[A] ≫ (𝒮[A] ≫ I) ▷ A ≫ (λ_ A).hom ≫ 𝒮[A] = (𝒮[A] ≫ I) ≫ η[A] := by
  have h1 : (𝒮[A] ≫ Δ[A]) ≫ A ◁ I ≫ (ρ_ A).hom = 𝒮[A] ≫ I ≫ η[A] := by rw [Category.assoc, h]
  rw [HopfObj.antipode_comul] at h1
  have h2 : (β_ A A).hom ≫ (𝒮[A] ⊗ₘ 𝒮[A]) ≫ A ◁ I ≫ (ρ_ A).hom = (𝒮[A] ≫ I) ▷ A ≫ (λ_ A).hom ≫ 𝒮[A] := by
    rw [← BraidedCategory.braiding_naturality_assoc, ← BraidedCategory.braiding_naturality_left_assoc,
      braiding_rightUnitor, tensorHom_def, Category.assoc, whisker_exchange_assoc, comp_whiskerRight, Category.assoc,
      leftUnitor_naturality]
  rw [Category.assoc, ← h1, Category.assoc, Category.assoc, h2]

/-- The composite of a left-invariant integral with the antipode is right-invariant. -/
theorem antipode_right_invariant (h : LeftInvariant I) : RightInvariant (𝒮[A] ≫ I) := by
  have h1 := antipode_shift h
  unfold RightInvariant
  generalize 𝒮[A] ≫ I = g at h1 ⊢
  have h2 : ∀ u : A ⟶ 𝟙_ C, Δ[A] ≫ u ▷ A ≫ (λ_ A).hom = Δ[A] ≫ (u ≫ η[A]) ▷ A ≫ μ[A] := fun u => by
    rw [comp_whiskerRight, Category.assoc, MonObj.one_mul]
  calc Δ[A] ≫ g ▷ A ≫ (λ_ A).hom = Δ[A] ≫ (Δ[A] ≫ g ▷ A ≫ (λ_ A).hom ≫ 𝒮[A]) ▷ A ≫ μ[A] := by rw [h2, ← h1]
    _ = (Δ[A] ≫ Δ[A] ▷ A ≫ (α_ A A A).hom) ≫ g ▷ (A ⊗ A) ≫ (λ_ (A ⊗ A)).hom ≫ 𝒮[A] ▷ A ≫ μ[A] := by
        simp only [comp_whiskerRight, Category.assoc]
        congr 2
        monoidal
    _ = (Δ[A] ≫ g ▷ A ≫ (λ_ A).hom) ≫ Δ[A] ≫ 𝒮[A] ▷ A ≫ μ[A] := by
        rw [← ComonObj.comul_assoc]
        simp only [Category.assoc]
        rw [whisker_exchange_assoc, leftUnitor_naturality_assoc]
    _ = Δ[A] ≫ A ◁ ε[A] ≫ g ▷ 𝟙_ C ≫ (λ_ (𝟙_ C)).hom ≫ η[A] := by
        rw [HopfObj.antipode_left, Category.assoc, Category.assoc, ← leftUnitor_naturality_assoc,
          whisker_exchange_assoc]
    _ = g ≫ η[A] := by
        rw [ComonObj.comul_counit_assoc, unitors_equal, rightUnitor_naturality_assoc, Iso.inv_hom_id_assoc]

/-- Two integrals, one right-invariant and one left-invariant, are proportional. -/
theorem proportional {J : A ⟶ 𝟙_ C} (hJ : RightInvariant J) (h : LeftInvariant I) :
    J ≫ η[A] ≫ I = I ≫ η[A] ≫ J := by
  calc J ≫ η[A] ≫ I = (Δ[A] ≫ J ▷ A ≫ (λ_ A).hom) ≫ I := by rw [hJ, Category.assoc]
    _ = (Δ[A] ≫ A ◁ I ≫ (ρ_ A).hom) ≫ J := by
        simp only [Category.assoc]
        rw [← leftUnitor_naturality, ← rightUnitor_naturality, whisker_exchange_assoc, unitors_equal]
    _ = _ := by rw [h, Category.assoc]

/-- **The antipode preserves the integral.** -/
theorem antipode_integral (h : LeftInvariant I) [IsIso (η[A] ≫ I)] : 𝒮[A] ≫ I = I := by
  have h1 := proportional (antipode_right_invariant h) h
  rw [unit_antipode_integral] at h1
  exact (cancel_mono (η[A] ≫ I)).1 h1

/-- **A left-invariant integral is right-invariant.** -/
theorem right_invariant (h : LeftInvariant I) [IsIso (η[A] ≫ I)] : RightInvariant I := by
  have := antipode_right_invariant h
  rwa [antipode_integral h] at this

/-- **An invariant integral is unique** once its value on the unit is fixed. -/
theorem integral_unique {J : A ⟶ 𝟙_ C} (h : LeftInvariant I) (hJ : LeftInvariant J) [IsIso (η[A] ≫ I)]
    (hu : η[A] ≫ J = η[A] ≫ I) : J = I := by
  have : IsIso (η[A] ≫ J) := hu ▸ inferInstance
  have h1 := proportional (right_invariant hJ) h
  rw [hu] at h1
  exact (cancel_mono (η[A] ≫ I)).1 h1

/-- **Invariant integrals on a Hopf object.** A left-invariant integral with invertible value on the unit is
preserved by the antipode, is right-invariant, and is the only left-invariant integral with its value on the
unit. -/
theorem integral_facts (h : LeftInvariant I) [IsIso (η[A] ≫ I)] :
    𝒮[A] ≫ I = I ∧ RightInvariant I ∧ ∀ J : A ⟶ 𝟙_ C, LeftInvariant J → η[A] ≫ J = η[A] ≫ I → J = I :=
  ⟨antipode_integral h, right_invariant h, fun _ hJ hu => integral_unique h hJ hu⟩

end Integral

end MathlibExt.TimeSymmetric
