import Mathlib.CategoryTheory.Idempotents.Karoubi
import Mathlib.CategoryTheory.Monoidal.Category
import Mathlib.CategoryTheory.Preadditive.Basic

/-!
# Ω¹ = ker μ in the Karoubi envelope

For an algebra object `A` of a preadditive monoidal category, the unit law
`(η ▷ A) ≫ μ = λ_A` makes `σ := λ_A⁻¹ ≫ (η ▷ A)` a section of `μ`. Then
`p := 𝟙 − μ ≫ σ` is an idempotent on `A ⊗ A` with `p ≫ μ = 0`, and a morphism
`f : X ⟶ A ⊗ A` satisfies `f ≫ μ = 0` iff `f ≫ p = f`. So the object `(A ⊗ A, p)` of
the Karoubi envelope is the kernel of `μ`: its maps from `X` are exactly the maps
into `A ⊗ A` killed by `μ`. No fibre functor, field or abelian structure is used.
-/

namespace QOU.DynamicsOfTheVacuum.OmegaOne

open CategoryTheory MonoidalCategory Preadditive Idempotents Limits

variable {C : Type*} [Category C] [Preadditive C]

section SplitEpi

variable {Y Z : C} (m : Y ⟶ Z) (s : Z ⟶ Y) (hs : s ≫ m = 𝟙 Z)
include hs

/-- `𝟙 − m ≫ s` is idempotent when `s` is a section of `m`. -/
theorem kerIdem_idem : (𝟙 Y - m ≫ s) ≫ (𝟙 Y - m ≫ s) = 𝟙 Y - m ≫ s := by
  have : (m ≫ s) ≫ (m ≫ s) = m ≫ s := by
    rw [Category.assoc, ← Category.assoc s, hs, Category.id_comp]
  simp only [sub_comp, comp_sub, Category.id_comp, Category.comp_id, this]
  abel

/-- The idempotent kills `m`. -/
theorem kerIdem_comp : (𝟙 Y - m ≫ s) ≫ m = 0 := by
  rw [sub_comp, Category.id_comp, Category.assoc, hs, Category.comp_id, sub_self]

/-- A map into `Y` is killed by `m` iff it is fixed by the idempotent. -/
theorem comp_eq_zero_iff {X : C} (f : X ⟶ Y) :
    f ≫ m = 0 ↔ f ≫ (𝟙 Y - m ≫ s) = f := by
  constructor
  · intro h
    rw [comp_sub, Category.comp_id, ← Category.assoc, h, zero_comp, sub_zero]
  · intro h
    rw [← h, Category.assoc, kerIdem_comp m s hs, comp_zero]

/-- The kernel of `m` as an object of the Karoubi envelope. -/
def kerKaroubi : Karoubi C :=
  ⟨Y, 𝟙 Y - m ≫ s, kerIdem_idem m s hs⟩

end SplitEpi

variable [MonoidalCategory C]
  {A : C} (η : 𝟙_ C ⟶ A) (μ : A ⊗ A ⟶ A) (hunit : η ▷ A ≫ μ = (λ_ A).hom)

omit [Preadditive C] in
include hunit in
/-- The left unit law makes `λ⁻¹ ≫ (η ▷ A)` a section of `μ`. -/
theorem unit_section : ((λ_ A).inv ≫ η ▷ A) ≫ μ = 𝟙 A := by
  rw [Category.assoc, hunit, Iso.inv_hom_id]

include hunit in
/-- **Ω¹(A) in the Karoubi envelope**: the idempotent `p = 𝟙 − μ ≫ λ⁻¹ ≫ (η ▷ A)` on
`A ⊗ A` splits off `ker μ`; a map into `A ⊗ A` is killed by `μ` iff it is fixed by `p`. -/
theorem omega_one_karoubi {X : C} (f : X ⟶ A ⊗ A) :
    let p := 𝟙 (A ⊗ A) - μ ≫ (λ_ A).inv ≫ η ▷ A
    p ≫ p = p ∧ p ≫ μ = 0 ∧ (f ≫ μ = 0 ↔ f ≫ p = f) := by
  intro p
  have hs := unit_section η μ hunit
  refine ⟨?_, ?_, ?_⟩
  · simpa [p, Category.assoc] using kerIdem_idem μ _ hs
  · simpa [p, Category.assoc] using kerIdem_comp μ _ hs
  · simpa [p, Category.assoc] using comp_eq_zero_iff μ _ hs f

end QOU.DynamicsOfTheVacuum.OmegaOne
