import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.Fintype.BigOperators
import QOU.Nuclear.ClassPairSpinIsospinContent

/-!
# A state sum over product labels factorises; mixture weights of a class pair

Blind, no measured values. For a product category with labels `(a, b)` and weights
that are products `f a * g b`, the sum over labels is the product of the two sums
(`stateSum_factorises`). So a product-group (spin × isospin) Turaev–Viro-type sum
factorises exactly *when the per-edge weights are products*; the 6j symbol of a
Deligne product is the product of the 6j symbols, which is the input assumed here.

A class pair is a pure tensor across the spin and isospin factors, so its joint
weights for (S,T) = (0,0),(0,1),(1,0),(1,1) are the products of the factor weights
(`joint_*`), and they sum to 1.
-/

namespace QOU.Nuclear.ProductStateSumFactorises

open QOU.Nuclear.ClassPairSpinIsospinContent

theorem stateSum_factorises {ι κ K : Type*} [Fintype ι] [Fintype κ] [CommSemiring K]
    (f : ι → K) (g : κ → K) :
    ∑ x : ι × κ, f x.1 * g x.2 = (∑ a, f a) * (∑ b, g b) := by
  rw [Fintype.sum_prod_type, Finset.sum_mul_sum]

/-- Joint weight of spin `S` (0 singlet, 1 triplet) and isospin `T` for a class pair. -/
def joint (x y : Bool × Bool) (S T : Bool) : ℚ :=
  (if S then 1 - spinZero x y else spinZero x y) *
  (if T then 1 - isoZero x y else isoZero x y)

theorem joint_sum_one (x y : Bool × Bool) :
    joint x y false false + joint x y false true + joint x y true false
      + joint x y true true = 1 := by
  simp [joint]; ring

/-- Spin-only difference: isospin definite triplet, spin half singlet / half triplet. -/
theorem joint_spin_only (x y : Bool × Bool) (h1 : x.1 ≠ y.1) (h2 : x.2 = y.2) :
    joint x y false false = 0 ∧ joint x y false true = 1 / 2 ∧
    joint x y true false = 0 ∧ joint x y true true = 1 / 2 := by
  have a : spinZero x y = 1 / 2 := antiWeight_eq_half_of_ne h1
  have b : isoZero x y = 0 := by simp [isoZero, h2, antiWeight_eq_zero_of_eq]
  simp [joint, a, b]; norm_num

/-- Both differ: all four (S,T) sectors carry weight 1/4. -/
theorem joint_both (x y : Bool × Bool) (h1 : x.1 ≠ y.1) (h2 : x.2 ≠ y.2) :
    joint x y false false = 1 / 4 ∧ joint x y false true = 1 / 4 ∧
    joint x y true false = 1 / 4 ∧ joint x y true true = 1 / 4 := by
  have a : spinZero x y = 1 / 2 := antiWeight_eq_half_of_ne h1
  have b : isoZero x y = 1 / 2 := antiWeight_eq_half_of_ne h2
  simp [joint, a, b]; norm_num

end QOU.Nuclear.ProductStateSumFactorises
