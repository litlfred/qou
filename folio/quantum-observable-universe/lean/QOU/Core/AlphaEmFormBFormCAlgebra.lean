import Mathlib.Tactic
import QOU.MassTheory.BringSchwingerNormalizationDerivation

/-!
# Algebra behind "Form B and Form C of `α_EM` cannot both hold" (generic field)

Moved here from `QOU.Transcendental.StandardModel.AlphaEmFormBFormCExclusive` by the
per-theorem strangler (issue #12311). Nothing here names `ℝ`, `π`, `Li₃` or a sum: the
period is a symbol `p`, the tree and zero-mode part is a symbol `A`, the one-loop factor `H`.

* `coeff_unique`: two fixed-point equations with the same tree/zero-mode part, the same loop
  factor and the same `α ≠ 0`, but two-loop coefficients `c₁`, `c₂`, force `c₁ = c₂`.
* `zero_ne_loop_coeff`: over an ordered field a zero coefficient is not `H · (Δ / (p · b))` when
  `H`, `Δ`, `p`, `b` are all positive.
* `habiroNormP_one`: at `q = 1` the one-loop factor is `1/(4p)`.
* `habiroNormP_one_eq_inv_two_sq_iff`: `1/(4p) = 1/(2p²)` holds exactly when `p = 2`.

-- Ref: [leitner2026] Fine-structure constant, Form B / Form C (open).
-/

namespace QOU.Core.AlphaEmFormBFormCAlgebra

open QOU.Archimedean.BringSchwingerNormalizationDerivation (habiroNormP)

section Field

variable {F : Type*} [Field F]

/-- Two fixed-point equations differing only in the `α²` coefficient have equal coefficients. -/
theorem coeff_unique {A H cl c₁ c₂ α : F} (hα : α ≠ 0)
    (h₁ : 1 / α = A + α * H * (1 - cl * α) + c₁ * α ^ 2)
    (h₂ : 1 / α = A + α * H * (1 - cl * α) + c₂ * α ^ 2) : c₁ = c₂ := by
  have h : (c₁ - c₂) * α ^ 2 = 0 := by linear_combination h₂ - h₁
  have hα2 : α ^ 2 ≠ 0 := pow_ne_zero 2 hα
  have := (mul_eq_zero.mp h).resolve_right hα2
  exact sub_eq_zero.mp this

/-- At `q = 1` the one-loop factor is `1/(4p)`. -/
theorem habiroNormP_one {p : F} [CharZero F] (hp : p ≠ 0) : habiroNormP p (1 : F) = 1 / (4 * p) := by
  unfold habiroNormP
  have h2 : (2 : F) ≠ 0 := two_ne_zero
  field_simp
  norm_num

/-- `1/(4p) = 1/(2p²)` exactly when `p = 2`. -/
theorem inv_four_mul_eq_inv_two_sq_iff {p : F} [CharZero F] (hp : p ≠ 0) :
    1 / (4 * p) = 1 / (2 * p ^ 2) ↔ p = 2 := by
  have h2 : (2 : F) ≠ 0 := two_ne_zero
  have h4 : (4 : F) ≠ 0 := by norm_num
  rw [div_eq_div_iff (mul_ne_zero h4 hp) (mul_ne_zero h2 (pow_ne_zero 2 hp))]
  constructor
  · intro h
    have : 2 * p * (p - 2) = 0 := by linear_combination h
    have h2p : 2 * p ≠ 0 := mul_ne_zero h2 hp
    have := (mul_eq_zero.mp this).resolve_left h2p
    exact sub_eq_zero.mp this
  · intro h
    subst h
    norm_num

end Field

section Ordered

variable {F : Type*} [Field F] [LinearOrder F] [IsStrictOrderedRing F]

/-- A zero coefficient is not `H · (Δ / (p · b))` for positive `H`, `Δ`, `p`, `b`. -/
theorem zero_ne_loop_coeff {H Δ p b : F} (hH : 0 < H) (hΔ : 0 < Δ) (hp : 0 < p) (hb : 0 < b) :
    (0 : F) ≠ H * (Δ / (p * b)) := by
  have : 0 < H * (Δ / (p * b)) := by positivity
  exact this.ne

end Ordered

end QOU.Core.AlphaEmFormBFormCAlgebra
