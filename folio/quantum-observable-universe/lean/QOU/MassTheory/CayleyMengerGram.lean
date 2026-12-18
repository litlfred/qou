/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Tactic

/-!
# The bordered Gram (Cayley–Menger) determinant of a Euclidean simplex, n = 1 and n = 2

Source: Y. U. Taylor and C. T. Woodward, *6j symbols for U_q(sl₂) and non-Euclidean
tetrahedra*, Selecta Math. 11 (2005), Proposition 2.4.1, p. 11
(https://arxiv.org/abs/math/0305113). Only the statement is used here; the source is not
reproduced.

Proved over any commutative ring in which `2` is invertible (`⅟2` for `1/2`), directly on
`Fin 3 → Fin 3 → K` and `Fin 4 → Fin 4 → K` arrays (free of `Matrix`). No `sorry`, no axiom.
-/

set_option autoImplicit false

namespace QOU.MassTheory.CayleyMengerGram

variable {K : Type*} [CommRing K] [Invertible (2 : K)]

/-- Polynomial determinant of a `3 × 3` kernel `Fin 3 → Fin 3 → K`. -/
def det3 (M : Fin 3 → Fin 3 → K) : K :=
  M 0 0 * (M 1 1 * M 2 2 - M 1 2 * M 2 1) -
  M 0 1 * (M 1 0 * M 2 2 - M 1 2 * M 2 0) +
  M 0 2 * (M 1 0 * M 2 1 - M 1 1 * M 2 0)

/-- Extract rows `1, 2, 3` and three selected columns `(c0, c1, c2)` of a `4 × 4` kernel. -/
def sub3 (M : Fin 4 → Fin 4 → K) (c0 c1 c2 : Fin 4) : Fin 3 → Fin 3 → K
  | 0, 0 => M 1 c0 | 0, 1 => M 1 c1 | 0, 2 => M 1 c2
  | 1, 0 => M 2 c0 | 1, 1 => M 2 c1 | 1, 2 => M 2 c2
  | 2, 0 => M 3 c0 | 2, 1 => M 3 c1 | 2, 2 => M 3 c2

/-- Polynomial determinant of a `4 × 4` kernel `Fin 4 → Fin 4 → K` by first-row cofactor expansion. -/
def det4 (M : Fin 4 → Fin 4 → K) : K :=
  M 0 0 * det3 (sub3 M 1 2 3) -
  M 0 1 * det3 (sub3 M 0 2 3) +
  M 0 2 * det3 (sub3 M 0 1 3) -
  M 0 3 * det3 (sub3 M 0 1 2)

/-- The bordered Gram operator `G₀(l)` of a segment with length `l₁₂` (`n = 1`). -/
def gram0Segment (l12 : K) : Fin 3 → Fin 3 → K
  | 0, 0 => 0 | 0, 1 => 1 | 0, 2 => 1
  | 1, 0 => 1 | 1, 1 => 0 | 1, 2 => -l12 ^ 2 * ⅟2
  | 2, 0 => 1 | 2, 1 => -l12 ^ 2 * ⅟2 | 2, 2 => 0

/-- The bordered Gram operator `G₀(l)` of a triangle with side lengths `l₁₂, l₁₃, l₂₃` (`n = 2`). -/
def gram0Triangle (l12 l13 l23 : K) : Fin 4 → Fin 4 → K
  | 0, 0 => 0 | 0, 1 => 1 | 0, 2 => 1 | 0, 3 => 1
  | 1, 0 => 1 | 1, 1 => 0 | 1, 2 => -l12 ^ 2 * ⅟2 | 1, 3 => -l13 ^ 2 * ⅟2
  | 2, 0 => 1 | 2, 1 => -l12 ^ 2 * ⅟2 | 2, 2 => 0 | 2, 3 => -l23 ^ 2 * ⅟2
  | 3, 0 => 1 | 3, 1 => -l13 ^ 2 * ⅟2 | 3, 2 => -l23 ^ 2 * ⅟2 | 3, 3 => 0

/-- Taylor–Woodward, Prop. 2.4.1 (f), Euclidean case: `det G₀(l) = −l₁₂²` for `n = 1`. -/
theorem det_gram0Segment (l12 : K) : det3 (gram0Segment l12) = -l12 ^ 2 := by
  dsimp only [det3, gram0Segment]
  linear_combination (-l12 ^ 2) * mul_invOf_self (2 : K)

/-- Taylor–Woodward, Prop. 2.4.1 (g), Euclidean case: for `n = 2`,
`det G₀(l) = −4 s (s − l₁₂)(s − l₂₃)(s − l₁₃)` with `s` the semiperimeter. -/
theorem det_gram0Triangle (l12 l13 l23 : K) :
    det4 (gram0Triangle l12 l13 l23) =
      -4 * ((l12 + l13 + l23) * ⅟2) * ((l12 + l13 + l23) * ⅟2 - l12)
        * ((l12 + l13 + l23) * ⅟2 - l23) * ((l12 + l13 + l23) * ⅟2 - l13) := by
  dsimp only [det4, det3, sub3, gram0Triangle]
  set t : K := ⅟2
  linear_combination (t * (l12 + l13 + l23) * (2 * l12 ^ 3 * t ^ 2 - l12 ^ 3 * t
    + 6 * l12 ^ 2 * l13 * t ^ 2 - 3 * l12 ^ 2 * l13 * t + 6 * l12 ^ 2 * l23 * t ^ 2
    - 3 * l12 ^ 2 * l23 * t + 6 * l12 * l13 ^ 2 * t ^ 2 - 3 * l12 * l13 ^ 2 * t
    + 12 * l12 * l13 * l23 * t ^ 2 - 6 * l12 * l13 * l23 * t + 4 * l12 * l13 * l23
    + 6 * l12 * l23 ^ 2 * t ^ 2 - 3 * l12 * l23 ^ 2 * t + 2 * l13 ^ 3 * t ^ 2 - l13 ^ 3 * t
    + 6 * l13 ^ 2 * l23 * t ^ 2 - 3 * l13 ^ 2 * l23 * t + 6 * l13 * l23 ^ 2 * t ^ 2
    - 3 * l13 * l23 ^ 2 * t + 2 * l23 ^ 3 * t ^ 2 - l23 ^ 3 * t)) * mul_invOf_self (2 : K)

/-- Heron's formula from Prop. 2.4.1 (a) and (g): `−det G₀(l) / 4 = s (s − a)(s − b)(s − c)`. -/
theorem neg_det_gram0Triangle_div_four (l12 l13 l23 : K) :
    -det4 (gram0Triangle l12 l13 l23) * (⅟2 * ⅟2) =
      ((l12 + l13 + l23) * ⅟2) * ((l12 + l13 + l23) * ⅟2 - l12)
        * ((l12 + l13 + l23) * ⅟2 - l23) * ((l12 + l13 + l23) * ⅟2 - l13) := by
  rw [det_gram0Triangle]
  set t : K := ⅟2
  set s : K := (l12 + l13 + l23) * t
  linear_combination (s * (s - l12) * (s - l23) * (s - l13) * (2 * t + 1)) *
    mul_invOf_self (2 : K)

end QOU.MassTheory.CayleyMengerGram
