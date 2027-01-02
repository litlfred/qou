import Mathlib.Algebra.Ring.Regular
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# Five values with three vanishing traces

Algebra for `docs/audits/2027-01-02-what-brings-five-are.md`.

* `weight_sum_zero`: a curve cut out by weighted sums of the values, of degrees 1, 2, 3, can only be
  singular where the five values take at most two different values `a`, `b`. Then the weights
  standing at a value that is not zero have the sum zero. For positive weights this cannot happen.
* `fourth_zero`, `fifth_power`: five values with inverses, whose first three symmetric sums vanish.
  If the sum of the inverses vanishes too, the fifth power of each value is their product.
-/

namespace QOU.BringsSurface.ValuesOfTwoStrands

/-- Two different values `a ≠ 0` and `b` with total weights `A` and `B`: if the weighted sums of
degrees 1 and 2 vanish, then `A = 0`. -/
theorem weight_sum_zero {R : Type*} [CommRing R] [IsDomain R] {a b A B : R} (ha : a ≠ 0) (hab : a ≠ b)
    (h1 : A * a + B * b = 0) (h2 : A * a ^ 2 + B * b ^ 2 = 0) : A = 0 := by
  have h : A * (a * (a - b)) = 0 := by linear_combination h2 - b * h1
  rcases mul_eq_zero.mp h with h | h
  · exact h
  · rcases mul_eq_zero.mp h with h | h
    · exact absurd h ha
    · exact absurd (sub_eq_zero.mp h) hab

variable {R : Type*} [CommRing R]

/-- The fourth symmetric sum is the product times the sum of the inverses. -/
theorem fourth_zero (x₁ x₂ x₃ x₄ x₅ y₁ y₂ y₃ y₄ y₅ : R) (h₁ : x₁ * y₁ = 1) (h₂ : x₂ * y₂ = 1)
    (h₃ : x₃ * y₃ = 1) (h₄ : x₄ * y₄ = 1) (h₅ : x₅ * y₅ = 1) (h : y₁ + y₂ + y₃ + y₄ + y₅ = 0) :
    x₂ * x₃ * x₄ * x₅ + x₁ * x₃ * x₄ * x₅ + x₁ * x₂ * x₄ * x₅ + x₁ * x₂ * x₃ * x₅
      + x₁ * x₂ * x₃ * x₄ = 0 := by
  linear_combination x₁ * x₂ * x₃ * x₄ * x₅ * h - x₂ * x₃ * x₄ * x₅ * h₁ - x₁ * x₃ * x₄ * x₅ * h₂
    - x₁ * x₂ * x₄ * x₅ * h₃ - x₁ * x₂ * x₃ * x₅ * h₄ - x₁ * x₂ * x₃ * x₄ * h₅

/-- If the symmetric sums of degrees 1 to 4 vanish, the fifth power of a value is the product. -/
theorem fifth_power (x₁ x₂ x₃ x₄ x₅ : R) (e₁ : x₁ + x₂ + x₃ + x₄ + x₅ = 0)
    (e₂ : x₁ * x₂ + x₁ * x₃ + x₁ * x₄ + x₁ * x₅ + x₂ * x₃ + x₂ * x₄ + x₂ * x₅ + x₃ * x₄ + x₃ * x₅
      + x₄ * x₅ = 0)
    (e₃ : x₁ * x₂ * x₃ + x₁ * x₂ * x₄ + x₁ * x₂ * x₅ + x₁ * x₃ * x₄ + x₁ * x₃ * x₅ + x₁ * x₄ * x₅
      + x₂ * x₃ * x₄ + x₂ * x₃ * x₅ + x₂ * x₄ * x₅ + x₃ * x₄ * x₅ = 0)
    (e₄ : x₂ * x₃ * x₄ * x₅ + x₁ * x₃ * x₄ * x₅ + x₁ * x₂ * x₄ * x₅ + x₁ * x₂ * x₃ * x₅
      + x₁ * x₂ * x₃ * x₄ = 0) :
    x₁ ^ 5 = x₁ * x₂ * x₃ * x₄ * x₅ := by
  linear_combination x₁ ^ 4 * e₁ - x₁ ^ 3 * e₂ + x₁ ^ 2 * e₃ - x₁ * e₄

end QOU.BringsSurface.ValuesOfTwoStrands
