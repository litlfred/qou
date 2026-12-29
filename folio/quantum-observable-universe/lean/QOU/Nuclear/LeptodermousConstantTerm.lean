/-
Copyright (c) 2026 Carl Leitner. All rights reserved.
Released under CC BY 4.0.

# The constant term of a cubic count, written in powers of `A^{1/3}`

A cell count on a dilated lattice shape is, for large dilation, a cubic polynomial in the
dilation. After the shift that removes the quadratic term, the site count reads
`A = a₃ τ³ + p τ + r`. Inverting for `τ` in powers of `s = A^{1/3}` and substituting into a
second cubic `E = e₃ τ³ + f₂ τ² + f₁ τ + f₀` gives the leptodermous expansion of `E` in
`s`. This file proves the two algebraic identities behind that expansion, with exact
remainders: the inversion, and the constant (`s⁰`) coefficient
`C = f₀ − e₃ r / a₃ − 2 f₂ p / (3 a₃)`.

Pure algebra over a field; no measured value enters. Used by the target-5 step-4 audit
(`docs/audits/2026-12-29-light-heavy-one-binding-model.md`).
-/
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

namespace QOU.Nuclear.Leptodermous

variable {K : Type*} [Field K] [CharZero K]

/-- The inverse series `τ(s)` truncated after the `s⁻²` term, where `a₃ α³ = 1`. -/
def tauSeries (α p r s : K) : K := α * s - p * α ^ 2 / (3 * s) - r * α / (3 * s ^ 2)

omit [CharZero K] in
lemma alpha_ne_zero {a₃ α : K} (ha : a₃ * α ^ 3 = 1) : α ≠ 0 := by
  rintro rfl; simp at ha

/-- The inversion: with `a₃ α³ = 1`, the truncated series reproduces `s³` up to terms of
order `s⁻²` and below (the `s¹`, `s⁰` and `s⁻¹` terms all vanish). -/
theorem cubic_inversion (a₃ p r α s : K) (ha : a₃ * α ^ 3 = 1) (hs : s ≠ 0) :
    a₃ * tauSeries α p r s ^ 3 + p * tauSeries α p r s + r - s ^ 3
      = α * p * r / (3 * s ^ 2) + (r ^ 2 / 3 - α ^ 3 * p ^ 3 / 27) / s ^ 3
        - α ^ 2 * p ^ 2 * r / (9 * s ^ 4) - α * p * r ^ 2 / (9 * s ^ 5)
        - r ^ 3 / (27 * s ^ 6) := by
  have hα := alpha_ne_zero ha
  have h3 : a₃ = 1 / α ^ 3 := by field_simp; linear_combination ha
  subst h3
  unfold tauSeries
  field_simp
  ring

/-- The constant term: `E(τ(s))` equals its `s³, s², s¹` terms plus the constant
`f₀ − e₃ r α³ − 2 f₂ p α³ / 3` (that is `f₀ − e₃ r / a₃ − 2 f₂ p / (3 a₃)`) plus terms of
order `s⁻¹` and below. -/
theorem cubic_constant_term (p r α s e₃ f₂ f₁ f₀ : K) (hs : s ≠ 0) :
    let τ := tauSeries α p r s
    e₃ * τ ^ 3 + f₂ * τ ^ 2 + f₁ * τ + f₀
      = e₃ * α ^ 3 * s ^ 3 + f₂ * α ^ 2 * s ^ 2 + (f₁ * α - e₃ * p * α ^ 4) * s
        + (f₀ - e₃ * r * α ^ 3 - 2 * f₂ * p * α ^ 3 / 3)
        + (α ^ 5 * e₃ * p ^ 2 / 3 - α ^ 2 * f₁ * p / 3 - 2 * α ^ 2 * f₂ * r / 3) / s
        + (2 * α ^ 4 * e₃ * p * r / 3 + α ^ 4 * f₂ * p ^ 2 / 9 - α * f₁ * r / 3) / s ^ 2
        + (-α ^ 6 * e₃ * p ^ 3 / 27 + α ^ 3 * e₃ * r ^ 2 / 3 + 2 * α ^ 3 * f₂ * p * r / 9) / s ^ 3
        + (-α ^ 5 * e₃ * p ^ 2 * r / 9 + α ^ 2 * f₂ * r ^ 2 / 9) / s ^ 4
        - α ^ 4 * e₃ * p * r ^ 2 / (9 * s ^ 5) - α ^ 3 * e₃ * r ^ 3 / (27 * s ^ 6) := by
  intro τ
  unfold τ tauSeries
  field_simp
  ring

/-- Written with `a₃`: the constant coefficient is `f₀ − e₃ r / a₃ − 2 f₂ p / (3 a₃)`. -/
theorem constant_coeff_eq (a₃ p r α e₃ f₂ f₀ : K) (ha : a₃ * α ^ 3 = 1) :
    f₀ - e₃ * r * α ^ 3 - 2 * f₂ * p * α ^ 3 / 3 = f₀ - e₃ * r / a₃ - 2 * f₂ * p / (3 * a₃) := by
  have hα := alpha_ne_zero ha
  have h3 : a₃ = 1 / α ^ 3 := by field_simp; linear_combination ha
  subst h3
  field_simp

end QOU.Nuclear.Leptodermous
