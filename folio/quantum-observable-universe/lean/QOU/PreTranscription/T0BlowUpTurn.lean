import Mathlib.CategoryTheory.Functor.Category
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# A blow-up as one turn of the clock

Algebra for `docs/audits/2027-01-02-blow-up-inside-the-braided-category.md`. No fibre, no division.

* `turn_natural`, `peel_conj`: a natural automorphism `T` of the identity functor commutes with every
  endomorphism. So taking one turn off a body `b : X ⟶ X` commutes with conjugation.
* `three_peel`: `(a b)^(k+3) = (a b)^3 (a b)^k`.
* `three_swap`: for a trace `φ`, `φ (a b a b) = φ (a a a b)`. Three strands with the power 2 close to
  `a³` followed by one strand that can be dropped.
* `Peels`, `peels_eq`: the recursion of the blow-ups on `T(p, m)`. The sum of `k (k - 1)` over the
  blow-ups, `k` strands in each, is `(p - 1) (m - 1)`, twice the genus.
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

/-- `Peels p m s`: the closed braid `T(p, m)` is undone by blow-ups, and `s` is the sum of
`k (k - 1)` over them, with `k` strands in each. -/
inductive Peels : ℤ → ℤ → ℤ → Prop
  | one (m : ℤ) : Peels 1 m 0
  | turn {p m s : ℤ} : Peels p m s → Peels p (m + p) (s + p * (p - 1))
  | swap {p m s : ℤ} : Peels p m s → Peels m p s

theorem peels_eq {p m s : ℤ} (h : Peels p m s) : s = (p - 1) * (m - 1) := by
  induction h with
  | one m => ring
  | turn _ ih => rw [ih]; ring
  | swap _ ih => rw [ih]; ring

/-- `T(3,5)`: three strands, then two. Handles `3 + 1 = 4`. -/
theorem peels_three_five : Peels 3 5 8 := by
  have h1 : Peels 1 2 0 := .one 2
  have h2 : Peels 2 3 2 := by simpa using Peels.turn (.swap h1)
  simpa using Peels.turn (.swap h2)

end QOU.PreTranscription.T0BlowUpTurn
