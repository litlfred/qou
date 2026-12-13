import Mathlib.Tactic.CategoryTheory.Monoidal.Basic
import Mathlib.CategoryTheory.Monoidal.Preadditive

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

The core asks only that `c` be invertible (owner card 2026-12-13). Then
`∫′ = c⁻¹ ∘ ∫` is again left-invariant (`rescale_left_invariant`) and normalised
(`rescale_normalised`), so the averaging against `∫′` is a projection
(`avg_rescaled_idem`). When `c = 0` in a preadditive setting, `E ∘ E = 0`
(`avg_sq_zero`).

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

/-- A scalar `s : 𝟙 ⟶ 𝟙`, whiskered onto the unit and conjugated by the unitor, is `s`. -/
theorem scalar_unit (s : 𝟙_ C ⟶ 𝟙_ C) :
    (ρ_ (𝟙_ C)).inv ≫ (𝟙_ C ◁ s) ≫ (ρ_ (𝟙_ C)).hom = s := by
  monoidal

/-- A scalar passes through any point `η : 𝟙 ⟶ A`. -/
theorem scalar_pass (s : 𝟙_ C ⟶ 𝟙_ C) :
    unit ≫ (ρ_ A).inv ≫ (A ◁ s) ≫ (ρ_ A).hom = s ≫ unit := by
  rw [← Category.assoc, rightUnitor_inv_naturality, Category.assoc,
    ← whisker_exchange_assoc, rightUnitor_naturality]
  exact (reassoc_of% (scalar_unit s)) unit

/-- **Rescaling keeps left invariance.** If `∫` is left-invariant, so is `s ∘ ∫`
for every scalar `s : 𝟙 ⟶ 𝟙`. -/
theorem rescale_left_invariant (s : 𝟙_ C ⟶ 𝟙_ C)
    (hinv : comul ≫ (A ◁ hi) ≫ (ρ_ A).hom = hi ≫ unit) :
    comul ≫ (A ◁ (hi ≫ s)) ≫ (ρ_ A).hom = (hi ≫ s) ≫ unit := by
  have h1 : comul ≫ (A ◁ hi) = hi ≫ unit ≫ (ρ_ A).inv := by
    rw [← reassoc_of% hinv]; simp
  rw [MonoidalCategory.whiskerLeft_comp]
  simp only [Category.assoc]
  rw [reassoc_of% h1, scalar_pass unit s]

/-- **The rescaled integral is normalised.** If `c = ∫ ∘ η` is invertible, then
`c⁻¹ ∘ ∫` sends `η` to the identity. -/
theorem rescale_normalised [IsIso (unit ≫ hi)] :
    unit ≫ (hi ≫ inv (unit ≫ hi)) = 𝟙 _ := by
  rw [← Category.assoc, IsIso.hom_inv_id]

/-- **Invertible normalisation suffices.** If `∫` is left-invariant and `c = ∫ ∘ η`
is invertible, the averaging against `c⁻¹ ∘ ∫` is idempotent. -/
theorem avg_rescaled_idem [IsIso (unit ≫ hi)]
    (hcoassoc : δ ≫ (A ◁ δ) = δ ≫ (comul ▷ X) ≫ (α_ A A X).hom)
    (hinv : comul ≫ (A ◁ hi) ≫ (ρ_ A).hom = hi ≫ unit) :
    avg (hi ≫ inv (unit ≫ hi)) δ ≫ avg (hi ≫ inv (unit ≫ hi)) δ =
      avg (hi ≫ inv (unit ≫ hi)) δ :=
  avg_idem comul unit _ δ hcoassoc
    (rescale_left_invariant comul unit hi _ hinv) (rescale_normalised unit hi)

/-- **Vanishing normalisation gives a square-zero averaging.** In a preadditive
monoidal category, if `∫ ∘ η = 0` then `E ∘ E = 0`. -/
theorem avg_sq_zero [Preadditive C] [MonoidalPreadditive C]
    (hcoassoc : δ ≫ (A ◁ δ) = δ ≫ (comul ▷ X) ≫ (α_ A A X).hom)
    (hinv : comul ≫ (A ◁ hi) ≫ (ρ_ A).hom = hi ≫ unit)
    (hzero : unit ≫ hi = 0) :
    avg hi δ ≫ avg hi δ = 0 := by
  rw [avg_comp_avg comul unit hi δ hcoassoc hinv, hzero, Limits.comp_zero,
    MonoidalPreadditive.zero_whiskerRight, Limits.zero_comp, Limits.comp_zero]

/-- **The averaging commutes with every comodule map.** -/
theorem avg_natural {Y : C} (δY : Y ⟶ A ⊗ Y) (f : X ⟶ Y)
    (hf : δ ≫ (A ◁ f) = f ≫ δY) :
    avg hi δ ≫ f = f ≫ avg hi δY := by
  simp only [avg, Category.assoc]
  rw [← leftUnitor_naturality, ← Category.assoc (hi ▷ X), ← whisker_exchange,
    ← Category.assoc δ, ← Category.assoc δ, hf]
  simp only [Category.assoc]

end QOU.VariationalBicomplex
