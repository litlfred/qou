/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.Tactic

/-!
# The bordered Gram (Cayley–Menger) matrix of a Euclidean simplex, n = 1 and n = 2

Source: Y. U. Taylor and C. T. Woodward, *6j symbols for U_q(sl₂) and non-Euclidean
tetrahedra*, Selecta Math. 11 (2005), Proposition 2.4.1, p. 11
(https://arxiv.org/abs/math/0305113). Only the statement is used here; the source is not
reproduced.

Human statement (semantic equivalent). For edge lengths `l_ab` the bordered matrix `G₀(l)`
has a first row and column `0, 1, …, 1` and entries `−l_ab²/2` elsewhere (zero diagonal).
* For a segment (`n = 1`): `det G₀ = −l₁₂²`. (Part (f), Euclidean case.)
* For a triangle (`n = 2`): `det G₀ = −4 s (s − l₁₂)(s − l₁₃)(s − l₂₃)` with semiperimeter
  `s = (l₁₂ + l₁₃ + l₂₃)/2`. (Part (g), Euclidean case.) With part (a), `(2! Area)² = −det G₀`,
  this is Heron's formula.

Both are polynomial identities, proved over any commutative ring in which `2` is invertible
(`⅟2` for `1/2`; over a field of characteristic zero this is the quotient form). The spherical
and hyperbolic cases of (f) and (g) use `sin` and `sinh` and belong in `QOU/Transcendental`;
they are not stated here. No `sorry`, no axiom, no empirical value.
-/

set_option autoImplicit false

namespace QOU.MassTheory.CayleyMengerGram

variable {K : Type*} [CommRing K] [Invertible (2 : K)]

/-- The bordered Gram matrix `G₀(l)` of a segment with length `l₁₂` (Taylor–Woodward (9), `n = 1`). -/
def gram0Segment (l12 : K) : Matrix (Fin 3) (Fin 3) K :=
  !![0, 1, 1;
     1, 0, -l12 ^ 2 * ⅟2;
     1, -l12 ^ 2 * ⅟2, 0]

/-- The bordered Gram matrix `G₀(l)` of a triangle with side lengths `l₁₂, l₁₃, l₂₃`
(Taylor–Woodward (9), `n = 2`). -/
def gram0Triangle (l12 l13 l23 : K) : Matrix (Fin 4) (Fin 4) K :=
  !![0, 1, 1, 1;
     1, 0, -l12 ^ 2 * ⅟2, -l13 ^ 2 * ⅟2;
     1, -l12 ^ 2 * ⅟2, 0, -l23 ^ 2 * ⅟2;
     1, -l13 ^ 2 * ⅟2, -l23 ^ 2 * ⅟2, 0]

/-- Taylor–Woodward, Prop. 2.4.1 (f), Euclidean case: `det G₀(l) = −l₁₂²` for `n = 1`.
Part of arxiv-math-0305113v3#proposition:2.4.1 (the Euclidean case of one part only), so it
carries no `Cited result:` link: the audit would read the link as the whole proposition. -/
theorem det_gram0Segment (l12 : K) : (gram0Segment l12).det = -l12 ^ 2 := by
  rw [Matrix.det_fin_three]
  simp only [gram0Segment, Matrix.of_apply, Matrix.cons_val', Matrix.cons_val_zero,
    Matrix.cons_val_one, Matrix.cons_val_two, Matrix.empty_val', Matrix.cons_val_fin_one,
    Matrix.head_cons, Matrix.tail_cons, Matrix.head_fin_const]
  linear_combination (-l12 ^ 2) * mul_invOf_self (2 : K)

/-- Taylor–Woodward, Prop. 2.4.1 (g), Euclidean case: for `n = 2`,
`det G₀(l) = −4 s (s − l₁₂)(s − l₂₃)(s − l₁₃)` with `s` the semiperimeter.
Part of arxiv-math-0305113v3#proposition:2.4.1 (the Euclidean case of one part only), so it
carries no `Cited result:` link: the audit would read the link as the whole proposition. -/
theorem det_gram0Triangle (l12 l13 l23 : K) :
    (gram0Triangle l12 l13 l23).det =
      -4 * ((l12 + l13 + l23) * ⅟2) * ((l12 + l13 + l23) * ⅟2 - l12)
        * ((l12 + l13 + l23) * ⅟2 - l23) * ((l12 + l13 + l23) * ⅟2 - l13) := by
  rw [gram0Triangle, Matrix.det_succ_row_zero]
  simp only [Fin.sum_univ_four, Matrix.det_fin_three, Matrix.submatrix_apply]
  have h1 : (Fin.succAbove (0 : Fin 4) 0) = 1 := by decide
  have h2 : (Fin.succAbove (0 : Fin 4) 1) = 2 := by decide
  have h3 : (Fin.succAbove (0 : Fin 4) 2) = 3 := by decide
  have h4 : (Fin.succAbove (1 : Fin 4) 0) = 0 := by decide
  have h5 : (Fin.succAbove (1 : Fin 4) 1) = 2 := by decide
  have h6 : (Fin.succAbove (1 : Fin 4) 2) = 3 := by decide
  have h7 : (Fin.succAbove (2 : Fin 4) 0) = 0 := by decide
  have h8 : (Fin.succAbove (2 : Fin 4) 1) = 1 := by decide
  have h9 : (Fin.succAbove (2 : Fin 4) 2) = 3 := by decide
  have h10 : (Fin.succAbove (3 : Fin 4) 0) = 0 := by decide
  have h11 : (Fin.succAbove (3 : Fin 4) 1) = 1 := by decide
  have h12 : (Fin.succAbove (3 : Fin 4) 2) = 2 := by decide
  simp [h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12]
  set t : K := ⅟2
  linear_combination (t * (l12 + l13 + l23) * (2 * l12 ^ 3 * t ^ 2 - l12 ^ 3 * t
    + 6 * l12 ^ 2 * l13 * t ^ 2 - 3 * l12 ^ 2 * l13 * t + 6 * l12 ^ 2 * l23 * t ^ 2
    - 3 * l12 ^ 2 * l23 * t + 6 * l12 * l13 ^ 2 * t ^ 2 - 3 * l12 * l13 ^ 2 * t
    + 12 * l12 * l13 * l23 * t ^ 2 - 6 * l12 * l13 * l23 * t + 4 * l12 * l13 * l23
    + 6 * l12 * l23 ^ 2 * t ^ 2 - 3 * l12 * l23 ^ 2 * t + 2 * l13 ^ 3 * t ^ 2 - l13 ^ 3 * t
    + 6 * l13 ^ 2 * l23 * t ^ 2 - 3 * l13 ^ 2 * l23 * t + 6 * l13 * l23 ^ 2 * t ^ 2
    - 3 * l13 * l23 ^ 2 * t + 2 * l23 ^ 3 * t ^ 2 - l23 ^ 3 * t)) * mul_invOf_self (2 : K)

/-- Heron's formula from Prop. 2.4.1 (a) and (g): `−det G₀(l) / 4` is the product
`s (s − a)(s − b)(s − c)`, the square of the area of the triangle when it exists. -/
theorem neg_det_gram0Triangle_div_four (l12 l13 l23 : K) :
    -(gram0Triangle l12 l13 l23).det * (⅟2 * ⅟2) =
      ((l12 + l13 + l23) * ⅟2) * ((l12 + l13 + l23) * ⅟2 - l12)
        * ((l12 + l13 + l23) * ⅟2 - l23) * ((l12 + l13 + l23) * ⅟2 - l13) := by
  rw [det_gram0Triangle]
  set t : K := ⅟2
  set s : K := (l12 + l13 + l23) * t
  linear_combination (s * (s - l12) * (s - l23) * (s - l13) * (2 * t + 1)) *
    mul_invOf_self (2 : K)

end QOU.MassTheory.CayleyMengerGram
