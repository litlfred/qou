import Mathlib.Tactic

/-!
# Algebra behind "Form B and Form C of `α_EM` cannot both hold" (generic ring)

Moved here from `QOU.Transcendental.StandardModel.AlphaEmFormBFormCExclusive` by the
per-theorem strangler (issue #12311). Nothing here names `ℝ`, `π`, `Li₃` or a sum, and no
division: the common left side `1/α` is an arbitrary element `u`, the tree and zero-mode part
is a symbol `A`, the one-loop factor `H`, the period `p`.

* `coeff_unique`: two fixed-point equations with the same left side, tree/zero-mode part and
  loop factor but two-loop coefficients `c₁`, `c₂` force `c₁ = c₂` when `α ≠ 0`.
* `zero_ne_mul_pos`: over an ordered ring a zero coefficient is not a product of two positives.
* `period_eq_two`: if the one-loop factor at `q = 1` satisfies `H · 8p = 2` (that is `H = 1/(4p)`)
  and `H · 2p² = 1` (that is `H = 1/(2p²)`), then `p = 2`.

-- Ref: [leitner2026] Fine-structure constant, Form B / Form C (open).
-/

namespace QOU.Core.AlphaEmFormBFormCAlgebra

/-- Two fixed-point equations differing only in the `α²` coefficient have equal coefficients. -/
theorem coeff_unique {F : Type*} [CommRing F] [IsDomain F] {u A H cl c₁ c₂ α : F} (hα : α ≠ 0)
    (h₁ : u = A + α * H * (1 - cl * α) + c₁ * α ^ 2)
    (h₂ : u = A + α * H * (1 - cl * α) + c₂ * α ^ 2) : c₁ = c₂ := by
  have h : (c₁ - c₂) * α ^ 2 = 0 := by linear_combination h₂ - h₁
  have := (mul_eq_zero.mp h).resolve_right (pow_ne_zero 2 hα)
  exact sub_eq_zero.mp this

/-- A zero coefficient is not a product of two positive elements. -/
theorem zero_ne_mul_pos {F : Type*} [CommRing F] [LinearOrder F] [IsStrictOrderedRing F]
    {x y : F} (hx : 0 < x) (hy : 0 < y) : (0 : F) ≠ x * y :=
  (mul_pos hx hy).ne

/-- If `H · 8p = 2` and `H · 2p² = 1` then `p = 2`. -/
theorem period_eq_two {F : Type*} [CommRing F] [IsDomain F] [CharZero F] {H p : F}
    (h₁ : H * (8 * p) = 2) (h₂ : H * (2 * p ^ 2) = 1) : p = 2 := by
  have h : 2 * (p - 2) = 0 := by linear_combination 4 * h₂ - p * h₁
  have := (mul_eq_zero.mp h).resolve_left two_ne_zero
  exact sub_eq_zero.mp this

end QOU.Core.AlphaEmFormBFormCAlgebra
