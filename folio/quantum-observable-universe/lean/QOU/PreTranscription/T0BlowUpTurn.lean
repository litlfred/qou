import Mathlib.Algebra.Group.Defs
import Mathlib.CategoryTheory.Functor.Category

/-!
# A blow-up as one turn of the clock

Algebra for `docs/audits/2027-01-02-blow-up-inside-the-braided-category.md`. No fibre, no division.

* `turn_natural`, `peel_conj`: a natural automorphism `T` of the identity functor commutes with every
  endomorphism. So taking one turn off a body `b : X ⟶ X` commutes with conjugation.
* `three_peel`: `(a b)^(k+3) = (a b)^3 (a b)^k`.
* `three_swap`: for a trace `φ`, `φ (a b a b) = φ (a a a b)`. Three strands with the power 2 close to
  `a³` followed by one strand that can be dropped.
-/

open CategoryTheory

namespace QOU.PreTranscription.T0BlowUpTurn

section Turn

universe v u
variable {C : Type u} [Category.{v} C]

/-- The clock commutes with every endomorphism of a body. -/
theorem turn_natural (T : 𝟭 C ⟶ 𝟭 C) {X : C} (b : X ⟶ X) : b ≫ T.app X = T.app X ≫ b :=
  T.naturality b

/-- Taking a turn off, `b ↦ b ≫ T_X`, commutes with conjugation by any `g`, `g'`. -/
theorem peel_conj (T : 𝟭 C ⟶ 𝟭 C) {X Y : C} (g : X ⟶ Y) (b : Y ⟶ Y) (g' : Y ⟶ X) :
    g ≫ (b ≫ T.app Y) ≫ g' = (g ≫ b ≫ g') ≫ T.app X := by
  have h : T.app Y ≫ g' = g' ≫ T.app X := (T.naturality g').symm
  simp only [Category.assoc, h]

end Turn

section ThreeStrands

variable {M : Type*} [Monoid M] {a b : M}

theorem three_peel (k : ℕ) : (a * b) ^ (k + 3) = (a * b) ^ 3 * (a * b) ^ k := by
  rw [Nat.add_comm, pow_add]

/-- Three strands, power 2: under a trace the word becomes `a³ b`. -/
theorem three_swap {R : Type*} (φ : M → R) (hφ : ∀ x y, φ (x * y) = φ (y * x))
    (h : a * b * a = b * a * b) : φ (a * b * a * b) = φ (a * a * a * b) := by
  calc φ (a * b * a * b) = φ (a * (b * a * b)) := by simp only [mul_assoc]
    _ = φ (a * (a * b * a)) := by rw [h]
    _ = φ (a * b * a * a) := hφ _ _
    _ = φ (a * b * (a * a)) := by simp only [mul_assoc]
    _ = φ (a * a * (a * b)) := hφ _ _
    _ = φ (a * a * a * b) := by simp only [mul_assoc]

end ThreeStrands

end QOU.PreTranscription.T0BlowUpTurn
