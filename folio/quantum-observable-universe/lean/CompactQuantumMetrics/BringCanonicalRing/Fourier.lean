import CompactQuantumMetrics.BringCanonicalRing.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.FinCases

/-!
# Fourier coordinates on Bring's curve

Let `ζ` satisfy `1 + ζ + ζ² + ζ³ + ζ⁴ = 0`. In the coordinates `a, b, c, d` with
`x_j = a ζ^j - b ζ^(2j) + c ζ^(3j) + d ζ^(4j)` the first three elementary symmetric functions of
the five `x_j` are `0`, `-5 (ad - bc)` and `5 (a²c + ab² + c²d - bd²)`. So the quadric of the
canonical model is the determinant quadric. The identities hold in every commutative ring.
-/

namespace QOU.BringCanonicalRing

variable {B : Type*} [CommRing B]

/-- The cubic of Bring's curve in Fourier coordinates. -/
def fourierCubic (a b c d : B) : B := a ^ 2 * c + a * b ^ 2 + c ^ 2 * d - b * d ^ 2

/-- The five coordinates in terms of the Fourier coordinates. -/
def ofFourier (ζ a b c d : B) : Fin 5 → B :=
  ![a - b + c + d,
    a * ζ - b * ζ ^ 2 + c * ζ ^ 3 + d * ζ ^ 4,
    a * ζ ^ 2 - b * ζ ^ 4 + c * ζ + d * ζ ^ 3,
    a * ζ ^ 3 - b * ζ + c * ζ ^ 4 + d * ζ ^ 2,
    a * ζ ^ 4 - b * ζ ^ 3 + c * ζ ^ 2 + d * ζ]

theorem ofFourier_one {ζ : B} (hζ : 1 + ζ + ζ ^ 2 + ζ ^ 3 + ζ ^ 4 = 0) (a b c d : B)
    (x : Fin 5 → B) (hx : x = ofFourier ζ a b c d) :
    x 0 + x 1 + x 2 + x 3 + x 4 = 0 := by
  subst hx
  simp only [ofFourier, Matrix.cons_val]
  linear_combination (a - b + c + d) * hζ

theorem ofFourier_two {ζ : B} (hζ : 1 + ζ + ζ ^ 2 + ζ ^ 3 + ζ ^ 4 = 0) (a b c d : B)
    (x : Fin 5 → B) (hx : x = ofFourier ζ a b c d) :
    x 0 * x 1 + x 0 * x 2 + x 0 * x 3 + x 0 * x 4 + x 1 * x 2 + x 1 * x 3 + x 1 * x 4 +
      x 2 * x 3 + x 2 * x 4 + x 3 * x 4 = -5 * (a * d - b * c) := by
  subst hx
  simp only [ofFourier, Matrix.cons_val]
  linear_combination (5 * a * d - 5 * b * c + ζ ^ 4 * (-a * b + a * c + a * d - b * c - b * d +
  c * d) + ζ ^ 3 * (a ^ 2 + a * d + b ^ 2 - b * c + c ^ 2
    + d ^ 2) + ζ ^ 2 * (-a * b + a * c + a * d - b * c - b * d + c * d) + ζ * (a ^ 2 - 2 * a *
    b + 2 * a * c - 3 * a * d + b ^ 2 +
    3 * b * c - 2 * b * d + c ^ 2 + 2 * c * d + d ^ 2)) * hζ

theorem ofFourier_three {ζ : B} (hζ : 1 + ζ + ζ ^ 2 + ζ ^ 3 + ζ ^ 4 = 0) (a b c d : B)
    (x : Fin 5 → B) (hx : x = ofFourier ζ a b c d) :
    x 0 * x 1 * x 2 + x 0 * x 1 * x 3 + x 0 * x 1 * x 4 + x 0 * x 2 * x 3 +
      x 0 * x 2 * x 4 + x 0 * x 3 * x 4 + x 1 * x 2 * x 3 + x 1 * x 2 * x 4 + x 1 * x 3 * x 4 +
      x 2 * x 3 * x 4 = 5 * fourierCubic a b c d := by
  subst hx
  simp only [ofFourier, Matrix.cons_val, fourierCubic]
  linear_combination (-5 * a ^ 2 * c - 5 * a * b ^ 2 + 5 * b * d ^ 2 - 5 * c ^ 2 * d + ζ ^ 8 *
  (-a * b * c - a * b * d + a * c * d - b * c * d) + ζ ^ 7 * (-a ^ 2 * b
    + a ^ 2 * d + a * c ^ 2 + a * d ^ 2 + b ^ 2 * c + b ^ 2 * d - b * c ^ 2 + c * d ^ 2) + ζ ^
    6 * (a ^ 2 * b + 2 * a ^ 2 * c + a ^ 2 * d +
    2 * a * b ^ 2 - a * b * c - a * b * d - a * c ^ 2 + a * c * d + a * d ^ 2 + b ^ 2 * c - b ^
    2 * d - b * c ^ 2 - b * c * d - 2 * b * d ^ 2 +
    2 * c ^ 2 * d - c * d ^ 2) + ζ ^ 5 * (a ^ 3 - 2 * a ^ 2 * b - a ^ 2 * d - 2 * a * b * c - 2
    * a * b * d + 2 * a * c ^ 2 + 2 * a * c * d -
    a * d ^ 2 - b ^ 3 - b ^ 2 * c + 2 * b ^ 2 * d + b * c ^ 2 - 2 * b * c * d + c ^ 3 + 2 * c *
    d ^ 2 + d ^ 3) + ζ ^ 4 * (-2 * a ^ 2 * b +
    a ^ 2 * c + 2 * a ^ 2 * d + a * b ^ 2 - 3 * a * b * c - 3 * a * b * d + 2 * a * c ^ 2 + 3 *
    a * c * d + 2 * a * d ^ 2 + 2 * b ^ 2 * c +
    2 * b ^ 2 * d - 2 * b * c ^ 2 - 3 * b * c * d - b * d ^ 2 + c ^ 2 * d + 2 * c * d ^ 2) + ζ
    ^ 3 * (a ^ 3 - a ^ 2 * b + a ^ 2 * c + 2 * a ^ 2 * d
    + a * b ^ 2 - 2 * a * b * c - 2 * a * b * d + a * c ^ 2 + 2 * a * c * d + 2 * a * d ^ 2 - b
    ^ 3 + 2 * b ^ 2 * c + b ^ 2 * d - 2 * b * c ^ 2 -
    2 * b * c * d - b * d ^ 2 + c ^ 3 + c ^ 2 * d + c * d ^ 2 + d ^ 3) + ζ ^ 2 * (-a ^ 2 * b +
    a ^ 2 * c + a ^ 2 * d + a * b ^ 2 - 3 * a * b * c
    - 3 * a * b * d + a * c ^ 2 + 3 * a * c * d + a * d ^ 2 + b ^ 2 * c + b ^ 2 * d - b * c ^ 2
    - 3 * b * c * d - b * d ^ 2 + c ^ 2 * d +
    c * d ^ 2) + ζ * (5 * a ^ 2 * c + 5 * a * b ^ 2 - 5 * b * d ^ 2 + 5 * c ^ 2 * d)) * hζ

/-- Five times the Fourier coordinates in terms of the five coordinates. -/
def toFourier (ζ : B) (x : Fin 5 → B) : Fin 4 → B :=
  ![x 0 + x 1 * ζ ^ 4 + x 2 * ζ ^ 3 + x 3 * ζ ^ 2 + x 4 * ζ,
    -x 0 - x 1 * ζ ^ 3 - x 2 * ζ - x 3 * ζ ^ 4 - x 4 * ζ ^ 2,
    x 0 + x 1 * ζ ^ 2 + x 2 * ζ ^ 4 + x 3 * ζ + x 4 * ζ ^ 3,
    x 0 + x 1 * ζ + x 2 * ζ ^ 2 + x 3 * ζ ^ 3 + x 4 * ζ ^ 4]

theorem toFourier_ofFourier {ζ : B} (hζ : 1 + ζ + ζ ^ 2 + ζ ^ 3 + ζ ^ 4 = 0) (a b c d : B) :
    toFourier ζ (ofFourier ζ a b c d) = ![5 * a, 5 * b, 5 * c, 5 * d] := by
  funext i
  fin_cases i
  · change toFourier ζ (ofFourier ζ a b c d) 0 = 5 * a
    simp only [toFourier, ofFourier, Matrix.cons_val]
    linear_combination (-4 * a - b + c + d * ζ ^ 4 + d * ζ ^ 2 + d + ζ ^ 3 * (-b + c - d) + ζ *
    (4 * a + b - c - d)) * hζ
  · change toFourier ζ (ofFourier ζ a b c d) 1 = 5 * b
    simp only [toFourier, ofFourier, Matrix.cons_val]
    linear_combination (-a - 4 * b - c * ζ ^ 4 - c * ζ ^ 2 - c - d + ζ ^ 3 * (-a + c - d) + ζ *
    (a + 4 * b + c + d)) * hζ
  · change toFourier ζ (ofFourier ζ a b c d) 2 = 5 * c
    simp only [toFourier, ofFourier, Matrix.cons_val]
    linear_combination (a - b * ζ ^ 4 - b * ζ ^ 2 - b - 4 * c + d + ζ ^ 3 * (a + b + d) + ζ *
    (-a + b + 4 * c - d)) * hζ
  · change toFourier ζ (ofFourier ζ a b c d) 3 = 5 * d
    simp only [toFourier, ofFourier, Matrix.cons_val]
    linear_combination (a * ζ ^ 4 + a * ζ ^ 2 + a - b + c - 4 * d + ζ ^ 3 * (-a - b + c) + ζ *
    (-a + b - c + 4 * d)) * hζ

theorem ofFourier_toFourier {ζ : B} (hζ : 1 + ζ + ζ ^ 2 + ζ ^ 3 + ζ ^ 4 = 0) {x : Fin 5 → B}
    (h1 : x 0 + x 1 + x 2 + x 3 + x 4 = 0) (j : Fin 5) :
    ofFourier ζ (toFourier ζ x 0) (toFourier ζ x 1) (toFourier ζ x 2) (toFourier ζ x 3) j =
      5 * x j := by
  fin_cases j
  · change ofFourier ζ _ _ _ _ 0 = 5 * x 0
    simp only [toFourier, ofFourier, Matrix.cons_val]
    linear_combination (x 1 + x 2 + x 3 + x 4) * hζ - h1
  · change ofFourier ζ _ _ _ _ 1 = 5 * x 1
    simp only [toFourier, ofFourier, Matrix.cons_val]
    linear_combination (x 0 - 4 * x 1 + x 2 + x 3 + x 4 * ζ ^ 4 + x 4 * ζ ^ 2 + x 4 + ζ ^ 3 *
    (x 2 + x 3 - x 4) + ζ * (4 * x 1 - x 2 -
      x 3 - x 4)) * hζ - h1
  · change ofFourier ζ _ _ _ _ 2 = 5 * x 2
    simp only [toFourier, ofFourier, Matrix.cons_val]
    linear_combination (x 0 + x 1 - 4 * x 2 + x 3 * ζ ^ 4 + x 3 * ζ ^ 2 + x 3 + x 4 + ζ ^ 3 *
    (x 1 - x 3 + x 4) + ζ * (-x 1 + 4 * x 2
      - x 3 - x 4)) * hζ - h1
  · change ofFourier ζ _ _ _ _ 3 = 5 * x 3
    simp only [toFourier, ofFourier, Matrix.cons_val]
    linear_combination (x 0 + x 1 + x 2 * ζ ^ 4 + x 2 * ζ ^ 2 + x 2 - 4 * x 3 + x 4 + ζ ^ 3 *
    (x 1 - x 2 + x 4) + ζ * (-x 1 - x 2 +
      4 * x 3 - x 4)) * hζ - h1
  · change ofFourier ζ _ _ _ _ 4 = 5 * x 4
    simp only [toFourier, ofFourier, Matrix.cons_val]
    linear_combination (x 0 + x 1 * ζ ^ 4 + x 1 * ζ ^ 2 + x 1 + x 2 + x 3 - 4 * x 4 + ζ ^ 3 *
    (-x 1 + x 2 + x 3) + ζ * (-x 1 - x 2 -
      x 3 + 4 * x 4)) * hζ - h1

end QOU.BringCanonicalRing
