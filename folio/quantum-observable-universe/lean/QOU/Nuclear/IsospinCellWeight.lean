import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Algebra.Ring.Regular
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Data.Fintype.Powerset
import Mathlib.Data.Fintype.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
# The isospin energy of one braid word does not give the cell weights

Bean `qou-a8bo`, issue #12801. The binding model gives an edge the weight `b`, a triangle `b ρ` and a
tetrahedron `b ρ²`, so that three nucleons that all touch release `3 b + b ρ` and four release
`6 b + 4 b ρ + b ρ²`. Here these weights are compared with the energy of one braid word of total isospin
`T`, `f(2T) = q^(2T+1) + q^(-2T-1) - q - q⁻¹`, with a plain part `u` for each touching pair.

With `d = q + q⁻¹`, one nucleon has the value `own d = (d + 1)(d - 2)`, isospin `0` has the value `0`, and
isospin `1` has the value `triplet d = d (d - 2)(d + 2)`.

* `four_eq_two_three`: four nucleons of isospin `0` release twice what three of isospin `1/2` release.
* `tetrahedron_eq`: whatever the pairs release, the tetrahedron's weight is then the sum of the six pairs
  minus twice what three nucleons release. If every pair counts the same, it is `-2` times the triangle's.
* `weights_excluded`: so the weights `b`, `b ρ`, `b ρ²` give `ρ = -2`, and `ρ² = [2][3]/[4]` excludes this
  whenever `3 d² ≠ 7`. For real `q > 0` it is always excluded (`weights_excluded_of_two_le`).
* `triangle_eq`: twice the triangle's weight is `(d - 2)² (3 d + 4)`, if a pair in a word of isospin `1/2`
  is half in isospin `0` and half in isospin `1`. It vanishes to second order at `d = 2`, that is `q = 1`.
* `chain_eq`: an open chain of three nucleons then has the weight of a bond plus that of a triangle, not
  the weight `0` that the model gives it.
* `opposite_pair`: when a set of nucleons is one word as soon as it is connected, a pair of opposite
  vertices of the octahedron enters the octahedron's weight with coefficient `-1`.
-/

set_option autoImplicit false

namespace QOU.Nuclear.IsospinCellWeight

section Ring

variable {R : Type*} [CommRing R]

/-- The value of one nucleon, isospin `1/2`. -/
def own (d : R) : R := (d + 1) * (d - 2)

/-- The value of one word of isospin `1`. -/
def triplet (d : R) : R := d * (d - 2) * (d + 2)

/-- The values in terms of `q`: `own` is `q² + q⁻² - q - q⁻¹` and `triplet` is `q³ + q⁻³ - q - q⁻¹`. -/
theorem values {q r : R} (h : q * r = 1) :
    own (q + r) = q ^ 2 + r ^ 2 - q - r ∧ triplet (q + r) = q ^ 3 + r ^ 3 - q - r := by
  unfold own triplet
  constructor
  · linear_combination 2 * h
  · linear_combination 3 * (q + r) * h

/-- Released by three touching nucleons of isospin `1/2`. -/
def three (d u : R) : R := 3 * own d - own d + 3 * u

/-- Released by four touching nucleons of isospin `0`. -/
def four (d u : R) : R := 4 * own d + 6 * u

theorem four_eq_two_three (d u : R) : four d u = 2 * three d u := by
  unfold four three; ring

/-- **The tetrahedron's weight.** `P` is the sum over the six pairs and `S` the sum of the four triangles'
weights. In a word of isospin `0` any three nucleons have isospin `1/2`, and each pair lies in two
triangles, so `4 E₃ = 2 P + S`. -/
theorem tetrahedron_eq {d u P S T : R} (h3 : 4 * three d u = 2 * P + S)
    (h4 : four d u = P + S + T) : T = P - 2 * three d u := by
  rw [four_eq_two_three] at h4
  linear_combination -h4 + h3

/-- If every pair releases `b` and a triangle has weight `t`, the tetrahedron has weight `-2 t`. -/
theorem tetrahedron_eq_neg {d u b t T : R} (h3 : three d u = 3 * b + t)
    (h4 : four d u = 6 * b + 4 * t + T) : T = -2 * t := by
  rw [four_eq_two_three] at h4
  linear_combination 2 * h3 - h4

/-- **The model's weights are excluded.** They would need `ρ = -2`, and `ρ² [4] = [2][3]`, that is
`ρ² (d² - 2) = d² - 1`, does not allow this unless `3 d² = 7`. -/
theorem weights_excluded [NoZeroDivisors R] {d u b ρ : R} (hb : b ≠ 0) (hρ : ρ ≠ 0)
    (hr : ρ ^ 2 * (d ^ 2 - 2) = d ^ 2 - 1) (hd : 3 * d ^ 2 ≠ 7)
    (h3 : three d u = 3 * b + b * ρ) (h4 : four d u = 6 * b + 4 * (b * ρ) + b * ρ ^ 2) : False := by
  have h := tetrahedron_eq_neg h3 h4
  have h2 : ρ = -2 := by
    apply mul_left_cancel₀ (mul_ne_zero hb hρ)
    linear_combination h
  apply hd
  rw [h2] at hr
  linear_combination hr

/-- **The triangle's weight.** `b` is the average of isospin `0` and isospin `1`. -/
theorem triangle_eq {d u b t : R} (hb : 2 * b = 2 * own d + (2 * own d - triplet d) + 2 * u)
    (h3 : three d u = 3 * b + t) : 2 * t = (d - 2) ^ 2 * (3 * d + 4) := by
  unfold three at h3
  unfold own triplet at *
  linear_combination -2 * h3 - 3 * hb

/-- **The open chain.** The word is the same as for the triangle, with one touching pair less. -/
theorem chain_eq {d u b t p : R} (h3 : three d u = 3 * b + t)
    (hc : three d u - u = 2 * b + p) : p = (b - u) + t := by
  linear_combination h3 - hc

end Ring

/-- For real `q > 0` one has `d ≥ 2`, and the weights are excluded for every such `d`. -/
theorem weights_excluded_of_two_le {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    {d u b ρ : K} (hd : 2 ≤ d) (hb : b ≠ 0) (hρ : ρ ≠ 0) (hr : ρ ^ 2 * (d ^ 2 - 2) = d ^ 2 - 1)
    (h3 : three d u = 3 * b + b * ρ) (h4 : four d u = 6 * b + 4 * (b * ρ) + b * ρ ^ 2) : False :=
  weights_excluded hb hρ hr (by intro h; nlinarith) h3 h4

/-- Two opposite vertices of the octahedron are joined, inside a set that holds both, exactly when the set
holds one of the four other vertices. So the pair enters the octahedron's weight with this coefficient. -/
theorem opposite_pair :
    (∑ s : Finset (Fin 4), (-1 : ℤ) ^ (4 - s.card) * (if s.Nonempty then 1 else 0)) = -1 := by
  decide

#print axioms weights_excluded_of_two_le
#print axioms tetrahedron_eq
#print axioms triangle_eq
#print axioms opposite_pair
end QOU.Nuclear.IsospinCellWeight
