import Mathlib.CategoryTheory.Limits.Shapes.BinaryProducts
import Mathlib.CategoryTheory.Limits.Shapes.Terminal

/-!
# Lawvere's fixed-point theorem

Lawvere (1969): in a category with binary products and a terminal object, if a map
`φ : A ⨯ A ⟶ B` is *weakly point-surjective* (every map `g : A ⟶ B` is `φ` with some point
`a : ⊤ ⟶ A` held in the second slot), then every endomorphism `f : B ⟶ B` has a fixed
point `b : ⊤ ⟶ B`, `b ≫ f = b`.

The type-level case (`Function.lawvere_fixed_point`) is the category of types: a surjection
`φ : A → (A → B)` forces every `f : B → B` to have a fixed point. Its contrapositive is the
diagonal argument (Cantor, Russell, Gödel, Tarski, Turing): if some `f : B → B` has no fixed
point, no `φ : A → (A → B)` is surjective.

## References

- [lawvere1969] F. W. Lawvere, *Diagonal arguments and cartesian closed categories*,
  Lecture Notes in Math. 92 (1969), 134–145, doi:10.1007/BFb0080769.
- [yanofsky2003] N. S. Yanofsky, *A universal approach to self-referential paradoxes,
  incompleteness and fixed points*, Bull. Symbolic Logic 9 (2003), 362–386.
-/

namespace QOU.Lawvere

open CategoryTheory CategoryTheory.Limits

universe v u

variable {C : Type u} [Category.{v} C] [HasBinaryProducts C] [HasTerminal C]

/-- `φ : A ⨯ A ⟶ B` is weakly point-surjective when every `g : A ⟶ B` is represented by a
point `a` of `A` placed in the second slot of `φ`. -/
def WeaklyPointSurjective {A B : C} (φ : A ⨯ A ⟶ B) : Prop :=
  ∀ g : A ⟶ B, ∃ a : ⊤_ C ⟶ A, ∀ x : ⊤_ C ⟶ A, prod.lift x a ≫ φ = x ≫ g

/-- **Lawvere's fixed-point theorem.** If `φ : A ⨯ A ⟶ B` is weakly point-surjective, every
endomorphism of `B` has a fixed point. -/
theorem fixed_point {A B : C} (φ : A ⨯ A ⟶ B) (hφ : WeaklyPointSurjective φ) (f : B ⟶ B) :
    ∃ b : ⊤_ C ⟶ B, b ≫ f = b := by
  obtain ⟨a, ha⟩ := hφ (prod.lift (𝟙 A) (𝟙 A) ≫ φ ≫ f)
  refine ⟨prod.lift a a ≫ φ, ?_⟩
  have hlift : a ≫ prod.lift (𝟙 A) (𝟙 A) = prod.lift a a := by ext <;> simp
  calc (prod.lift a a ≫ φ) ≫ f = (a ≫ prod.lift (𝟙 A) (𝟙 A)) ≫ φ ≫ f := by
        rw [hlift, Category.assoc]
    _ = a ≫ prod.lift (𝟙 A) (𝟙 A) ≫ φ ≫ f := Category.assoc _ _ _
    _ = prod.lift a a ≫ φ := (ha a).symm

/-- **Contrapositive: the diagonal argument.** If some endomorphism of `B` has no fixed point,
no `φ : A ⨯ A ⟶ B` is weakly point-surjective. -/
theorem not_weaklyPointSurjective {A B : C} (f : B ⟶ B) (hf : ∀ b : ⊤_ C ⟶ B, b ≫ f ≠ b)
    (φ : A ⨯ A ⟶ B) : ¬ WeaklyPointSurjective φ := fun hφ =>
  let ⟨b, hb⟩ := fixed_point φ hφ f
  hf b hb

end QOU.Lawvere

namespace Function

/-- **Lawvere's fixed-point theorem for types.** If `φ : A → (A → B)` is surjective, every
`f : B → B` has a fixed point. -/
theorem lawvere_fixed_point {A : Sort*} {B : Sort*} {φ : A → A → B} (hφ : Surjective φ)
    (f : B → B) : ∃ b, f b = b := by
  obtain ⟨a, ha⟩ := hφ fun x => f (φ x x)
  exact ⟨φ a a, (congrFun ha a).symm⟩

/-- **The diagonal argument for types.** If `f : B → B` has no fixed point, no
`φ : A → (A → B)` is surjective. -/
theorem not_surjective_of_fixedPointFree {A : Sort*} {B : Sort*} {f : B → B}
    (hf : ∀ b, f b ≠ b) (φ : A → A → B) : ¬ Surjective φ := fun hφ =>
  let ⟨b, hb⟩ := lawvere_fixed_point hφ f
  hf b hb

end Function
