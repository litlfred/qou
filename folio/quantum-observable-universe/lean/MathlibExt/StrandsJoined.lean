import MathlibExt.StrandsSplit
import Mathlib.Data.Fintype.Prod
import Mathlib.Data.Fintype.Sum
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# Can two strands be the parts of one strand?

The Standard Model has independent strands. Many theories beyond it join two of them into one larger strand.
This file says what that costs.

* `Separated.no_maps`: between independent strands there is no morphism, once one of them has no morphism to
  or from the empty strand.
* `joined_crossing`: if the crossing of a direct sum `Z = X ⊕ Y` satisfies a quadratic equation
  `β² = a β + b`, then `a` is zero on `X ⊗ Y`. So in a braided category a strand whose crossing has two
  eigenvalues with a nonzero sum is not a direct sum. Joining strands changes the crossing.
* `cross`, `cross_mixes`, `cross_plain`, `cross_equal`, `cross_sq`, `turn_swaps`: the crossing of the vector strand of `SU_q(n)` on letters. Two
  different letters pick up the extra term `q - q⁻¹`, which the crossing of a direct sum cannot have.
* `further_line`: charges `c + i x + j y` on the sixteen states with `i + j` even. All four anomalies vanish if
  `2c + 3x + 2y = 0`, and this is necessary when `2` is not a zero divisor. The solutions are spanned by hypercharge and `B - L`.
* `left_right_charge`: hypercharge is the charge of a right-handed doublet plus half of `B - L`.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.StrandsJoined

open CategoryTheory MonoidalCategory BraidedCategory
open MathlibExt.ForceOfAStrand MathlibExt.StrandsSplit
open scoped TensorProduct

universe v u w

section Category

variable {C : Type u} [Category.{v} C] [MonoidalCategory C] [Preadditive C]
variable {R : Type w} [CommRing R] [Linear R C]

/-- **No maps between independent strands.** If one of the two has no morphism to, or from, the empty strand,
every morphism between them is zero. -/
theorem Separated.no_maps [MonoidalPreadditive C] [MonoidalLinear R C] {S T : C → Prop}
    (h : Separated R S T) {X Y : C} (hX : Words S X) (hY : Words T Y)
    (z : (∀ f : X ⟶ 𝟙_ C, f = 0) ∨ (∀ g : 𝟙_ C ⟶ Y, g = 0)) (f : X ⟶ Y) : f = 0 := by
  obtain ⟨t, rfl⟩ := (h hX hY).2 f
  have : t = 0 := by
    induction t with
    | add x y hx hy => rw [hx, hy, add_zero]
    | tmul a b => rcases z with z | z
                  · rw [z a, TensorProduct.zero_tmul]
                  · rw [z b, TensorProduct.tmul_zero]
  rw [this, map_zero]

/-- **A joined strand is not a direct sum.** Let `X` and `Y` be two complementary parts of `Z`, and let the
crossing of `Z` with itself satisfy `β² = a β + b`. Then `a` is zero on `X ⊗ Y`. -/
theorem joined_crossing [BraidedCategory C] [MonoidalPreadditive C] [MonoidalLinear R C] {X Y Z : C}
    (i : X ⟶ Z) (p : Z ⟶ X) (j : Y ⟶ Z) (r : Z ⟶ Y) (ip : i ≫ p = 𝟙 X) (jr : j ≫ r = 𝟙 Y) (ir : i ≫ r = 0)
    {a b : R} (h : (β_ Z Z).hom ≫ (β_ Z Z).hom = a • (β_ Z Z).hom + b • 𝟙 _) : a • 𝟙 (X ⊗ Y) = 0 := by
  have one : (i ⊗ₘ j) ≫ (β_ Z Z).hom ≫ (r ⊗ₘ p) = (β_ X Y).hom := by
    rw [← Category.assoc, braiding_naturality, Category.assoc, tensorHom_comp_tensorHom, jr, ip]
    simp
  have two : (i ⊗ₘ j) ≫ ((β_ Z Z).hom ≫ (β_ Z Z).hom) ≫ (r ⊗ₘ p) = 0 := by
    rw [Category.assoc, ← Category.assoc, braiding_naturality, Category.assoc, ← Category.assoc (j ⊗ₘ i),
      braiding_naturality, Category.assoc, tensorHom_comp_tensorHom, ir]
    simp
  have three : (i ⊗ₘ j) ≫ 𝟙 (Z ⊗ Z) ≫ (r ⊗ₘ p) = 0 := by
    rw [Category.id_comp, tensorHom_comp_tensorHom, ir]
    simp
  rw [h, Preadditive.add_comp, Preadditive.comp_add, Linear.smul_comp, Linear.comp_smul, Linear.smul_comp,
    Linear.comp_smul, one, three, smul_zero, add_zero] at two
  rw [← (β_ X Y).hom_inv_id, ← Linear.smul_comp, two, Limits.zero_comp]

/-- If moreover `a` is a unit, `X ⊗ Y` is zero. So a strand with such a crossing has no two complementary
parts whose product is nonzero. -/
theorem no_joined_sum [BraidedCategory C] [MonoidalPreadditive C] [MonoidalLinear R C] {X Y Z : C}
    (i : X ⟶ Z) (p : Z ⟶ X) (j : Y ⟶ Z) (r : Z ⟶ Y) (ip : i ≫ p = 𝟙 X) (jr : j ≫ r = 𝟙 Y) (ir : i ≫ r = 0)
    {a b : R} (ha : IsUnit a) (h : (β_ Z Z).hom ≫ (β_ Z Z).hom = a • (β_ Z Z).hom + b • 𝟙 _) :
    𝟙 (X ⊗ Y) = 0 :=
  (ha.smul_eq_zero).1 (joined_crossing i p j r ip jr ir h)

end Category

section Letters

variable {R : Type*} [CommRing R] {n : ℕ}

/-- The crossing of the vector strand of `SU_q(n)`, on coefficients of pairs of letters. Here `q'` is `q⁻¹`. -/
def cross (q q' : R) (f : Fin n → Fin n → R) : Fin n → Fin n → R := fun i j =>
  if i = j then q * f i i else f j i + if i < j then (q - q') * f i j else 0

/-- The crossing has the two eigenvalues `q` and `-q⁻¹`: `β² = (q - q⁻¹) β + 1`. -/
theorem cross_sq {q q' : R} (hq : q * q' = 1) (f : Fin n → Fin n → R) (i j : Fin n) :
    cross q q' (cross q q' f) i j = (q - q') * cross q q' f i j + f i j := by
  rcases lt_trichotomy i j with l | rfl | l
  · simp only [cross, l.ne, l.ne', l, l.not_gt, ite_true, ite_false]; ring
  · simp only [cross, ite_true]; linear_combination (f i i) * hq
  · simp only [cross, l.ne, l.ne', l, l.not_gt, ite_true, ite_false]; ring

/-- The pair of letters `(a, b)`. -/
def pair (a b : Fin n) : Fin n → Fin n → R := fun i j => if i = a ∧ j = b then 1 else 0

/-- **The mixing term.** For `a < b` the crossing sends the pair `(a, b)` to `(b, a) + (q - q⁻¹) (a, b)`. -/
theorem cross_mixes (q q' : R) {a b : Fin n} (l : a < b) (i j : Fin n) :
    cross q q' (pair a b) i j = pair b a i j + (q - q') * pair a b i j := by
  unfold cross pair
  by_cases e : i = j
  · subst e
    have h1 : ¬ (i = a ∧ i = b) := fun h => l.ne (h.1.symm.trans h.2)
    have h2 : ¬ (i = b ∧ i = a) := fun h => l.ne (h.2.symm.trans h.1)
    simp [h1, h2]
  · by_cases h : i = a ∧ j = b
    · obtain ⟨rfl, rfl⟩ := h
      simp [e, l]
    · have h' : (j = a ∧ i = b) ↔ (i = b ∧ j = a) := and_comm
      simp [e, h, h']

/-- For `a < b` the crossing sends the pair `(b, a)` to `(a, b)`, with no extra term. -/
theorem cross_plain (q q' : R) {a b : Fin n} (l : a < b) (i j : Fin n) :
    cross q q' (pair b a) i j = pair a b i j := by
  unfold cross pair
  by_cases e : i = j
  · subst e
    have h1 : ¬ (i = b ∧ i = a) := fun h => l.ne (h.2.symm.trans h.1)
    have h2 : ¬ (i = a ∧ i = b) := fun h => l.ne (h.1.symm.trans h.2)
    simp [h1, h2]
  · have h1 : i < j → ¬ (i = b ∧ j = a) := fun k h => absurd (h.1 ▸ h.2 ▸ k) l.not_gt
    by_cases k : i < j
    · simp [e, k, h1 k, and_comm]
    · simp [e, k, and_comm]

/-- The crossing multiplies a pair of equal letters by `q`. -/
theorem cross_equal (q q' : R) (a i j : Fin n) : cross q q' (pair a a) i j = q * pair a a i j := by
  unfold cross pair
  by_cases e : i = j
  · subst e; simp
  · have h1 : ¬ (j = a ∧ i = a) := fun h => e (h.2.trans h.1.symm)
    have h2 : ¬ (i = a ∧ j = a) := fun h => e (h.1.trans h.2.symm)
    simp [e, h1, h2]

/-- **The full turn lets the letters change places.** For `a < b` two crossings send `(a, b)` to
`(q - q⁻¹) (b, a)` plus a multiple of `(a, b)`. -/
theorem turn_swaps {q q' : R} (hq : q * q' = 1) {a b : Fin n} (l : a < b) (i j : Fin n) :
    cross q q' (cross q q' (pair a b)) i j
      = (q - q') * pair b a i j + (1 + (q - q') ^ 2) * pair a b i j := by
  rw [cross_sq hq, cross_mixes q q' l]; ring

/-- The full turn on two different letters is a multiple of the identity only if `q = q⁻¹`. -/
theorem turn_not_scalar {q q' : R} (hq : q * q' = 1) {a b : Fin n} (l : a < b) {r : R}
    (h : cross q q' (cross q q' (pair a b)) = r • pair a b) : q = q' := by
  have := congrFun (congrFun h b) a
  rw [turn_swaps hq l] at this
  simpa [pair, l.ne, l.ne', sub_eq_zero] using this

/-- Joining three colour letters and two weak letters gives `25 = 9 + 4 + 12` pairs of a letter and a dual letter:
twelve of them join a colour letter with a weak one. -/
theorem twelve : (Finset.univ.filter fun t : (Fin 3 ⊕ Fin 2) × (Fin 3 ⊕ Fin 2) =>
    t.1.isLeft ≠ t.2.isLeft).card = 12 := by
  decide

end Letters

section Charges

variable {R : Type*} [CommRing R]

/-- **A further line.** Give the state at levels `(i, j)` the charge `c + i x + j y`. For the sixteen states with
`i + j` even, in the order `(0,0), (0,2), (1,1), (2,0), (2,2), (3,1)`, the gravitational, the colour, the weak and
the cubic sums are multiples of `D = 2c + 3x + 2y`. -/
theorem further_line (c x y : R) :
    c + (c + 2 * y) + 6 * (c + x + y) + 3 * (c + 2 * x) + 3 * (c + 2 * x + 2 * y) + 2 * (c + 3 * x + y)
        = 8 * (2 * c + 3 * x + 2 * y) ∧
      2 * (c + x + y) + (c + 2 * x) + (c + 2 * x + 2 * y) = 2 * (2 * c + 3 * x + 2 * y) ∧
      3 * (c + x + y) + (c + 3 * x + y) = 2 * (2 * c + 3 * x + 2 * y) ∧
      c ^ 3 + (c + 2 * y) ^ 3 + 6 * (c + x + y) ^ 3 + 3 * (c + 2 * x) ^ 3 + 3 * (c + 2 * x + 2 * y) ^ 3
          + 2 * (c + 3 * x + y) ^ 3
        = 4 * (2 * c + 3 * x + 2 * y) *
            (2 * c ^ 2 + 6 * c * x + 4 * c * y + 9 * x ^ 2 + 6 * x * y + 5 * y ^ 2) := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> ring

/-- With `D = 0` the charge `(c, x, y)` is a combination of `B - L = (3, -2, 0)` and `6 Y = (0, -2, 3)`, both in
whole numbers: six times it is `2c (B - L) + 2y (6Y)`. -/
theorem further_line_span {c x y : R} (h : 2 * c + 3 * x + 2 * y = 0) :
    6 * c = 2 * c * 3 + 2 * y * 0 ∧ 6 * x = 2 * c * (-2) + 2 * y * (-2) ∧ 6 * y = 2 * c * 0 + 2 * y * 3 := by
  refine ⟨by ring, by linear_combination 2 * h, by ring⟩

/-- **Left and right.** Six times the hypercharge at `(i, j)` is three times `j - 1`, twice the charge of a
right-handed doublet, plus `3 - 2 i`, three times `B - L`. -/
theorem left_right_charge (i j : R) : -2 * i + 3 * j = 3 * (j - 1) + (3 - 2 * i) := by ring

end Charges

end MathlibExt.StrandsJoined
