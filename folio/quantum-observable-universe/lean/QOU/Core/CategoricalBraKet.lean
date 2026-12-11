/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.CategoryTheory.Endomorphism
import Mathlib.CategoryTheory.Monoidal.Braided.Basic
import Mathlib.Tactic.CategoryTheory.Coherence

/-!
# Categorical Dirac Bra–Ket Calculus, Curried Slot Operators, and Frobenius Pairing Equivalence

Formal Stage-`T0`/`T1` ring-free monoidal-category foundation for Dirac bra–ket notation
(`def:categorical-bra-ket`, `rem:categorical-bra-ket-complements`,
`prose:intro-physics-notation-translation`), carrying zero ground-ring, additive, module, matrix,
field, Hilbert-space, or classical-choice assumptions (`0 sorry`, `0` custom axioms, `0 [Field]`,
`0 field_simp`, `0 Matrix`, `0 ModuleCat`, `0 ℝ/ℂ`, `0 classical`).

## Mathematical Pedigree & Contents

1. **Generalized Points, Costates, Actions, Tensor States, Brackets & Outer Products:**
   In any monoidal category `(C, ⊗, 𝟙_ C)` (Lawvere 1964; Penrose 1971; Kelly–Laplaza 1980;
   Joyal–Street 1991; Abramsky–Coecke 2004; Selinger 2007; Coecke–Kissinger 2017):
   - `Ket C X := (𝟙_ C ⟶ X)` (`|ψ⟩ ∈ Hom_C(𝟏, X)`),
   - `Bra C X := (X ⟶ 𝟙_ C)` (`⟨φ| ∈ Hom_C(X, 𝟏)`),
   - `ketAct f ψ := ψ ≫ f` (`f |ψ⟩`), `braAct φ f := f ≫ φ` (`⟨φ| f`),
   - `ketTensor ψ χ := (λ_ (𝟙_ C)).inv ≫ (ψ ⊗ₘ χ)` (`|ψχ⟩ ∈ Hom_C(𝟏, X ⊗ Y)`),
   - `braTensor φ η := (φ ⊗ₘ η) ≫ (λ_ (𝟙_ C)).hom` (`⟨φη| ∈ Hom_C(X ⊗ Y, 𝟏)`),
   - `braKet φ ψ := ψ ≫ φ : End (𝟙_ C)` (`⟨φ | ψ⟩ ∈ End_C(𝟏)`),
   - `matrixElem φ f ψ := ψ ≫ f ≫ φ : End (𝟙_ C)` (`⟨φ | f | ψ⟩ ∈ End_C(𝟏)`),
   - `ketBra ψ φ := φ ≫ ψ : Y ⟶ X` (`|ψ⟩⟨φ| ∈ Hom_C(Y, X)`).

2. **Dagger Adjoint (`DaggerCategory`) & Contravariant Ket–Bra Bijection:**
   An identity-on-objects involutive contravariant functor `dag : (X ⟶ Y) → (Y ⟶ X)` induces
   `Ket.toBra` (`⟨ψ| := (|ψ⟩)†`) and `Bra.toKet`, satisfying `(f |ψ⟩)† = ⟨ψ| f†`,
   `⟨φ | ψ⟩† = ⟨ψ | φ⟩`, `⟨φ | f | ψ⟩† = ⟨ψ | f† | φ⟩`, and `(|ψ⟩⟨φ|)† = |φ⟩⟨ψ|`.

3. **Partially Applied / Curried Slot Operators (`⟨φ|-⟩`, `⟨-|ψ⟩`, `|χ⟩⟨φ|-⟩`, `⟨φ|-|ψ⟩`, `⟨φ|_X ⊗ id_Y`):**
   - `slotLeft φ : Ket C X → End (𝟙_ C)` (`⟨φ | -⟩`, covariant post-composition `Hom_C(𝟏, ⟨φ|)`),
   - `slotRightOnBras ψ : Bra C X → End (𝟙_ C)` (`⟨- | ψ⟩` typed on bras, contravariant Hom
     pre-composition `Hom_C(|ψ⟩, 𝟏)` / double-dual evaluation `ev_{|ψ⟩}`),
   - `slotRightViaDagger ψ : Ket C X → End (𝟙_ C)` (`⟨- | ψ⟩` typed on kets, factoring strictly as
     `slotRightOnBras ψ ∘ Ket.toBra`, isolating why physics inner products are dagger-semilinear
     in the left ket slot and covariant in the right ket slot),
   - `expectSlot φ ψ : (X ⟶ Y) → End (𝟙_ C)` (`⟨φ | - | ψ⟩`, operator expectation functional),
   - `partialBraLeft φ Y : X ⊗ Y ⟶ Y` (`⟨φ|_X ⊗ id_Y`, partial bra contraction satisfying
     `ketAct (partialBraLeft φ Y) (ketTensor ψ χ) = braKet φ ψ ≫ χ`).

4. **Dual-Notation Equivalence (`frobeniusPairing_eq_matrixElem`) & Turaev Braided Categorical Trace:**
   For any bilinear pairing morphism `p : X ⊗ Y ⟶ 𝟙_ C`, the comma-form pairing
   `commaPairing p x (ketAct f y)` (`⟨x, f y⟩_F`) and the three-slot matrix element
   `matrixElem (curriedBra p x) f y` (`⟨x | f | y⟩`) compute the identical scalar in `End (𝟙_ C)`;
   and for any braided exact dual pair `(Y, X)` (Turaev 1994),
   `braidedTrace (ketBra ψ φ) = braKet φ ψ` (`tr_C(|ψ⟩⟨φ|) = ⟨φ | ψ⟩`).

-- Ref: [abramsky-coecke2004]
-- Ref: [selinger2007]
-- Ref: [coecke2017]
-- Ref: [turaev1994]
-/

set_option autoImplicit false

namespace QOU.Core.CategoricalBraKet

open CategoryTheory MonoidalCategory

universe u v

/-! ## Section 1: Ring-Free Monoidal Kets, Bras, Brackets, Matrix Elements & Outer Products -/

section MonoidalBraKet

variable {C : Type u} [Category.{v} C] [MonoidalCategory C]

/-- A categorical **ket** (generalized point / state) `|ψ⟩ ∈ Hom_C(𝟏, X)` out of the monoidal unit. -/
abbrev Ket (C : Type u) [Category.{v} C] [MonoidalCategory C] (X : C) : Type v :=
  𝟙_ C ⟶ X

/-- A categorical **bra** (effect / costate) `⟨φ| ∈ Hom_C(X, 𝟏)` into the monoidal unit. -/
abbrev Bra (C : Type u) [Category.{v} C] [MonoidalCategory C] (X : C) : Type v :=
  X ⟶ 𝟙_ C

/-- Morphism / operator action on a ket: `f |ψ⟩ := f ∘ |ψ⟩` (`ψ ≫ f`). -/
def ketAct {X Y : C} (f : X ⟶ Y) (ψ : Ket C X) : Ket C Y :=
  ψ ≫ f

/-- Morphism / operator right-action on a bra: `⟨φ| f := ⟨φ| ∘ f` (`f ≫ φ`). -/
def braAct {X Y : C} (φ : Bra C Y) (f : X ⟶ Y) : Bra C X :=
  f ≫ φ

/-- Bipartite tensor product of two kets: `|ψχ⟩ := (|ψ⟩ ⊗ |χ⟩) ∘ λ_𝟏⁻¹ ∈ Hom_C(𝟏, X ⊗ Y)`. -/
def ketTensor {X Y : C} (ψ : Ket C X) (χ : Ket C Y) : Ket C (X ⊗ Y) :=
  (λ_ (𝟙_ C)).inv ≫ (ψ ⊗ₘ χ)

/-- Bipartite tensor product of two bras: `⟨φη| := λ_𝟏 ∘ (⟨φ| ⊗ ⟨η|) ∈ Hom_C(X ⊗ Y, 𝟏)`. -/
def braTensor {X Y : C} (φ : Bra C X) (η : Bra C Y) : Bra C (X ⊗ Y) :=
  (φ ⊗ₘ η) ≫ (λ_ (𝟙_ C)).hom

/-- Scalar inner bracket `⟨φ | ψ⟩ := ⟨φ| ∘ |ψ⟩ ∈ End_C(𝟏)`. -/
def braKet {X : C} (φ : Bra C X) (ψ : Ket C X) : (𝟙_ C ⟶ 𝟙_ C) :=
  ψ ≫ φ

/-- Three-slot matrix element `⟨φ | f | ψ⟩ := ⟨φ| ∘ f ∘ |ψ⟩ ∈ End_C(𝟏)`. -/
def matrixElem {X Y : C} (φ : Bra C Y) (f : X ⟶ Y) (ψ : Ket C X) : (𝟙_ C ⟶ 𝟙_ C) :=
  ψ ≫ f ≫ φ

/-- Outer product / rank-one morphism `|ψ⟩⟨φ| := |ψ⟩ ∘ ⟨φ| ∈ Hom_C(Y, X)`. -/
def ketBra {X Y : C} (ψ : Ket C X) (φ : Bra C Y) : Y ⟶ X :=
  φ ≫ ψ

@[simp]
theorem ketAct_id {X : C} (ψ : Ket C X) : ketAct (𝟙 X) ψ = ψ :=
  Category.comp_id ψ

@[simp]
theorem braAct_id {X : C} (φ : Bra C X) : braAct φ (𝟙 X) = φ :=
  Category.id_comp φ

/-- Functoriality of operator action on kets: `(g ∘ f) |ψ⟩ = g (f |ψ⟩)`. -/
theorem ketAct_comp {X Y Z : C} (f : X ⟶ Y) (g : Y ⟶ Z) (ψ : Ket C X) :
    ketAct (f ≫ g) ψ = ketAct g (ketAct f ψ) := by
  unfold ketAct
  exact (Category.assoc ψ f g).symm

/-- Contravariant functoriality of operator action on bras: `⟨φ| (g ∘ f) = (⟨φ| g) f`. -/
theorem braAct_comp {X Y Z : C} (φ : Bra C Z) (f : X ⟶ Y) (g : Y ⟶ Z) :
    braAct φ (f ≫ g) = braAct (braAct φ g) f := by
  unfold braAct
  exact Category.assoc f g φ

/-- Associativity of the three-slot bracket: `⟨φ | f | ψ⟩ = ⟨φ | (f |ψ⟩)⟩`. -/
theorem matrixElem_eq_braKet_ketAct {X Y : C} (φ : Bra C Y) (f : X ⟶ Y) (ψ : Ket C X) :
    matrixElem φ f ψ = braKet φ (ketAct f ψ) := by
  unfold matrixElem braKet ketAct
  exact (Category.assoc ψ f φ).symm

/-- Associativity of the three-slot bracket: `⟨φ | f | ψ⟩ = ⟨(⟨φ| f) | ψ⟩`. -/
theorem matrixElem_eq_braAct_braKet {X Y : C} (φ : Bra C Y) (f : X ⟶ Y) (ψ : Ket C X) :
    matrixElem φ f ψ = braKet (braAct φ f) ψ :=
  rfl

/-- Outer-product associative contraction on a ket: `(|ψ⟩⟨φ|) |χ⟩ = |ψ⟩ ⟨φ | χ⟩`. -/
theorem ketBra_comp_ket {X Y : C} (ψ : Ket C X) (φ : Bra C Y) (χ : Ket C Y) :
    ketAct (ketBra ψ φ) χ = braKet φ χ ≫ ψ := by
  unfold ketAct ketBra braKet
  exact (Category.assoc χ φ ψ).symm

/-- Outer-product associative contraction on a bra: `⟨η| (|ψ⟩⟨φ|) = ⟨η | ψ⟩ ⟨φ|`. -/
theorem bra_comp_ketBra {X Y : C} (η : Bra C X) (ψ : Ket C X) (φ : Bra C Y) :
    braAct η (ketBra ψ φ) = φ ≫ braKet η ψ := by
  unfold braAct ketBra braKet
  exact Category.assoc φ ψ η

/-- Composition of two rank-one outer products:
`(|ψ⟩⟨φ|) ∘ (|χ⟩⟨η|) = |ψ⟩ ⟨φ | χ⟩ ⟨η|` (in diagram order `ketBra χ η ≫ ketBra ψ φ`). -/
theorem ketBra_comp_ketBra {X Y Z : C}
    (ψ : Ket C X) (φ : Bra C Y) (χ : Ket C Y) (η : Bra C Z) :
    ketBra χ η ≫ ketBra ψ φ = η ≫ braKet φ χ ≫ ψ := by
  unfold ketBra braKet
  simp only [Category.assoc]

/-- Normalized bra–ket pair (`⟨φ | ψ⟩ = id_𝟏`) induces an idempotent projector `(|ψ⟩⟨φ|)² = |ψ⟩⟨φ|`. -/
theorem ketBra_idempotent_of_braKet_eq_id {X : C} (ψ : Ket C X) (φ : Bra C X)
    (hnorm : braKet φ ψ = 𝟙 (𝟙_ C)) :
    ketBra ψ φ ≫ ketBra ψ φ = ketBra ψ φ := by
  rw [ketBra_comp_ketBra, hnorm, Category.id_comp]
  rfl

/-- Tensor-product bracket factorization:
`⟨φη | ψχ⟩ = λ_𝟏⁻¹ ≫ (⟨φ | ψ⟩ ⊗ₘ ⟨η | χ⟩) ≫ λ_𝟏`. -/
theorem braKet_tensor_factorizes {X Y : C}
    (φ : Bra C X) (η : Bra C Y) (ψ : Ket C X) (χ : Ket C Y) :
    braKet (braTensor φ η) (ketTensor ψ χ) =
      (λ_ (𝟙_ C)).inv ≫ (braKet φ ψ ⊗ₘ braKet η χ) ≫ (λ_ (𝟙_ C)).hom := by
  unfold braKet braTensor ketTensor
  simp only [Category.assoc]
  rw [← Category.assoc (ψ ⊗ₘ χ), tensorHom_comp_tensorHom]

end MonoidalBraKet

/-! ## Section 2: Dagger Adjoint (`DaggerCategory`) & Contravariant Ket–Bra Duality -/

section DaggerStructure

/-- Identity-on-objects involutive contravariant dagger structure on a category `C`
(Abramsky–Coecke 2004; Selinger 2007). -/
class DaggerCategory (C : Type u) [Category.{v} C] where
  /-- Contravariant morphism adjoint `f† : Y ⟶ X`. -/
  dag : ∀ {X Y : C}, (X ⟶ Y) → (Y ⟶ X)
  /-- Identity morphisms are self-adjoint: `(𝟙 X)† = 𝟙 X`. -/
  dag_id : ∀ (X : C), dag (𝟙 X) = 𝟙 X
  /-- Contravariance on composition: `(f ≫ g)† = g† ≫ f†`. -/
  dag_comp : ∀ {X Y Z : C} (f : X ⟶ Y) (g : Y ⟶ Z), dag (f ≫ g) = dag g ≫ dag f
  /-- Involutivity: `(f†)† = f`. -/
  dag_dag : ∀ {X Y : C} (f : X ⟶ Y), dag (dag f) = f

variable {C : Type u} [Category.{v} C] [MonoidalCategory C] [DaggerCategory C]

/-- Dagger-induced bra associated to a ket: `⟨ψ| := (|ψ⟩)† ∈ Hom_C(X, 𝟏)`. -/
def Ket.toBra {X : C} (ψ : Ket C X) : Bra C X :=
  DaggerCategory.dag ψ

/-- Dagger-induced ket associated to a bra: `|φ⟩ := (⟨φ|)† ∈ Hom_C(𝟏, X)`. -/
def Bra.toKet {X : C} (φ : Bra C X) : Ket C X :=
  DaggerCategory.dag φ

@[simp]
theorem Ket.toKet_toBra {X : C} (ψ : Ket C X) : Bra.toKet (Ket.toBra ψ) = ψ :=
  DaggerCategory.dag_dag ψ

@[simp]
theorem Bra.toBra_toKet {X : C} (φ : Bra C X) : Ket.toBra (Bra.toKet φ) = φ :=
  DaggerCategory.dag_dag φ

/-- Adjoint of operator action: `(f |ψ⟩)† = ⟨ψ| f†`. -/
theorem toBra_ketAct {X Y : C} (f : X ⟶ Y) (ψ : Ket C X) :
    Ket.toBra (ketAct f ψ) = braAct (Ket.toBra ψ) (DaggerCategory.dag f) :=
  DaggerCategory.dag_comp ψ f

/-- Conjugate symmetry of the inner bracket in `End_C(𝟏)`: `⟨φ | ψ⟩† = ⟨ψ | φ⟩`. -/
theorem dag_braKet {X : C} (φ ψ : Ket C X) :
    DaggerCategory.dag (braKet (Ket.toBra φ) ψ) = braKet (Ket.toBra ψ) φ := by
  unfold braKet Ket.toBra
  rw [DaggerCategory.dag_comp, DaggerCategory.dag_dag]

/-- Adjoint symmetry of three-slot matrix elements: `⟨φ | f | ψ⟩† = ⟨ψ | f† | φ⟩`. -/
theorem dag_matrixElem {X Y : C} (φ : Ket C Y) (f : X ⟶ Y) (ψ : Ket C X) :
    DaggerCategory.dag (matrixElem (Ket.toBra φ) f ψ) =
      matrixElem (Ket.toBra ψ) (DaggerCategory.dag f) φ := by
  unfold matrixElem Ket.toBra
  rw [DaggerCategory.dag_comp, DaggerCategory.dag_comp, DaggerCategory.dag_dag, Category.assoc]

/-- Adjoint of a rank-one outer product: `(|ψ⟩⟨φ|)† = |φ⟩⟨ψ|`. -/
theorem dag_ketBra {X Y : C} (ψ : Ket C X) (φ : Ket C Y) :
    DaggerCategory.dag (ketBra ψ (Ket.toBra φ)) = ketBra φ (Ket.toBra ψ) := by
  unfold ketBra Ket.toBra
  rw [DaggerCategory.dag_comp, DaggerCategory.dag_dag]

end DaggerStructure

/-! ## Section 3: Partially Applied / Curried Slot Operators (`⟨φ|-⟩`, `⟨-|ψ⟩`, `⟨φ|-|ψ⟩`, `⟨φ|_X ⊗ id_Y`) -/

section CurriedSlotOperators

variable {C : Type u} [Category.{v} C] [MonoidalCategory C]

/-- Left-fixed slot operator `⟨φ | -⟩ : Ket C X → End (𝟙_ C)` (covariant Hom post-composition
`Hom_C(𝟏, ⟨φ|)`). -/
def slotLeft {X : C} (φ : Bra C X) : Ket C X → (𝟙_ C ⟶ 𝟙_ C) :=
  fun ψ => braKet φ ψ

/-- Right-fixed slot operator `⟨- | ψ⟩ : Bra C X → End (𝟙_ C)` typed on **bras** (contravariant Hom
pre-composition `Hom_C(|ψ⟩, 𝟏)`, i.e., canonical double-dual evaluation `ev_{|ψ⟩}`). -/
def slotRightOnBras {X : C} (ψ : Ket C X) : Bra C X → (𝟙_ C ⟶ 𝟙_ C) :=
  fun φ => braKet φ ψ

/-- Right-fixed slot operator `⟨- | ψ⟩ : Ket C X → End (𝟙_ C)` typed on **kets** via `(-)†`:
factors through `Ket.toBra`, isolating why physics inner products are dagger-semilinear
(`q̄ = q⁻¹`) in the left ket argument and covariant in the right ket argument. -/
def slotRightViaDagger [DaggerCategory C] {X : C} (ψ : Ket C X) : Ket C X → (𝟙_ C ⟶ 𝟙_ C) :=
  fun φ => braKet (Ket.toBra φ) ψ

/-- Rank-one ket-valued slot operator `|χ⟩⟨φ | -⟩ : Ket C X → Ket C Y`. -/
def rankOneSlot {X Y : C} (χ : Ket C Y) (φ : Bra C X) : Ket C X → Ket C Y :=
  ketAct (ketBra χ φ)

/-- Operator expectation / matrix-element slot functional `⟨φ | - | ψ⟩ : (X ⟶ Y) → (𝟙_ C ⟶ 𝟙_ C)`. -/
def expectSlot {X Y : C} (φ : Bra C Y) (ψ : Ket C X) : (X ⟶ Y) → (𝟙_ C ⟶ 𝟙_ C) :=
  fun f => matrixElem φ f ψ

/-- Left partial bra contraction `⟨φ|_X ⊗ id_Y : X ⊗ Y ⟶ Y`. -/
def partialBraLeft {X : C} (φ : Bra C X) (Y : C) : (X ⊗ Y) ⟶ Y :=
  (φ ▷ Y) ≫ (λ_ Y).hom

/-- Right partial bra contraction `id_X ⊗ ⟨η|_Y : X ⊗ Y ⟶ X`. -/
def partialBraRight (X : C) {Y : C} (η : Bra C Y) : (X ⊗ Y) ⟶ X :=
  (X ◁ η) ≫ (ρ_ X).hom

/-- Exact factorization `⟨- | ψ⟩_ket = ⟨- | ψ⟩_bra ∘ (-)†`. -/
theorem slotRightViaDagger_eq_comp [DaggerCategory C] {X : C} (ψ : Ket C X) :
    slotRightViaDagger ψ = slotRightOnBras ψ ∘ Ket.toBra :=
  rfl

/-- Naturality of the slot operators under `ketAct` and `braAct`:
`⟨φ | -⟩ (f |ψ⟩) = ⟨- | ψ⟩ (⟨φ| f) = ⟨φ | - | ψ⟩ f`. -/
theorem slotLeft_ketAct_eq_slotRight_braAct {X Y : C}
    (φ : Bra C Y) (f : X ⟶ Y) (ψ : Ket C X) :
    slotLeft φ (ketAct f ψ) = expectSlot φ ψ f ∧
    slotRightOnBras ψ (braAct φ f) = expectSlot φ ψ f :=
  ⟨(matrixElem_eq_braKet_ketAct φ f ψ).symm, rfl⟩

/-- Partial bra contraction on a product ket contracts the first factor to a scalar endomorphism:
`(⟨φ|_X ⊗ id_Y) |ψχ⟩ = ⟨φ | ψ⟩ ≫ |χ⟩`. -/
theorem ketAct_partialBraLeft_ketTensor {X Y : C}
    (φ : Bra C X) (ψ : Ket C X) (χ : Ket C Y) :
    ketAct (partialBraLeft φ Y) (ketTensor ψ χ) = braKet φ ψ ≫ χ := by
  unfold ketAct partialBraLeft ketTensor braKet
  have hu_eq : (λ_ (𝟙_ C)).hom = (ρ_ (𝟙_ C)).hom := by monoidal
  have hfact : (ψ ⊗ₘ χ) ≫ (φ ▷ Y) = ((ψ ≫ φ) ▷ (𝟙_ C)) ≫ ((𝟙_ C) ◁ χ) := by
    rw [← tensorHom_id, tensorHom_comp_tensorHom, Category.comp_id, tensorHom_def]
  have hunit : ((ψ ≫ φ) ▷ (𝟙_ C)) ≫ (λ_ (𝟙_ C)).hom = (λ_ (𝟙_ C)).hom ≫ (ψ ≫ φ) := by
    rw [hu_eq]
    exact rightUnitor_naturality (ψ ≫ φ)
  calc
    ((λ_ (𝟙_ C)).inv ≫ (ψ ⊗ₘ χ)) ≫ (φ ▷ Y) ≫ (λ_ Y).hom
      = (λ_ (𝟙_ C)).inv ≫ ((ψ ⊗ₘ χ) ≫ (φ ▷ Y)) ≫ (λ_ Y).hom := by
          simp only [Category.assoc]
    _ = (λ_ (𝟙_ C)).inv ≫ ((ψ ≫ φ) ▷ (𝟙_ C)) ≫ (((𝟙_ C) ◁ χ) ≫ (λ_ Y).hom) := by
          rw [hfact]; simp only [Category.assoc]
    _ = (λ_ (𝟙_ C)).inv ≫ (((ψ ≫ φ) ▷ (𝟙_ C)) ≫ (λ_ (𝟙_ C)).hom) ≫ χ := by
          rw [leftUnitor_naturality χ]; simp only [Category.assoc]
    _ = (λ_ (𝟙_ C)).inv ≫ ((λ_ (𝟙_ C)).hom ≫ (ψ ≫ φ)) ≫ χ := by
          rw [hunit]
    _ = (ψ ≫ φ) ≫ χ := by
          simp only [← Category.assoc, Iso.inv_hom_id, Category.id_comp]

end CurriedSlotOperators

/-! ## Section 4: Frobenius Comma-Pairing Equivalence & Turaev Braided Categorical Trace -/

section FrobeniusAndTraceEquivalence

variable {C : Type u} [Category.{v} C] [MonoidalCategory C]

/-- Comma-form bilinear pairing `⟨x, y⟩_p ∈ End_C(𝟏)` induced by `p : X ⊗ Y ⟶ 𝟙_ C`. -/
def commaPairing {X Y : C} (p : X ⊗ Y ⟶ 𝟙_ C) (x : Ket C X) (y : Ket C Y) : (𝟙_ C ⟶ 𝟙_ C) :=
  ketTensor x y ≫ p

/-- Curried Frobenius costate (bra) `⟨x|_p := p ∘ (|x⟩ ⊗ id_Y) ∘ λ_Y⁻¹ ∈ Hom_C(Y, 𝟏)`. -/
def curriedBra {X Y : C} (p : X ⊗ Y ⟶ 𝟙_ C) (x : Ket C X) : Bra C Y :=
  (λ_ Y).inv ≫ (x ▷ Y) ≫ p

/-- **Dual-Notation Scalar Equivalence (`⟨x, y⟩_F = ⟨x | y⟩`):**
Evaluating the comma-form pairing `p` on `(x, y)` yields the identical scalar in `End (𝟙_ C)` as
the categorical bra–ket bracket `braKet (curriedBra p x) y`. -/
theorem frobeniusPairing_eq_braKet {X Y : C}
    (p : X ⊗ Y ⟶ 𝟙_ C) (x : Ket C X) (y : Ket C Y) :
    commaPairing p x y = braKet (curriedBra p x) y := by
  unfold commaPairing curriedBra braKet ketTensor
  have hnat : y ≫ (λ_ Y).inv = (λ_ (𝟙_ C)).inv ≫ ((𝟙_ C) ◁ y) := by
    rw [Iso.comp_inv_eq, Category.assoc, leftUnitor_naturality y, ← Category.assoc,
      Iso.inv_hom_id, Category.id_comp]
  have hwhisk : ((𝟙_ C) ◁ y) ≫ (x ▷ Y) = x ⊗ₘ y :=
    (tensorHom_def' x y).symm
  calc
    ((λ_ (𝟙_ C)).inv ≫ (x ⊗ₘ y)) ≫ p
      = (λ_ (𝟙_ C)).inv ≫ (((𝟙_ C) ◁ y) ≫ (x ▷ Y)) ≫ p := by
          rw [hwhisk, Category.assoc]
    _ = ((λ_ (𝟙_ C)).inv ≫ ((𝟙_ C) ◁ y)) ≫ (x ▷ Y) ≫ p := by
          simp only [Category.assoc]
    _ = y ≫ (λ_ Y).inv ≫ (x ▷ Y) ≫ p := by
          rw [← hnat]; simp only [Category.assoc]

/-- **Dual-Notation Operator Matrix-Element Equivalence (`⟨x, f y⟩_F = ⟨x | f | y⟩`):**
Comma-form pairing `⟨x, f y⟩_p` and three-slot categorical matrix element `⟨x|_p f |y⟩`
compute the exact same scalar in `End (𝟙_ C)`. -/
theorem frobeniusPairing_eq_matrixElem {X Y Y' : C}
    (p : X ⊗ Y ⟶ 𝟙_ C) (x : Ket C X) (f : Y' ⟶ Y) (y : Ket C Y') :
    commaPairing p x (ketAct f y) = matrixElem (curriedBra p x) f y := by
  rw [frobeniusPairing_eq_braKet, matrixElem_eq_braKet_ketAct]

/-- Adjointness identity for comma-form pairings: whenever `(X ◁ f) ≫ p = (fStar ▷ Y') ≫ p'`,
`⟨x, f y⟩_p = ⟨f* x, y⟩_{p'}`. -/
theorem commaPairing_adjoint {X X' Y Y' : C}
    (p : X ⊗ Y ⟶ 𝟙_ C) (p' : X' ⊗ Y' ⟶ 𝟙_ C)
    (f : Y' ⟶ Y) (fStar : X ⟶ X')
    (hadj : (X ◁ f) ≫ p = (fStar ▷ Y') ≫ p')
    (x : Ket C X) (y : Ket C Y') :
    commaPairing p x (ketAct f y) = commaPairing p' (ketAct fStar x) y := by
  unfold commaPairing ketTensor ketAct
  have h1 : x ⊗ₘ (y ≫ f) = (x ⊗ₘ y) ≫ (X ◁ f) := by
    rw [← id_tensorHom, tensorHom_comp_tensorHom, Category.comp_id]
  have h2 : (x ≫ fStar) ⊗ₘ y = (x ⊗ₘ y) ≫ (fStar ▷ Y') := by
    rw [← tensorHom_id, tensorHom_comp_tensorHom, Category.comp_id]
  rw [h1, h2]
  simp only [Category.assoc, hadj]

/-- Stage-`T0` exact dual pair `(Y, X)` (`coev : 𝟙_ C ⟶ Y ⊗ X`, `ev : X ⊗ Y ⟶ 𝟙_ C`)
satisfying the planar snake identity `(X ◁ coev) ≫ α⁻¹ ≫ (ev ▷ X) ≫ λ_X = ρ_X`. -/
structure BraidedDualPair {C : Type u} [Category.{v} C] [MonoidalCategory C] (Y X : C) where
  /-- Coevaluation `η : 𝟙_ C ⟶ Y ⊗ X`. -/
  coev : 𝟙_ C ⟶ Y ⊗ X
  /-- Evaluation `ε : X ⊗ Y ⟶ 𝟙_ C`. -/
  ev : X ⊗ Y ⟶ 𝟙_ C
  /-- Planar snake identity `(X ◁ η) ≫ α_{X,Y,X}⁻¹ ≫ (ε ▷ X) ≫ λ_X = ρ_X`. -/
  snake : (X ◁ coev) ≫ (α_ X Y X).inv ≫ (ev ▷ X) ≫ (λ_ X).hom = (ρ_ X).hom

/-- Braided categorical trace `tr_C(g) := η ≫ (Y ◁ g) ≫ β_{Y,X} ≫ ε ∈ End_C(𝟏)` (Turaev 1994). -/
def BraidedDualPair.braidedTrace [BraidedCategory C] {Y X : C}
    (P : BraidedDualPair Y X) (g : X ⟶ X) : (𝟙_ C ⟶ 𝟙_ C) :=
  P.coev ≫ (Y ◁ g) ≫ (β_ Y X).hom ≫ P.ev

/-- **Turaev Rank-One Categorical Trace Identity (`tr_C(|ψ⟩⟨φ|) = ⟨φ | ψ⟩`):**
In any braided monoidal category `C`, the braided categorical trace of the outer product `|ψ⟩⟨φ|`
along an exact dual pair `(Y, X)` equals the inner bracket `⟨φ | ψ⟩ ∈ End (𝟙_ C)`. -/
theorem BraidedDualPair.braidedTrace_ketBra_eq_braKet [BraidedCategory C] {Y X : C}
    (P : BraidedDualPair Y X) (ψ : Ket C X) (φ : Bra C X) :
    P.braidedTrace (ketBra ψ φ) = braKet φ ψ := by
  unfold BraidedDualPair.braidedTrace ketBra braKet
  have hu_eq : (λ_ (𝟙_ C)).hom = (ρ_ (𝟙_ C)).hom := by monoidal
  let u : 𝟙_ C ⟶ Y := P.coev ≫ (Y ◁ φ) ≫ (ρ_ Y).hom
  have hbr : (Y ◁ ψ) ≫ (β_ Y X).hom = (ρ_ Y).hom ≫ (λ_ Y).inv ≫ (ψ ▷ Y) := by
    rw [BraidedCategory.braiding_naturality_right Y ψ]
    have hbu : (β_ Y (𝟙_ C)).hom = (ρ_ Y).hom ≫ (λ_ Y).inv := by
      rw [Iso.eq_comp_inv]
      exact braiding_leftUnitor Y
    rw [hbu, Category.assoc]
  have hstep1 : P.coev ≫ (Y ◁ (φ ≫ ψ)) ≫ (β_ Y X).hom ≫ P.ev =
      u ≫ (λ_ Y).inv ≫ (ψ ▷ Y) ≫ P.ev := by
    dsimp [u]
    rw [whiskerLeft_comp]
    simp only [Category.assoc]
    rw [← Category.assoc (Y ◁ ψ), hbr]
    simp only [Category.assoc]
  have hnat_u : u ≫ (λ_ Y).inv = (λ_ (𝟙_ C)).inv ≫ ((𝟙_ C) ◁ u) := by
    rw [Iso.comp_inv_eq, Category.assoc, leftUnitor_naturality u, ← Category.assoc,
      Iso.inv_hom_id, Category.id_comp]
  have hwhisk_u : ((𝟙_ C) ◁ u) ≫ (ψ ▷ Y) = (ψ ▷ (𝟙_ C)) ≫ (X ◁ u) :=
    (tensorHom_def' ψ u).symm.trans (tensorHom_def ψ u)
  have hXu : (X ◁ u) ≫ P.ev =
      (X ◁ P.coev) ≫ (α_ X Y X).inv ≫ (P.ev ▷ X) ≫ (λ_ X).hom ≫ φ := by
    dsimp [u]
    rw [whiskerLeft_comp, whiskerLeft_comp]
    simp only [Category.assoc]
    have hcomm : (X ◁ (Y ◁ φ)) ≫ (X ◁ (ρ_ Y).hom) ≫ P.ev =
        (α_ X Y X).inv ≫ (P.ev ▷ X) ≫ (λ_ X).hom ≫ φ := by
      have ha : (X ◁ (Y ◁ φ)) ≫ (α_ X Y (𝟙_ C)).inv = (α_ X Y X).inv ≫ ((X ⊗ Y) ◁ φ) :=
        MonoidalCategory.associator_inv_naturality_right X Y φ
      have hr : (X ◁ (ρ_ Y).hom) = (α_ X Y (𝟙_ C)).inv ≫ (ρ_ (X ⊗ Y)).hom := by
        monoidal
      have hev : ((X ⊗ Y) ◁ φ) ≫ (ρ_ (X ⊗ Y)).hom ≫ P.ev =
          (P.ev ▷ X) ≫ (λ_ X).hom ≫ φ := by
        have h1 : (ρ_ (X ⊗ Y)).hom ≫ P.ev = (P.ev ▷ (𝟙_ C)) ≫ (ρ_ (𝟙_ C)).hom :=
          (rightUnitor_naturality P.ev).symm
        have h2 : ((X ⊗ Y) ◁ φ) ≫ (P.ev ▷ (𝟙_ C)) = (P.ev ▷ X) ≫ ((𝟙_ C) ◁ φ) :=
          (tensorHom_def' P.ev φ).symm.trans (tensorHom_def P.ev φ)
        rw [h1, ← Category.assoc, h2, Category.assoc, ← hu_eq, leftUnitor_naturality φ]
      calc
        (X ◁ (Y ◁ φ)) ≫ (X ◁ (ρ_ Y).hom) ≫ P.ev
          = ((X ◁ (Y ◁ φ)) ≫ (α_ X Y (𝟙_ C)).inv) ≫ (ρ_ (X ⊗ Y)).hom ≫ P.ev := by
              rw [hr]; simp only [Category.assoc]
        _ = (α_ X Y X).inv ≫ ((X ⊗ Y) ◁ φ) ≫ (ρ_ (X ⊗ Y)).hom ≫ P.ev := by
              rw [ha]; simp only [Category.assoc]
        _ = (α_ X Y X).inv ≫ (P.ev ▷ X) ≫ (λ_ X).hom ≫ φ := by
              rw [hev]
    rw [hcomm]
  have hunit_psi : (λ_ (𝟙_ C)).inv ≫ (ψ ▷ (𝟙_ C)) ≫ (ρ_ X).hom = ψ := by
    rw [rightUnitor_naturality ψ, ← hu_eq, ← Category.assoc, Iso.inv_hom_id,
      Category.id_comp]
  calc
    P.coev ≫ (Y ◁ (φ ≫ ψ)) ≫ (β_ Y X).hom ≫ P.ev
      = (u ≫ (λ_ Y).inv) ≫ (ψ ▷ Y) ≫ P.ev := by
          rw [hstep1]; simp only [Category.assoc]
    _ = (λ_ (𝟙_ C)).inv ≫ (((𝟙_ C) ◁ u) ≫ (ψ ▷ Y)) ≫ P.ev := by
          rw [hnat_u]; simp only [Category.assoc]
    _ = (λ_ (𝟙_ C)).inv ≫ (ψ ▷ (𝟙_ C)) ≫ ((X ◁ u) ≫ P.ev) := by
          rw [hwhisk_u]; simp only [Category.assoc]
    _ = (λ_ (𝟙_ C)).inv ≫ (ψ ▷ (𝟙_ C)) ≫
          ((X ◁ P.coev) ≫ (α_ X Y X).inv ≫ (P.ev ▷ X) ≫ (λ_ X).hom) ≫ φ := by
          rw [hXu]; simp only [Category.assoc]
    _ = ((λ_ (𝟙_ C)).inv ≫ (ψ ▷ (𝟙_ C)) ≫ (ρ_ X).hom) ≫ φ := by
          rw [P.snake]; simp only [Category.assoc]
    _ = ψ ≫ φ := by
          rw [hunit_psi]

/-- Constructive unit dual pair on `𝟙_ C` witnessing non-vacuity of `BraidedDualPair` in every
monoidal category `C`. -/
def unitBraidedDualPair (C : Type u) [Category.{v} C] [MonoidalCategory C] :
    BraidedDualPair (𝟙_ C) (𝟙_ C) where
  coev := (λ_ (𝟙_ C)).inv
  ev := (λ_ (𝟙_ C)).hom
  snake := by monoidal

/-- **Master Stage-`T0`/`T1` Categorical Bra–Ket Package (`categorical_bra_ket_master`):**
Bundles three-slot associativity, rank-one outer-product contraction, partial bra contraction on
bipartite tensor kets, and exact comma-form Frobenius pairing equivalence over any monoidal
category `C`. -/
theorem categorical_bra_ket_master
    {C : Type u} [Category.{v} C] [MonoidalCategory C]
    {X Y Z : C} (φ : Bra C Y) (f : X ⟶ Y) (ψ : Ket C X) (χ : Ket C Z)
    (p : X ⊗ Y ⟶ 𝟙_ C) :
    matrixElem φ f ψ = braKet φ (ketAct f ψ) ∧
    matrixElem φ f ψ = braKet (braAct φ f) ψ ∧
    ketAct (ketBra χ φ) (ketAct f ψ) = matrixElem φ f ψ ≫ χ ∧
    ketAct (partialBraLeft φ Z) (ketTensor (ketAct f ψ) χ) = matrixElem φ f ψ ≫ χ ∧
    commaPairing p ψ (ketAct f ψ) = matrixElem (curriedBra p ψ) f ψ := by
  refine ⟨matrixElem_eq_braKet_ketAct φ f ψ, rfl, ?_, ?_,
    frobeniusPairing_eq_matrixElem p ψ f ψ⟩
  · rw [ketBra_comp_ket, ← matrixElem_eq_braKet_ketAct]
  · rw [ketAct_partialBraLeft_ketTensor, ← matrixElem_eq_braKet_ketAct]

end FrobeniusAndTraceEquivalence

end QOU.Core.CategoricalBraKet
