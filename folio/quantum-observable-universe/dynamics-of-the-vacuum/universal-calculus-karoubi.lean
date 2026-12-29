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

include hunit in
/-- **Every item of `prop:universal-calculus-karoubi`.** Let `σ = λ⁻¹ ≫ (η ▷ A)` and `p = 𝟙 - μ ≫ σ`. Then `σ` is a section of `μ`, `p` is
idempotent, `p ≫ μ = 0`, and `f ≫ μ = 0` exactly when `f ≫ p = f`. So `(A ⊗ A, p)` is an object `Ω` of the Karoubi envelope, and for every
`X` the morphisms `X ⟶ Ω` there are the morphisms `X ⟶ A ⊗ A` killed by `μ`, naturally in `X`. -/
theorem universal_calculus_karoubi_every_item :
    let σ := (λ_ A).inv ≫ η ▷ A
    let p := 𝟙 (A ⊗ A) - μ ≫ σ
    σ ≫ μ = 𝟙 A ∧ p ≫ p = p ∧ p ≫ μ = 0 ∧ (∀ {X : C} (f : X ⟶ A ⊗ A), f ≫ μ = 0 ↔ f ≫ p = f) ∧
    ∃ Ω : Karoubi C, Ω.X = (A ⊗ A) ∧ HEq Ω.p p ∧ ∃ i : Ω ⟶ (toKaroubi C).obj (A ⊗ A), i ≫ (toKaroubi C).map μ = 0 ∧
      ∀ (X : C) (f : X ⟶ A ⊗ A), f ≫ μ = 0 → ∃! g : (toKaroubi C).obj X ⟶ Ω, g ≫ i = (toKaroubi C).map f := by
  intro σ p
  have hs : σ ≫ μ = 𝟙 A := unit_section η μ hunit
  refine ⟨hs, kerIdem_idem μ σ hs, kerIdem_comp μ σ hs, fun f => comp_eq_zero_iff μ σ hs f, kerKaroubi μ σ hs, rfl, HEq.rfl,
    ⟨p, ?_⟩, ?_, fun X f hf => ?_⟩
  · change p ≫ p ≫ 𝟙 _ = p
    rw [Category.comp_id]; exact kerIdem_idem μ σ hs
  · ext; exact kerIdem_comp μ σ hs
  · have hf' : f ≫ p = f := (comp_eq_zero_iff μ σ hs f).1 hf
    refine ⟨⟨f, ?_⟩, ?_, fun g hg => ?_⟩
    · change 𝟙 _ ≫ f ≫ p = f
      rw [Category.id_comp, hf']
    · ext; exact hf'
    · ext
      have h1 : g.f ≫ p = f := congrArg Karoubi.Hom.f hg
      have h2 : 𝟙 _ ≫ g.f ≫ p = g.f := g.comm
      rw [← h2, Category.id_comp]; exact h1

end QOU.DynamicsOfTheVacuum.OmegaOne
