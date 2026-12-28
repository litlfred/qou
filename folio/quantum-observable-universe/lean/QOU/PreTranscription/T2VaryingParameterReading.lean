import Mathlib.CategoryTheory.Monoidal.CoherenceLemmas
import Mathlib.Algebra.Ring.Basic
import Mathlib.Algebra.Group.Hom.Defs

/-!
# Stage `T2`: what a frame-independent reading sees of a varying parameter

Serves `prop:varying-parameter-reading`.

`A` is an object of a monoidal category with a unit `η`, a coproduct `Δ`, a counit `ε`, an
antipode `S` and a normalised right-invariant integral `I : A ⟶ 𝟙`. A varying parameter is a point
`p : 𝟙 ⟶ A`. A reading `φ : A ⟶ 𝟙` is frame-independent when `(1 ⊗ φ) ∘ Δ = η ∘ φ`.

* `coinvariant_iff_constant`: `Δ ∘ p = η ⊗ p` exactly when `p = η ∘ (ε ∘ p)`.
* `reading_eq_average`: `φ = (φ ∘ η) ∘ I`; a frame-independent reading is a multiple of the average.
* `round_trip`: out by `Δ` and back by `S`, a parameter returns only `ε ∘ p`.
* `aether_trivial`: a coaction natural for all morphisms, equal to `Δ` on `A` and to the unit
  coaction on `𝟙`, forces `𝟙 A = η ∘ ε`.
* `average_sq`, `average_inverse`, `average_mul`: for an additive averaging map `E` on a ring that
  passes through a central constant `c`, what the averages of the square, the inverse and a product
  still see of the deviation from `c`. The model case is `E p = η ∘ I ∘ p`.

No braiding, symmetry, additivity or duality is used in the first four; the last three use only the
ring axioms, with no commutativity beyond that of `c`.
-/

set_option autoImplicit false

namespace QOU.PreTranscription.T2VaryingParameterReading

open CategoryTheory MonoidalCategory

universe v u

section Category

variable {C : Type u} [Category.{v} C] [MonoidalCategory C] {A : C}

/-- A reading `φ` is frame-independent: `(1 ⊗ φ) ∘ Δ = η ∘ φ`. -/
def FrameIndependent (η : 𝟙_ C ⟶ A) (Δ : A ⟶ A ⊗ A) (φ : A ⟶ 𝟙_ C) : Prop :=
  Δ ≫ (A ◁ φ) ≫ (ρ_ A).hom = φ ≫ η

/-- `I` is right-invariant: `(I ⊗ 1) ∘ Δ = η ∘ I`. -/
def RightInvariant (η : 𝟙_ C ⟶ A) (Δ : A ⟶ A ⊗ A) (I : A ⟶ 𝟙_ C) : Prop :=
  Δ ≫ (I ▷ A) ≫ (λ_ A).hom = I ≫ η

/-- A parameter is unchanged by every change of frame exactly when it is constant. -/
theorem coinvariant_iff_constant (η : 𝟙_ C ⟶ A) (ε : A ⟶ 𝟙_ C) (Δ : A ⟶ A ⊗ A)
    (hε : Δ ≫ (A ◁ ε) = (ρ_ A).inv) (hη : η ≫ Δ = (λ_ (𝟙_ C)).inv ≫ (η ⊗ₘ η)) (p : 𝟙_ C ⟶ A) :
    p ≫ Δ = (λ_ (𝟙_ C)).inv ≫ (η ⊗ₘ p) ↔ p = (p ≫ ε) ≫ η := by
  constructor
  · intro h
    have h1 : p ≫ (ρ_ A).inv = (p ≫ ε) ≫ η ≫ (ρ_ A).inv := by
      have h0 : p ≫ Δ ≫ (A ◁ ε) = (p ≫ ε) ≫ (λ_ (𝟙_ C)).inv ≫ (η ▷ 𝟙_ C) := by
        rw [← Category.assoc, h, Category.assoc, ← id_tensorHom, tensorHom_comp_tensorHom,
          Category.comp_id, tensorHom_def', leftUnitor_inv_naturality_assoc]
      rw [hε, unitors_inv_equal, ← rightUnitor_inv_naturality] at h0
      exact h0
    rw [← Category.assoc] at h1
    exact (cancel_mono (ρ_ A).inv).1 h1
  · intro h
    have h2 : (λ_ (𝟙_ C)).inv ≫ (η ⊗ₘ ((p ≫ ε) ≫ η)) = (p ≫ ε) ≫ (λ_ (𝟙_ C)).inv ≫ (η ⊗ₘ η) := by
      rw [tensorHom_def', tensorHom_def', MonoidalCategory.whiskerLeft_comp, Category.assoc,
        leftUnitor_inv_naturality_assoc]
    calc p ≫ Δ = ((p ≫ ε) ≫ η) ≫ Δ := by rw [← h]
      _ = (p ≫ ε) ≫ (λ_ (𝟙_ C)).inv ≫ (η ⊗ₘ η) := by rw [Category.assoc, hη]
      _ = (λ_ (𝟙_ C)).inv ≫ (η ⊗ₘ p) := by rw [← h2, ← h]

/-- Apply both functionals to the coproduct, in either order. -/
theorem average_reading (η : 𝟙_ C ⟶ A) (Δ : A ⟶ A ⊗ A) (I φ : A ⟶ 𝟙_ C)
    (hI : RightInvariant η Δ I) (hφ : FrameIndependent η Δ φ) :
    φ ≫ η ≫ I = I ≫ η ≫ φ := by
  have e1 : (Δ ≫ (A ◁ φ) ≫ (ρ_ A).hom) ≫ I = Δ ≫ (I ⊗ₘ φ) ≫ (ρ_ (𝟙_ C)).hom := by
    rw [tensorHom_def', Category.assoc, Category.assoc, Category.assoc, rightUnitor_naturality]
  have e2 : (Δ ≫ (I ▷ A) ≫ (λ_ A).hom) ≫ φ = Δ ≫ (I ⊗ₘ φ) ≫ (λ_ (𝟙_ C)).hom := by
    rw [tensorHom_def, Category.assoc, Category.assoc, Category.assoc, leftUnitor_naturality]
  rw [hφ] at e1
  rw [hI] at e2
  rw [← Category.assoc, e1, ← unitors_equal, ← e2, Category.assoc]

/-- A frame-independent reading is its value on the unit times the average. -/
theorem reading_eq_average (η : 𝟙_ C ⟶ A) (Δ : A ⟶ A ⊗ A) (I φ : A ⟶ 𝟙_ C)
    (hI : RightInvariant η Δ I) (h1 : η ≫ I = 𝟙 (𝟙_ C)) (hφ : FrameIndependent η Δ φ) :
    φ = I ≫ η ≫ φ := by
  have h := average_reading η Δ I φ hI hφ
  rwa [h1, Category.comp_id] at h

/-- Two parameters with the same average have the same frame-independent readings. -/
theorem reading_congr (η : 𝟙_ C ⟶ A) (Δ : A ⟶ A ⊗ A) (I φ : A ⟶ 𝟙_ C)
    (hI : RightInvariant η Δ I) (h1 : η ≫ I = 𝟙 (𝟙_ C)) (hφ : FrameIndependent η Δ φ)
    (p p' : 𝟙_ C ⟶ A) (h : p ≫ I = p' ≫ I) : p ≫ φ = p' ≫ φ := by
  rw [reading_eq_average η Δ I φ hI h1 hφ, ← Category.assoc, h, Category.assoc]

/-- Out by the coproduct and back by the antipode, only `ε ∘ p` returns. -/
theorem round_trip (η : 𝟙_ C ⟶ A) (ε : A ⟶ 𝟙_ C) (Δ : A ⟶ A ⊗ A) (μ : A ⊗ A ⟶ A) (S : A ⟶ A)
    (hS : Δ ≫ (A ◁ S) ≫ μ = ε ≫ η) (p : 𝟙_ C ⟶ A) :
    p ≫ Δ ≫ (A ◁ S) ≫ μ = (p ≫ ε) ≫ η := by
  rw [hS, Category.assoc]

/-- If the frame coaction is natural for all morphisms, is `Δ` on `A` and the unit coaction on `𝟙`,
then `A` is the unit object: its identity is `η ∘ ε`. -/
theorem aether_trivial (η : 𝟙_ C ⟶ A) (ε : A ⟶ 𝟙_ C) (Δ : A ⟶ A ⊗ A)
    (hε : Δ ≫ (A ◁ ε) = (ρ_ A).inv) (δ : 𝟭 C ⟶ tensorLeft A) (hA : δ.app A = Δ)
    (hδ : δ.app (𝟙_ C) = (λ_ (𝟙_ C)).inv ≫ (η ▷ 𝟙_ C)) : 𝟙 A = ε ≫ η := by
  have h2 : ε ≫ δ.app (𝟙_ C) = δ.app A ≫ (A ◁ ε) := δ.naturality ε
  rw [hA, hε, hδ, unitors_inv_equal, ← rightUnitor_inv_naturality, ← Category.assoc] at h2
  exact ((cancel_mono (ρ_ A).inv).1 (h2.trans (Category.id_comp _).symm)).symm

end Category

section Averages

variable {B : Type*} [Ring B]

/-- The average of the square is the square of the average plus the average of `n²`. -/
theorem average_sq (E : B →+ B) (c n : B) (h1 : E 1 = 1) (hE : ∀ x, E (c * x) = c * E x)
    (hc : ∀ x, x * c = c * x) (hn : E n = 0) :
    E ((c + n) * (c + n)) = c * c + E (n * n) := by
  have hcc : E (c * c) = c * c := by
    have := hE (c * 1)
    rwa [hE 1, h1, mul_one] at this
  rw [add_mul, mul_add, mul_add, map_add, map_add, map_add, hc n, hE n, hn, hcc, mul_zero,
    add_zero, zero_add]

/-- The inverse of a central element is central. -/
theorem inverse_central (c ci : B) (hc : ∀ x, x * c = c * x) (hi : ci * c = 1) (x : B) :
    x * ci = ci * x := by
  have hi' : c * ci = 1 := by rw [← hc, hi]
  calc x * ci = ci * c * (x * ci) := by rw [hi, one_mul]
    _ = ci * (x * c * ci) := by rw [mul_assoc, ← mul_assoc c, ← hc x]
    _ = ci * x := by rw [mul_assoc x, hi', mul_one]

/-- An average that passes through `c` passes through its inverse. -/
theorem average_through_inverse (E : B →+ B) (c ci : B) (hE : ∀ x, E (c * x) = c * E x)
    (hc : ∀ x, x * c = c * x) (hi : ci * c = 1) (x : B) : E (ci * x) = ci * E x := by
  have hi' : c * ci = 1 := by rw [← hc, hi]
  have h := hE (ci * x)
  rw [← mul_assoc, hi', one_mul] at h
  rw [h, ← mul_assoc, hi, one_mul]

/-- The average of the inverse, exactly. -/
theorem average_inverse (E : B →+ B) (c ci n u : B) (h1 : E 1 = 1)
    (hEc : ∀ x, E (c * x) = c * E x) (hcc : ∀ x, x * c = c * x) (hi : ci * c = 1) (hn : E n = 0)
    (hu : (c + n) * u = 1) : E u = ci + ci * ci * E (n * n * u) := by
  have hE := average_through_inverse E c ci hEc hcc hi
  have hc := inverse_central c ci hcc hi
  have e : u = ci - ci * (n * u) := by
    have h := congrArg (ci * ·) hu
    simp only [add_mul, mul_add, mul_one, ← mul_assoc, hi, one_mul] at h
    exact eq_sub_of_add_eq (by rw [← mul_assoc]; exact h)
  have e2 : n * u = ci * n - ci * (n * n * u) := by
    conv_lhs => rw [e]
    rw [mul_sub, hc n, ← mul_assoc n ci, hc n, mul_assoc ci n, ← mul_assoc n n u]
  have hci : E ci = ci := by
    have := hE 1
    rwa [h1, mul_one] at this
  have h2 : E (n * u) = -(ci * E (n * n * u)) := by
    rw [e2, map_sub, hE, hE, hn, mul_zero, zero_sub]
  have h3 := congrArg E e
  rwa [map_sub, hE, hci, h2, mul_neg, sub_neg_eq_add, ← mul_assoc] at h3

/-- Against a second element `r` the deviation enters to first order. -/
theorem average_mul (E : B →+ B) (c n r : B) (hE : ∀ x, E (c * x) = c * E x)
    (hc : ∀ x, x * c = c * x) : E (r * (c + n)) = c * E r + E (r * n) := by
  rw [mul_add, map_add, hc r, hE]

end Averages

/-- The statement of `prop:varying-parameter-reading`, items 1 to 4. -/
theorem varying_parameter_reading {C : Type u} [Category.{v} C] [MonoidalCategory C] {A : C}
    (η : 𝟙_ C ⟶ A) (ε : A ⟶ 𝟙_ C) (Δ : A ⟶ A ⊗ A) (I : A ⟶ 𝟙_ C)
    (hε : Δ ≫ (A ◁ ε) = (ρ_ A).inv) (hη : η ≫ Δ = (λ_ (𝟙_ C)).inv ≫ (η ⊗ₘ η))
    (hI : RightInvariant η Δ I) (h1 : η ≫ I = 𝟙 (𝟙_ C))
    {B : Type*} [Ring B] (E : B →+ B) (hE1 : E 1 = 1) :
    (∀ p : 𝟙_ C ⟶ A, p ≫ Δ = (λ_ (𝟙_ C)).inv ≫ (η ⊗ₘ p) ↔ p = (p ≫ ε) ≫ η) ∧
    (∀ φ : A ⟶ 𝟙_ C, FrameIndependent η Δ φ → φ = I ≫ η ≫ φ) ∧
    (∀ c n : B, (∀ x, x * c = c * x) → (∀ x, E (c * x) = c * E x) → E n = 0 →
      E ((c + n) * (c + n)) = c * c + E (n * n) ∧
      (∀ ci u : B, ci * c = 1 → (c + n) * u = 1 → E u = ci + ci * ci * E (n * n * u)) ∧
      ∀ r : B, E (r * (c + n)) = c * E r + E (r * n)) ∧
    (∀ δ : 𝟭 C ⟶ tensorLeft A, δ.app A = Δ →
      δ.app (𝟙_ C) = (λ_ (𝟙_ C)).inv ≫ (η ▷ 𝟙_ C) → 𝟙 A = ε ≫ η ∧ η ≫ ε = 𝟙 (𝟙_ C)) :=
  ⟨coinvariant_iff_constant η ε Δ hε hη, fun φ hφ => reading_eq_average η Δ I φ hI h1 hφ,
    fun c n hc hE hn => ⟨average_sq E c n hE1 hE hc hn,
      fun ci u hi hu => average_inverse E c ci n u hE1 hE hc hi hn hu,
      fun r => average_mul E c n r hE hc⟩,
    fun δ hA hδ => by
      have h := aether_trivial η ε Δ hε δ hA hδ
      refine ⟨h, ?_⟩
      calc η ≫ ε = (η ≫ ε) ≫ η ≫ I := by rw [h1, Category.comp_id]
        _ = η ≫ (ε ≫ η) ≫ I := by simp only [Category.assoc]
        _ = 𝟙 (𝟙_ C) := by rw [← h, Category.id_comp, h1]⟩

end QOU.PreTranscription.T2VaryingParameterReading
