/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.

# The axes of the icosahedron

A half-turn or a third-turn of the icosahedron fixes the two zeros of a quadratic form. The face
form is, up to a unit, the product of the ten forms of the third-turns, and the edge form is the
product of the fifteen forms of the half-turns (`face_eq_prod`, `edge_eq_prod`). In each case the
forms come in families of five, permuted by the rotation of order five.

Source: F. Klein, *Lectures on the Icosahedron* (1884), [klein1888].
-/
import MathlibExt.KleinIcosahedral.Forms

namespace KleinIcosahedral

variable {R : Type*} [CommRing R]

/-- The product of `Q` over the five rotations `x ↦ zᵏx`. -/
def five (z : R) (Q : R → R → R) (x y : R) : R :=
  Q x y * Q (z * x) y * Q (z ^ 2 * x) y * Q (z ^ 3 * x) y * Q (z ^ 4 * x) y

/-- The fixed points of the half-turn `U`. -/
def axU (x y : R) : R := x ^ 2 + y ^ 2
/-- The fixed points of the half-turn `T`. -/
def axT (t x y : R) : R := x ^ 2 - 2 * t * (x * y) - y ^ 2
/-- The fixed points of the half-turn `UT`. -/
def axUT (t x y : R) : R := t * x ^ 2 + 2 * (x * y) - t * y ^ 2
/-- The fixed points of the third-turn `S²T`. -/
def axR (z x y : R) : R := -x ^ 2 + (z ^ 2 + 1) * (z + z ^ 4) * (x * y) + z ^ 2 * y ^ 2
/-- The fixed points of the third-turn `UST`. -/
def axR' (z x y : R) : R := -(z * (z + z ^ 4)) * x ^ 2 - (1 + z) * (x * y) + (z + z ^ 4) * y ^ 2

theorem edge_eq_prod {z : R} (hz : z ^ 4 + z ^ 3 + z ^ 2 + z + 1 = 0) (x y : R) :
    five z axU x y * five z (axT (z + z ^ 4)) x y * five z (axUT (z + z ^ 4)) x y
      = (5 * (z + z ^ 4) - 3) * edge x y := by
  have ht : (z + z ^ 4) ^ 2 + (z + z ^ 4) - 1 = 0 := by
    linear_combination (z ^ 4 - z ^ 3 + 2 * z - 1) * hz
  have h1 := norm_quadratic hz 1 0 1 x y
  have h2 := norm_quadratic hz 1 (-2 * (z + z ^ 4)) (-1) x y
  have h3 := norm_quadratic hz (z + z ^ 4) 2 (-(z + z ^ 4)) x y
  generalize z + z ^ 4 = t at *
  have e1 : five z axU x y = (x ^ 5) ^ 2 + (y ^ 5) ^ 2 := by
    refine Eq.trans ?_ (h1.trans (by ring)); unfold five axU; ring
  have e2 : five z (axT t) x y
      = (x ^ 5) ^ 2 + (136 - 250 * t) * (x ^ 5 * y ^ 5) - (y ^ 5) ^ 2 := by
    refine Eq.trans ?_ (h2.trans ?_)
    · unfold five axT; ring
    · linear_combination ((-32 * t ^ 3 + 32 * t ^ 2 - 104 * t + 136) * (x ^ 5 * y ^ 5)) * ht
  have e3 : five z (axUT t) x y = (5 * t - 3) * (x ^ 5) ^ 2 + (92 - 70 * t) * (x ^ 5 * y ^ 5)
      - (5 * t - 3) * (y ^ 5) ^ 2 := by
    refine Eq.trans ?_ (h3.trans ?_)
    · unfold five axUT; ring
    · generalize x ^ 5 = u
      generalize y ^ 5 = v
      linear_combination (t^3*(u^2 - v^2) + t^2*(-u^2 + 10*u*v + v^2)
        + t*(2*u^2 - 10*u*v - 2*v^2) - 3*u^2 + 60*u*v + 3*v^2) * ht
  have e4 : edge x y = (x ^ 5) ^ 6 + (y ^ 5) ^ 6 + 522 * ((x ^ 5) ^ 5 * y ^ 5 - x ^ 5 * (y ^ 5) ^ 5)
      - 10005 * ((x ^ 5) ^ 4 * (y ^ 5) ^ 2 + (x ^ 5) ^ 2 * (y ^ 5) ^ 4) := by unfold edge; ring
  rw [e1, e2, e3, e4]
  generalize x ^ 5 = u
  generalize y ^ 5 = v
  linear_combination (-1250*u^5*v + 17500*u^4*v^2 + 17500*u^2*v^4 + 1250*u*v^5) * ht

theorem face_eq_prod {z : R} (hz : z ^ 4 + z ^ 3 + z ^ 2 + z + 1 = 0) (x y : R) :
    five z (axR z) x y * five z (axR' z) x y = (3 - 5 * (z + z ^ 4)) * face x y := by
  have h5 : z ^ 5 = 1 := by linear_combination (z - 1) * hz
  have ht : (z + z ^ 4) ^ 2 + (z + z ^ 4) - 1 = 0 := by
    linear_combination (z ^ 4 - z ^ 3 + 2 * z - 1) * hz
  have h1 := norm_quadratic hz (-1) ((z ^ 2 + 1) * (z + z ^ 4)) (z ^ 2) x y
  have h2 := norm_quadratic hz (-(z * (z + z ^ 4))) (-(1 + z)) (z + z ^ 4) x y
  have hb : (z ^ 2 + 1) * (z + z ^ 4) = z - z ^ 2 - 1 := by
    linear_combination hz + z * h5
  have hc : z * (z + z ^ 4) = z ^ 2 + 1 := by linear_combination h5
  have e1 : five z (axR z) x y
      = -(x ^ 5) ^ 2 + (64 - 100 * (z + z ^ 4)) * (x ^ 5 * y ^ 5) + (y ^ 5) ^ 2 := by
    refine Eq.trans ?_ (h1.trans ?_)
    · unfold five axR; ring
    · rw [hb]
      generalize x ^ 5 = u
      generalize y ^ 5 = v
      linear_combination (u*(-25*v*z^4 + 65*v*z^3 - 125*v*z^2 - 65*v) - v^2
        + z^6*(-u*v + v^2) + z^5*(6*u*v - v^2) + z*(170*u*v + v^2)) * hz
  have e2 : five z (axR' z) x y = (3 - 5 * (z + z ^ 4)) * (x ^ 5) ^ 2
      + (8 + 20 * (z + z ^ 4)) * (x ^ 5 * y ^ 5) - (3 - 5 * (z + z ^ 4)) * (y ^ 5) ^ 2 := by
    refine Eq.trans ?_ (h2.trans ?_)
    · unfold five axR'; ring
    · rw [hc]
      generalize x ^ 5 = u
      generalize y ^ 5 = v
      linear_combination (-4*u^2 - 9*u*v
        + v^2*(z^16 - z^15 + 5*z^13 - 5*z^12 + z^11 + 9*z^10 + 5*z^8 + 3)
        + z^9*(-5*u*v - 10*v^2) + z^7*(-5*u*v + 5*v^2) + z^6*(-u^2 - 10*u*v - 9*v^2)
        + z^5*(u^2 + 9*v^2) + z^4*(-5*u^2 - 25*u*v - 5*v^2) + z^3*(5*u^2 - 5*u*v)
        + z^2*(-10*u^2 + 5*v^2) + z*(9*u^2 - 21*u*v - 8*v^2)) * hz
  have e3 : face x y = -((x ^ 5) ^ 4 + (y ^ 5) ^ 4) + 228 * ((x ^ 5) ^ 3 * y ^ 5 - x ^ 5 * (y ^ 5) ^ 3)
      - 494 * (x ^ 5) ^ 2 * (y ^ 5) ^ 2 := by unfold face; ring
  rw [e1, e2, e3]
  generalize z + z ^ 4 = t at *
  generalize x ^ 5 = u
  generalize y ^ 5 = v
  linear_combination (500*u^3*v - 2000*u^2*v^2 - 500*u*v^3) * ht

end KleinIcosahedral
