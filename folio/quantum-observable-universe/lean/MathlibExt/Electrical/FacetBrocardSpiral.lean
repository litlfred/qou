import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Positivity

/-!
# The equal-pitch (q-spiral) rule for a cotangent facet: the Brocard angle is forced

A facet triangle carries cotangent conductances: the conductance of a side is
`κ · cot` of the opposite angle. Normalise the three cotangents `x = cot A`,
`y = cot B`, `z = cot C` of a triangle so that `xy + yz + zx = 1` (this holds
for the angles of every triangle, since `A + B + C = π`).

The *q-spiral rule* asks for three equiangular spirals, one leaving each
corner along the next side, with one common pitch angle `ω` and one common
centre. The centre then sees each corner along a cevian that makes the angle
`ω` with the next side, and the trigonometric Ceva condition for three such
cevians, after the classical rewriting
`sin (X - ω) / (sin X · sin ω) = cot ω - cot X` and `1 / sin² X = 1 + cot² X`,
becomes the polynomial condition

  `(w - x)(w - y)(w - z) = (x + y)(y + z)(z + x)`,   `w = cot ω`.

This file proves that this cubic factors as `(w - (x + y + z)) (w² + 1)`, so
over an ordered commutative ring its only solution is `w = x + y + z`: the pitch is forced
to the classical Brocard angle `cot ω = cot A + cot B + cot C`, and the centre
is a Brocard point. For the chiral facet with conductances `(1, q, q⁻¹)` the
forced pitch is `cot ω = √(q + 1 + q⁻¹)`.

The trigonometric rewriting itself is classical and is not formalised here;
the statements below are the algebraic core, over a generic commutative ring, with `q` and `r` units.

* `one_add_sq_eq` — `1 + x² = (x + y)(x + z)` when `xy + yz + zx = 1`.
* `equalPitch_cubic` — the factorisation, with no hypothesis.
* `equalPitch_iff` — over an ordered commutative ring the equal-pitch Ceva condition
  holds iff `w = x + y + z`.
* `chiral_sigma2` / `chiral_pitch` — for the facet `(1, q, q⁻¹)` with
  `r² = q + 1 + q⁻¹`, the normalised cotangents satisfy `xy + yz + zx = 1`
  and their sum is `r`.
* `chiral_brocard_weights` — the Brocard child-area weights
  `(x + y)(y + z) : (z + x)(z + y) : (x + y)(x + z)` of that facet equal
  `(q² + 1) : (q² + q) : (q³ + q)` after one common factor.
-/

namespace MathlibExt.Electrical.FacetBrocardSpiral

section Ring

variable {K : Type*} [CommRing K]

/-- With `xy + yz + zx = 1`, `1 + x² = (x + y)(x + z)`. -/
theorem one_add_sq_eq (x y z : K) (h : x * y + y * z + z * x = 1) :
    1 + x ^ 2 = (x + y) * (x + z) := by
  linear_combination -h

/-- The equal-pitch Ceva cubic factors, for any `x y z w`. -/
theorem equalPitch_cubic (x y z w : K) :
    (w - x) * (w - y) * (w - z) - (x + y) * (y + z) * (z + x)
      = (w - (x + y + z)) * (w ^ 2 + (x * y + y * z + z * x)) := by
  ring

/-- With `xy + yz + zx = 1` the cubic is `(w - (x + y + z)) (w² + 1)`. -/
theorem equalPitch_cubic_normalised (x y z w : K) (h : x * y + y * z + z * x = 1) :
    (w - x) * (w - y) * (w - z) - (x + y) * (y + z) * (z + x)
      = (w - (x + y + z)) * (w ^ 2 + 1) := by
  rw [equalPitch_cubic, h]

/-- For the chiral facet `(1, q, q⁻¹)`, with `r² = q + 1 + q⁻¹`, the normalised
cotangents `x = q / r`, `y = 1 / (q r)`, `z = 1 / r` satisfy `xy + yz + zx = 1`. -/
theorem chiral_sigma2 (q r : Kˣ) (hs : (r : K) ^ 2 = q + 1 + ↑q⁻¹) :
    (q * ↑r⁻¹ : K) * (↑q⁻¹ * ↑r⁻¹) + (↑q⁻¹ * ↑r⁻¹) * ↑r⁻¹ + ↑r⁻¹ * (q * ↑r⁻¹) = 1 := by
  linear_combination (↑r⁻¹ : K) ^ 2 * q.mul_inv - (↑r⁻¹ : K) ^ 2 * hs
    + ((r : K) * ↑r⁻¹ + 1) * r.mul_inv

/-- For the chiral facet the forced pitch is `cot ω = x + y + z = r`. -/
theorem chiral_pitch (q r : Kˣ) (hs : (r : K) ^ 2 = q + 1 + ↑q⁻¹) :
    (q * ↑r⁻¹ : K) + ↑q⁻¹ * ↑r⁻¹ + ↑r⁻¹ = r := by
  linear_combination -(↑r⁻¹ : K) * hs + (r : K) * r.mul_inv

/-- Brocard child-area weights of the chiral facet, up to the common factor
`(q + 1) / (q² r²)`: `(q² + 1) : (q² + q) : (q³ + q)`. -/
theorem chiral_brocard_weights (q r : Kˣ) :
    let x : K := q * ↑r⁻¹; let y : K := ↑q⁻¹ * ↑r⁻¹; let z : K := ↑r⁻¹
    let c : K := (q + 1) * (↑q⁻¹ * ↑r⁻¹) ^ 2
    (x + y) * (y + z) = c * (q ^ 2 + 1) ∧ (z + x) * (z + y) = c * (q ^ 2 + q) ∧
      (x + y) * (x + z) = c * (q ^ 3 + q) := by
  have h := q.mul_inv
  refine ⟨?_, ?_, ?_⟩ <;> (try dsimp only)
  · linear_combination -(↑r⁻¹ : K) ^ 2 * ((q : K) ^ 2 * ↑q⁻¹ + q * ↑q⁻¹ + ↑q⁻¹ + q) * h
  · linear_combination -(↑r⁻¹ : K) ^ 2 * ((q : K) ^ 2 * ↑q⁻¹ + 2 * q * ↑q⁻¹ + ↑q⁻¹ + q + 1) * h
  · linear_combination -(↑r⁻¹ : K) ^ 2 * ((q : K) ^ 3 * ↑q⁻¹ + q ^ 2 * ↑q⁻¹ + q * ↑q⁻¹ + q ^ 2 + ↑q⁻¹ + q) * h

end Ring

section Ordered

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- Over an ordered commutative ring the equal-pitch Ceva condition has the unique solution
`w = x + y + z` (the Brocard angle). -/
theorem equalPitch_iff (x y z w : K) (h : x * y + y * z + z * x = 1) :
    (w - x) * (w - y) * (w - z) = (x + y) * (y + z) * (z + x) ↔ w = x + y + z := by
  have hc := equalPitch_cubic_normalised x y z w h
  have hpos : w ^ 2 + 1 ≠ 0 := by positivity
  constructor
  · intro he
    have h0 : (w - (x + y + z)) * (w ^ 2 + 1) = 0 := by rw [← hc, he, sub_self]
    rcases mul_eq_zero.mp h0 with h1 | h1
    · exact sub_eq_zero.mp h1
    · exact absurd h1 hpos
  · intro hw
    have h0 : (w - x) * (w - y) * (w - z) - (x + y) * (y + z) * (z + x) = 0 := by
      rw [hc, hw, sub_self, zero_mul]
    exact sub_eq_zero.mp h0

end Ordered

end MathlibExt.Electrical.FacetBrocardSpiral
