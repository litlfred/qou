import MathlibExt.LieCohomology.UnitaryFormCount.HasCount

/-!
# The count of unitary invariant forms for a product of places

The overview is in `MathlibExt.LieCohomology.UnitaryFormCount`.

`LieCohomology.hasCount_places` counts the invariant forms for a product of places. The product is the
theorem `LieCohomology.HasCount.herm_pi`. `LieCohomology.counts_sum` counts the places of the two kinds in a
family given in two parts.
-/

set_option autoImplicit false

namespace LieCohomology

open Finset

universe u

section Counts

variable (R : Type*) [CommRing R] {ι : Type*} [Fintype ι] (S : ι → Type*) [∀ i, CommRing (S i)]
variable [∀ i, Algebra R (S i)]

/-- The number of the `S i` that have rank `1` over `R`. -/
noncomputable def realCount : ℕ := (univ.filter fun i => Module.finrank R (S i) = 1).card

/-- The number of the `S i` that do not have rank `1` over `R`. -/
noncomputable def complexCount : ℕ := (univ.filter fun i => ¬Module.finrank R (S i) = 1).card

theorem realCount_add_complexCount : realCount R S + complexCount R S = Fintype.card ι := by
  rw [realCount, complexCount, filter_card_add_filter_neg_card_eq_card, card_univ]

/-- In a family indexed by two sets, with places of rank `1` on the first and not on the second, the two
counts are the sizes of the two sets. -/
theorem counts_sum {α β : Type*} [Fintype α] [Fintype β] (S : α ⊕ β → Type*) [∀ i, CommRing (S i)]
    [∀ i, Algebra R (S i)] (h₁ : ∀ a, Module.finrank R (S (Sum.inl a)) = 1)
    (h₂ : ∀ b, Module.finrank R (S (Sum.inr b)) ≠ 1) :
    realCount R S = Fintype.card α ∧ complexCount R S = Fintype.card β := by
  constructor
  · rw [realCount, card_filter, Fintype.sum_sum_type]
    simp [h₁, h₂]
  · rw [complexCount, card_filter, Fintype.sum_sum_type]
    simp [h₁, h₂]

theorem prod_placeSeries (N : ℕ) :
    ∏ i, placeSeries R (S i) N = placesSeries (realCount R S) (complexCount R S) N := by
  simp only [placeSeries, prod_ite, prod_const]
  rfl

end Counts

variable {R : Type*} [CommRing R] [StarRing R] [TrivialStar R]
variable {ι : Type} [Fintype ι] {S : ι → Type*} [∀ i, CommRing (S i)] [∀ i, StarRing (S i)]
variable [∀ i, Algebra R (S i)] {V : ι → Type u} [∀ i, AddCommGroup (V i)] [∀ i, Module (S i) (V i)]
variable [∀ i, Module R (V i)] [∀ i, IsScalarTower R (S i) (V i)]
variable [∀ i, StarRing (Module.End (S i) (V i))] {κ : ι → Type*} [∀ i, Fintype (κ i)]
variable {b : ∀ i, Module.Basis (κ i) (S i) (V i)} (hb : ∀ i, IsStarBasis (b i))
variable {re : ∀ i, S i →ₗ[R] R} (hS : ∀ i, IsPlace (re i))
variable {A : Type u} [Ring A] [StarRing A] [Algebra R A] [StarModule R A]
variable (e : A ≃⋆ₐ[R] ∀ i, Module.End (S i) (V i))
include hb hS e

/-- **The count for a product of places.** -/
theorem hasCount_places [Nontrivial R] {T : Type*} [CommRing T] [Algebra R T] (f : ∀ i, S i →ₐ[R] T)
    {N : ℕ} (hN : ∀ i, N ≤ Fintype.card (κ i)) :
    HasCount T (commDer R A) (unitarySubst R A) N
      (placesSeries (realCount R S) (complexCount R S) N) := by
  have : DecidableEq ι := (Fintype.equivFin ι).decidableEq
  have : ∀ i, DecidableEq (κ i) := fun i => (Fintype.equivFin (κ i)).decidableEq
  have : ∀ i, StarModule R (Module.End (S i) (V i)) := fun i => (hb i).starModule_base (hS i)
  have : StarModule R (∀ i, Module.End (S i) (V i)) :=
    Pi.instStarModuleForall (f := fun i => Module.End (S i) (V i)) (R := R)
  exact prod_placeSeries R S N ▸
    (HasCount.herm_pi fun i => (hS i).hasCount (hb i) (f i) (hN i)).herm_congr e

end LieCohomology
