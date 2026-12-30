/-
Copyright (c) 2026 Carl Leitner. All rights reserved.
Released under CC BY 4.0.

# The constant term of a cubic count, written in powers of `A^{1/3}`

A cell count on a dilated lattice shape is, for large dilation, a cubic polynomial in the
dilation. After the shift that removes the quadratic term the site count reads
`A = a₃ τ³ + p τ + r`. Put `s = A^{1/3}` and `a₃ α³ = 1`; the inverse series truncated after
the `s⁻²` term is `τ = u / (3 s²)` with `u = α (3 s³ − p α s − r)`. Substituting it into a
second cubic `E = e₃ τ³ + f₂ τ² + f₁ τ + f₀` gives the leptodermous expansion of `E` in `s`,
whose constant (`s⁰`) coefficient is `f₀ − e₃ r α³ − 2 f₂ p α³ / 3`, that is
`f₀ − e₃ r / a₃ − 2 f₂ p / (3 a₃)`.

The identities are stated ring-first: every denominator is cleared (by `3 s²`, `27 s⁶`,
`3 a₃`), so they hold in any commutative ring. Pure algebra; no measured value enters. Used
by the target-5 audit `docs/audits/2026-12-29-light-heavy-one-binding-model.md`.
-/
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

namespace QOU.Nuclear.Leptodermous

variable {R : Type*} [CommRing R]

/-- `3 s² τ` for the truncated inverse series: `u = α (3 s³ − p α s − r)`. -/
def uSeries (α p r s : R) : R := α * (3 * s ^ 3 - p * α * s - r)

/-- The inversion, denominators cleared by `27 s⁶`: with `a₃ α³ = 1`, the truncated series
reproduces `s³` and the error has no `s⁹ … s⁵` terms, i.e. it is `O(s⁻²)` after division. -/
theorem cubic_inversion (a₃ p r α s : R) (ha : a₃ * α ^ 3 = 1) :
    a₃ * uSeries α p r s ^ 3 + 9 * p * uSeries α p r s * s ^ 4 + 27 * r * s ^ 6 - 27 * s ^ 9
      = 9 * α * p * r * s ^ 4 + (9 * r ^ 2 - α ^ 3 * p ^ 3) * s ^ 3
        - 3 * α ^ 2 * p ^ 2 * r * s ^ 2 - 3 * α * p * r ^ 2 * s - r ^ 3 := by
  unfold uSeries
  linear_combination (3 * s ^ 3 - p * α * s - r) ^ 3 * ha

/-- The constant term, denominators cleared by `27 s⁶`: `27 s⁶ E(τ)` equals `27 s⁶` times
`e₃ α³ s³ + f₂ α² s² + (f₁ α − e₃ p α⁴) s + C` plus terms of order `s⁵` and below, where
`3 C = 3 f₀ − 3 e₃ r α³ − 2 f₂ p α³`. -/
theorem cubic_constant_term (p r α s e₃ f₂ f₁ f₀ : R) :
    let u := uSeries α p r s
    e₃ * u ^ 3 + 3 * f₂ * u ^ 2 * s ^ 2 + 9 * f₁ * u * s ^ 4 + 27 * f₀ * s ^ 6
      = 27 * e₃ * α ^ 3 * s ^ 9 + 27 * f₂ * α ^ 2 * s ^ 8 + 27 * (f₁ * α - e₃ * p * α ^ 4) * s ^ 7
        + 9 * (3 * f₀ - 3 * e₃ * r * α ^ 3 - 2 * f₂ * p * α ^ 3) * s ^ 6
        + 9 * (α ^ 5 * e₃ * p ^ 2 - α ^ 2 * f₁ * p - 2 * α ^ 2 * f₂ * r) * s ^ 5
        + 3 * (6 * α ^ 4 * e₃ * p * r + α ^ 4 * f₂ * p ^ 2 - 3 * α * f₁ * r) * s ^ 4
        + (-α ^ 6 * e₃ * p ^ 3 + 9 * α ^ 3 * e₃ * r ^ 2 + 6 * α ^ 3 * f₂ * p * r) * s ^ 3
        + 3 * (-α ^ 5 * e₃ * p ^ 2 * r + α ^ 2 * f₂ * r ^ 2) * s ^ 2
        - 3 * α ^ 4 * e₃ * p * r ^ 2 * s - α ^ 3 * e₃ * r ^ 3 := by
  intro u
  unfold u uSeries
  ring

/-- Written with `a₃`: `a₃ (3 f₀ − 3 e₃ r α³ − 2 f₂ p α³) = 3 a₃ f₀ − 3 e₃ r − 2 f₂ p`, i.e. the
constant coefficient is `f₀ − e₃ r / a₃ − 2 f₂ p / (3 a₃)`. -/
theorem constant_coeff_eq (a₃ p r α e₃ f₂ f₀ : R) (ha : a₃ * α ^ 3 = 1) :
    a₃ * (3 * f₀ - 3 * e₃ * r * α ^ 3 - 2 * f₂ * p * α ^ 3) = 3 * a₃ * f₀ - 3 * e₃ * r - 2 * f₂ * p := by
  linear_combination (-3 * e₃ * r - 2 * f₂ * p) * ha

end QOU.Nuclear.Leptodermous
