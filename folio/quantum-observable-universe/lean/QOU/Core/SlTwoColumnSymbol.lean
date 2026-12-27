import Mathlib.Tactic.LinearCombination
import Mathlib.Algebra.Ring.Basic

/-!
# The second column of a frame and the symbol of two linear forms

Let `(a, b; c, d)` have determinant `1`, let `a₁, …, d₁` and `a₂, …, d₂` be its derivatives in two directions, and let
`h = d da - b dc` be the diagonal entry of the logarithmic derivative. For a linear form `x` put `f = x₀ b + x₁ d`, its value on the
second column. For two linear forms the 2-form `h ∧ dlog f` changes by `dlog f ∧ dlog g`. After multiplication by `f g` this is an
identity over every commutative ring.
-/

set_option autoImplicit false

namespace QOU.Core.SlTwoColumnSymbol

variable {R : Type*} [CommRing R]

/-- **`f g (h ∧ dlog f - h ∧ dlog g) = df ∧ dg`.** -/
theorem symbol_of_two_forms {a b c d a₁ b₁ c₁ d₁ a₂ b₂ c₂ d₂ : R} (h : a * d - b * c = 1)
    (h₁ : a₁ * d + a * d₁ - (b₁ * c + b * c₁) = 0) (h₂ : a₂ * d + a * d₂ - (b₂ * c + b * c₂) = 0) (x₀ x₁ y₀ y₁ : R) :
    (d * a₁ - b * c₁) * ((x₀ * b₂ + x₁ * d₂) * (y₀ * b + y₁ * d) - (y₀ * b₂ + y₁ * d₂) * (x₀ * b + x₁ * d)) -
      (d * a₂ - b * c₂) * ((x₀ * b₁ + x₁ * d₁) * (y₀ * b + y₁ * d) - (y₀ * b₁ + y₁ * d₁) * (x₀ * b + x₁ * d)) =
    (x₀ * b₁ + x₁ * d₁) * (y₀ * b₂ + y₁ * d₂) - (x₀ * b₂ + x₁ * d₂) * (y₀ * b₁ + y₁ * d₁) := by
  linear_combination (x₀ * y₁ - x₁ * y₀) * ((b₂ * d - b * d₂) * h₁ - (b₁ * d - b * d₁) * h₂ + (b₁ * d₂ - b₂ * d₁) * h)

/-- **`dlog f + h` is a multiple of the entry `e`:** `df + h f = e (x₀ a + x₁ c)`. -/
theorem deriv_add_diag {a b c d a₁ b₁ c₁ d₁ : R} (h : a * d - b * c = 1) (h₁ : a₁ * d + a * d₁ - (b₁ * c + b * c₁) = 0) (x₀ x₁ : R) :
    (x₀ * b₁ + x₁ * d₁) + (d * a₁ - b * c₁) * (x₀ * b + x₁ * d) = (d * b₁ - b * d₁) * (x₀ * a + x₁ * c) := by
  linear_combination (x₀ * b + x₁ * d) * h₁ - (x₀ * b₁ + x₁ * d₁) * h

end QOU.Core.SlTwoColumnSymbol
