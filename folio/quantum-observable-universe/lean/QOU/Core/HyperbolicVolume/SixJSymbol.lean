import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Tactic

/-!
# The entries of a 6j-symbol

The six entries of a quantum `6j`-symbol are half-integers, given here by their doubles. This file
has the triples and quadruples of entries, the range of the sum in the symbol, and the product of a
sequence with one factor left out.

-- Ref: [costantino2007] F. Costantino, 6j-symbols, hyperbolic structures and the volume
--   conjecture, Definitions 3.1 and 3.2.
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open Finset

/-- The four triples of entries of a `6j`-symbol. -/
def triple : Fin 4 → Fin 3 → Fin 6 := ![![0, 1, 2], ![0, 4, 5], ![3, 1, 5], ![3, 4, 2]]

/-- The three quadruples of entries, each made of two opposite pairs. -/
def square : Fin 3 → Fin 4 → Fin 6 := ![![0, 3, 1, 4], ![0, 3, 2, 5], ![1, 4, 2, 5]]

/-- **An admissible triple** of half-integers, given by their doubles. -/
def Admissible (x : Fin 3 → ℕ) : Prop :=
  2 ∣ ∑ i, x i ∧ ∀ i, 2 * x i ≤ ∑ j, x j

/-- Half the perimeter of a triple. -/
def halfSum (x : Fin 3 → ℕ) : ℕ := (∑ j, x j) / 2

/-- Half the excess of the triangle inequality. -/
def excess (x : Fin 3 → ℕ) (i : Fin 3) : ℕ := (∑ j, x j - 2 * x i) / 2

/-- Half the sum of a quadruple. -/
def quadSum (c : Fin 6 → ℕ) (i : Fin 3) : ℕ := (∑ j, c (square i j)) / 2

/-- The range of the sum in the `6j`-symbol. -/
def racahRange (c : Fin 6 → ℕ) : Finset ℕ :=
  (range (quadSum c 0 + 1)).filter fun z =>
    (∀ i, halfSum (c ∘ triple i) ≤ z) ∧ ∀ i, z ≤ quadSum c i

theorem sum_excess {x : Fin 3 → ℕ} (hx : Admissible x) : ∑ i, excess x i = halfSum x := by
  obtain ⟨⟨m, hm⟩, h⟩ := hx
  have h0 := h 0
  have h1 := h 1
  have h2 := h 2
  simp only [excess, halfSum, Fin.sum_univ_three] at *
  omega

theorem sum_half {c : Fin 6 → ℕ} (hc : ∀ i, Admissible (c ∘ triple i)) :
    ∑ i, halfSum (c ∘ triple i) = ∑ i, quadSum c i ∧
      ∀ i j, halfSum (c ∘ triple i) ≤ quadSum c j := by
  have h0 := hc 0
  have h1 := hc 1
  have h2 := hc 2
  have h3 := hc 3
  simp only [Admissible, Fin.forall_fin_succ, Fin.sum_univ_succ, triple, square, halfSum,
    quadSum, Function.comp] at *
  simp at *
  omega

theorem sum_sub {T : Fin 4 → ℕ} {Q : Fin 3 → ℕ} {z : ℕ} (h : ∑ i, T i = ∑ i, Q i)
    (h1 : ∀ i, T i ≤ z) (h2 : ∀ i, z ≤ Q i) : ∑ i, (z - T i) + ∑ i, (Q i - z) = z := by
  have a0 := h1 0
  have a1 := h1 1
  have a2 := h1 2
  have a3 := h1 3
  have b0 := h2 0
  have b1 := h2 1
  have b2 := h2 2
  simp only [Fin.sum_univ_four, Fin.sum_univ_three] at *
  omega

theorem two_mul_halfSum {x : Fin 3 → ℕ} (hx : Admissible x) : 2 * halfSum x = ∑ i, x i := by
  obtain ⟨⟨m, hm⟩, -⟩ := hx
  rw [halfSum]
  omega

theorem two_mul_excess {x : Fin 3 → ℕ} (hx : Admissible x) (i : Fin 3) :
    2 * excess x i + 2 * x i = ∑ i, x i := by
  obtain ⟨⟨m, hm⟩, h⟩ := hx
  have := h i
  rw [excess]
  omega

theorem two_mul_quadSum {c : Fin 6 → ℕ} (hc : ∀ i, Admissible (c ∘ triple i)) (j : Fin 3) :
    2 * quadSum c j = ∑ i, c (square j i) := by
  have h0 := (hc 0).1
  have h1 := (hc 1).1
  have h2 := (hc 2).1
  have h3 := (hc 3).1
  simp only [Fin.sum_univ_succ, triple, Function.comp] at h0 h1 h2 h3
  simp at h0 h1 h2 h3
  fin_cases j <;> simp [quadSum, Fin.sum_univ_succ, square] <;> omega

section Product

variable {M : Type*} [CommMonoid M]

/-- The product `f 1 ⋯ f k`, without the factor `f n`. -/
def dropFactor (f : ℕ → M) (n k : ℕ) : M := ∏ j ∈ range k, if j + 1 = n then 1 else f (j + 1)

theorem prod_mul_lt (f : ℕ → M) (u : M) {n k : ℕ} (hk : k < n) :
    ∏ j ∈ range k, f (j + 1) * u = dropFactor f n k * u ^ k := by
  rw [dropFactor, prod_mul_distrib, prod_const, card_range]
  congr 1
  exact prod_congr rfl fun j hj => (if_neg (by have := mem_range.1 hj; omega)).symm

theorem prod_mul_ge (f : ℕ → M) (u : M) {n k : ℕ} (hn : 0 < n) (hk : n ≤ k) :
    ∏ j ∈ range k, f (j + 1) * u = f n * dropFactor f n k * u ^ k := by
  rw [dropFactor, prod_mul_distrib, prod_const, card_range,
    ← mul_prod_erase _ _ (mem_range.2 (by omega : n - 1 < k)),
    ← mul_prod_erase (range k) (fun j => if j + 1 = n then (1 : M) else _)
      (mem_range.2 (by omega : n - 1 < k))]
  rw [show n - 1 + 1 = n by omega, if_pos rfl, one_mul]
  congr 2
  exact prod_congr rfl fun j hj => (if_neg (by have := (mem_erase.1 hj).1; omega)).symm

end Product

end QOU.HyperbolicVolume.TruncatedTetrahedron
