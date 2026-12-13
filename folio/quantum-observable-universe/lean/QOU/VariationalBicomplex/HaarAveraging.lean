import Mathlib.Tactic.CategoryTheory.Monoidal.Basic

/-!
# A normalised Haar integral gives an idempotent, natural averaging

In any monoidal category, let `A` carry a comultiplication, a unit and an
integral `∫ : A ⟶ 𝟙` that is left-invariant, `ρ ∘ (A ⊗ ∫) ∘ Δ = η ∘ ∫`, and
normalised, `∫ ∘ η = 𝟙`. For a coassociative coaction `δ : X ⟶ A ⊗ X` the
averaging `E = λ ∘ (∫ ⊗ X) ∘ δ` is idempotent (`avg_idem`), and it commutes
with every map of comodules (`avg_natural`). This is the Reynolds operator,
built from the Haar integral with no ring, no braiding and no value of `q`.

Normalisation is used once, in `avg_idem`. Without it, `avg_comp_avg` gives
`E ∘ E = c · E` with `c = ∫ ∘ η`: a rescaled projection when `c` is invertible,
and a square-zero map when `c = 0`, which is the root-of-unity case.

Every proof is complete and uses no axiom beyond Mathlib's.
-/

namespace QOU.VariationalBicomplex

open CategoryTheory MonoidalCategory
variable {C : Type*} [Category C] [MonoidalCategory C]
  {A X : C} (comul : A ⟶ A ⊗ A) (unit : 𝟙_ C ⟶ A) (hi : A ⟶ 𝟙_ C) (δ : X ⟶ A ⊗ X)

/-- The Haar averaging `E = λ ∘ (∫ ⊗ X) ∘ δ`. -/
def avg : X ⟶ X := δ ≫ (hi ▷ X) ≫ (λ_ X).hom

theorem key0 :
    (comul ▷ X) ≫ (α_ A A X).hom ≫ (hi ▷ (A ⊗ X)) ≫ (λ_ _).hom ≫ (hi ▷ X) ≫ (λ_ X).hom =
    ((comul ≫ (hi ▷ A) ≫ (λ_ A).hom ≫ hi) ▷ X) ≫ (λ_ X).hom := by
  monoidal

theorem swap : (hi ▷ A) ≫ (λ_ A).hom ≫ hi = (A ◁ hi) ≫ (ρ_ A).hom ≫ hi := by
  rw [← leftUnitor_naturality, ← rightUnitor_naturality, ← Category.assoc,
    ← whisker_exchange, Category.assoc]
  monoidal

theorem key :
    (comul ▷ X) ≫ (α_ A A X).hom ≫ (hi ▷ (A ⊗ X)) ≫ (λ_ _).hom ≫ (hi ▷ X) ≫ (λ_ X).hom =
    ((comul ≫ (A ◁ hi) ≫ (ρ_ A).hom ≫ hi) ▷ X) ≫ (λ_ X).hom := by
  rw [key0, swap]

/-- **A normalised left-invariant integral makes the averaging idempotent.** -/
theorem avg_idem
    (hcoassoc : δ ≫ (A ◁ δ) = δ ≫ (comul ▷ X) ≫ (α_ A A X).hom)
    (hinv : comul ≫ (A ◁ hi) ≫ (ρ_ A).hom = hi ≫ unit)
    (hnorm : unit ≫ hi = 𝟙 _) :
    avg hi δ ≫ avg hi δ = avg hi δ := by
  have e1 : (λ_ X).hom ≫ δ = (𝟙_ C ◁ δ) ≫ (λ_ (A ⊗ X)).hom :=
    (leftUnitor_naturality δ).symm
  have e2 : (hi ▷ X) ≫ (𝟙_ C ◁ δ) = (A ◁ δ) ≫ (hi ▷ (A ⊗ X)) :=
    (whisker_exchange hi δ).symm
  calc avg hi δ ≫ avg hi δ
      = δ ≫ (hi ▷ X) ≫ ((λ_ X).hom ≫ δ) ≫ (hi ▷ X) ≫ (λ_ X).hom := by
        simp only [avg, Category.assoc]
    _ = δ ≫ ((hi ▷ X) ≫ (𝟙_ C ◁ δ)) ≫ (λ_ (A ⊗ X)).hom ≫ (hi ▷ X) ≫ (λ_ X).hom := by
        rw [e1]; simp only [Category.assoc]
    _ = (δ ≫ (A ◁ δ)) ≫ (hi ▷ (A ⊗ X)) ≫ (λ_ (A ⊗ X)).hom ≫ (hi ▷ X) ≫ (λ_ X).hom := by
        rw [e2]; simp only [Category.assoc]
    _ = δ ≫ ((comul ▷ X) ≫ (α_ A A X).hom ≫ (hi ▷ (A ⊗ X)) ≫ (λ_ _).hom ≫ (hi ▷ X) ≫
          (λ_ X).hom) := by
        rw [hcoassoc]; simp only [Category.assoc]
    _ = avg hi δ := by
        rw [key, show comul ≫ (A ◁ hi) ≫ (ρ_ A).hom ≫ hi =
          (comul ≫ (A ◁ hi) ≫ (ρ_ A).hom) ≫ hi by simp only [Category.assoc],
          hinv, Category.assoc, hnorm, Category.comp_id, avg]

/-- **Without normalisation.** For a left-invariant integral with `c = ∫ ∘ η`
not assumed to be `𝟙`, the averaging squares to the averaging taken against
`c ∘ ∫`: `E ∘ E = c · E`. So `E` is a projection after rescaling whenever `c` is
invertible, and `E ∘ E = 0` when `c = 0`. -/
theorem avg_comp_avg
    (hcoassoc : δ ≫ (A ◁ δ) = δ ≫ (comul ▷ X) ≫ (α_ A A X).hom)
    (hinv : comul ≫ (A ◁ hi) ≫ (ρ_ A).hom = hi ≫ unit) :
    avg hi δ ≫ avg hi δ = δ ≫ ((hi ≫ unit ≫ hi) ▷ X) ≫ (λ_ X).hom := by
  have e1 : (λ_ X).hom ≫ δ = (𝟙_ C ◁ δ) ≫ (λ_ (A ⊗ X)).hom :=
    (leftUnitor_naturality δ).symm
  have e2 : (hi ▷ X) ≫ (𝟙_ C ◁ δ) = (A ◁ δ) ≫ (hi ▷ (A ⊗ X)) :=
    (whisker_exchange hi δ).symm
  calc avg hi δ ≫ avg hi δ
      = δ ≫ (hi ▷ X) ≫ ((λ_ X).hom ≫ δ) ≫ (hi ▷ X) ≫ (λ_ X).hom := by
        simp only [avg, Category.assoc]
    _ = δ ≫ ((hi ▷ X) ≫ (𝟙_ C ◁ δ)) ≫ (λ_ (A ⊗ X)).hom ≫ (hi ▷ X) ≫ (λ_ X).hom := by
        rw [e1]; simp only [Category.assoc]
    _ = (δ ≫ (A ◁ δ)) ≫ (hi ▷ (A ⊗ X)) ≫ (λ_ (A ⊗ X)).hom ≫ (hi ▷ X) ≫ (λ_ X).hom := by
        rw [e2]; simp only [Category.assoc]
    _ = δ ≫ ((comul ▷ X) ≫ (α_ A A X).hom ≫ (hi ▷ (A ⊗ X)) ≫ (λ_ _).hom ≫ (hi ▷ X) ≫
          (λ_ X).hom) := by
        rw [hcoassoc]; simp only [Category.assoc]
    _ = δ ≫ ((hi ≫ unit ≫ hi) ▷ X) ≫ (λ_ X).hom := by
        rw [key, show comul ≫ (A ◁ hi) ≫ (ρ_ A).hom ≫ hi =
          (comul ≫ (A ◁ hi) ≫ (ρ_ A).hom) ≫ hi by simp only [Category.assoc],
          hinv, Category.assoc]

/-- **The averaging commutes with every comodule map.** -/
theorem avg_natural {Y : C} (δY : Y ⟶ A ⊗ Y) (f : X ⟶ Y)
    (hf : δ ≫ (A ◁ f) = f ≫ δY) :
    avg hi δ ≫ f = f ≫ avg hi δY := by
  simp only [avg, Category.assoc]
  rw [← leftUnitor_naturality, ← Category.assoc (hi ▷ X), ← whisker_exchange,
    ← Category.assoc δ, ← Category.assoc δ, hf]
  simp only [Category.assoc]

end QOU.VariationalBicomplex
