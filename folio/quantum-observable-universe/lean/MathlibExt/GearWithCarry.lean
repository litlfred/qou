import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.Ring

/-!
# Counting with a carry

A gear with `a` teeth of weight `x`, followed by a gear with `b` teeth of weight `x ^ a`, counts to
`a * b` in steps of weight `x`. No division, every commutative semiring.
-/

namespace MathlibExt.GearWithCarry

open Finset

variable {R : Type*} [CommSemiring R]

/-- The sum of the weights of `n` teeth, `1 + x + ... + x ^ (n - 1)`. -/
def teeth (n : ℕ) (x : R) : R := ∑ i ∈ range n, x ^ i

/-- Two gears: one full turn of the first moves the second by one tooth. -/
theorem teeth_mul (a b : ℕ) (x : R) : teeth (a * b) x = teeth a x * teeth b (x ^ a) := by
  induction b with
  | zero => simp [teeth]
  | succ b ih =>
    have h : teeth (a * (b + 1)) x = teeth (a * b) x + x ^ (a * b) * teeth a x := by
      simp only [teeth, Nat.mul_succ, sum_range_add, pow_add, mul_sum]
    have h' : teeth (b + 1) (x ^ a) = teeth b (x ^ a) + x ^ (a * b) := by
      simp only [teeth, sum_range_succ, pow_mul]
    rw [h, h', ih]; ring

/-- A chain of gears, each moved by the full turn of all the gears before it. -/
def chain : List ℕ → R → R
  | [], _ => 1
  | a :: l, x => teeth a x * chain l (x ^ a)

/-- A chain of gears counts to the product of the numbers of teeth. -/
theorem chain_eq (l : List ℕ) (x : R) : chain l x = teeth l.prod x := by
  induction l generalizing x with
  | nil => simp [chain, teeth]
  | cons a l ih => rw [chain, ih, List.prod_cons, teeth_mul]

end MathlibExt.GearWithCarry
