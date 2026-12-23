import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# The Hulek–Craig sextic is Dye's sextic (Braden–Northover, Theorem 1)

Braden–Northover, *Bring's curve: its period matrix and the vector of Riemann constants*
(SIGMA 8 (2012), 065; arXiv:1206.6004), §2, compare two plane models of Bring's genus 4 curve.
Let `j` be a root of `j² = j + 1`.

* **Dye's sextic**, with `λ = -(78 + 104 j)/5`:
  `D(x,y,z) = (x+jy)⁶ + (x-jy)⁶ + (y+jz)⁶ + (y-jz)⁶ + (z+jx)⁶ + (z-jx)⁶ + λ (x²+y²+z²)³`.
* **The Hulek–Craig sextic**:
  `C(x,y,z) = x(y⁵+z⁵) + (xyz)² - x⁴yz - 2(yz)³`.

**Theorem 1.** With `s = i√(2+j)` and `A = !![j, 1, 1; 0, -s, s; 1, -j, -j]`, the source states
`D(A x) = -960 (9 + 4√5) C(x)`, and hence `D(x) = 0 ↔ C(A⁻¹ x) = 0`.

## A sign in the source

The constant is `+960 (9 + 4√5)`, not `-960 (9 + 4√5)`: `dye_hulekCraig` below. One point
fixes the sign. At `x = (0, 1, 1)`, `A x = (2, 0, -2j)` and `C = -2`; `dye_at_point` gives
`D = -1920 (5 + 8j) = 960 (5 + 8j) · (-2)`. The equivalence of the two curves, which is what
the source uses, does not depend on the sign.

## How it is formalised

`R` is any commutative ring with `j² = j + 1`, `s² = -(2 + j)` and `5 c = 1`. No square root is
taken: `√5 = 2j - 1`, so `9 + 4√5 = 5 + 8j`. Replacing `j` by its conjugate gives the other root, so
the theorem covers both. For the equivalence `960`
must be invertible, which holds over `ℂ`.

-- Ref: [braden-northover-2012] §2.1, §2.2, eq. (2.1), Theorem 1, p. 3
-/

namespace BringHulekCraig

variable {R : Type*} [CommRing R]

/-- Dye's sextic with `λ = -(78 + 104 j) c`, where `c = 1/5`. -/
def dye (j c x y z : R) : R :=
  (x + j * y) ^ 6 + (x - j * y) ^ 6 + (y + j * z) ^ 6 + (y - j * z) ^ 6 + (z + j * x) ^ 6
    + (z - j * x) ^ 6 - (78 + 104 * j) * c * (x ^ 2 + y ^ 2 + z ^ 2) ^ 3

/-- The Hulek–Craig sextic. -/
def hulekCraig (x y z : R) : R :=
  x * (y ^ 5 + z ^ 5) + (x * y * z) ^ 2 - x ^ 4 * y * z - 2 * (y * z) ^ 3

/-- `D` depends on the squares of the coordinates only; the powers of `j` are reduced by
`j² = j + 1`, that is `j⁴ = 3j + 2` and `j⁶ = 8j + 5`. -/
theorem dye_eq_squares {j : R} (hj : j ^ 2 = j + 1) (c x y z : R) :
    dye j c x y z =
      2 * ((8 * j + 6) * ((x ^ 2) ^ 3 + (y ^ 2) ^ 3 + (z ^ 2) ^ 3)
        + 15 * (j + 1) * ((x ^ 2) ^ 2 * y ^ 2 + (y ^ 2) ^ 2 * z ^ 2 + (z ^ 2) ^ 2 * x ^ 2)
        + 15 * (3 * j + 2) * (x ^ 2 * (y ^ 2) ^ 2 + y ^ 2 * (z ^ 2) ^ 2 + z ^ 2 * (x ^ 2) ^ 2))
      - (78 + 104 * j) * c * (x ^ 2 + y ^ 2 + z ^ 2) ^ 3 := by
  have h4 : j ^ 4 = 3 * j + 2 := by linear_combination (j ^ 2 + j + 2) * hj
  have h6 : j ^ 6 = 8 * j + 5 := by linear_combination (j ^ 4 + j ^ 3 + 2 * j ^ 2 + 3 * j + 5) * hj
  unfold dye
  linear_combination
    30 * (x ^ 4 * y ^ 2 + y ^ 4 * z ^ 2 + z ^ 4 * x ^ 2) * hj
      + 30 * (x ^ 2 * y ^ 4 + y ^ 2 * z ^ 4 + z ^ 2 * x ^ 4) * h4
      + 2 * (x ^ 6 + y ^ 6 + z ^ 6) * h6

/-- **Braden–Northover (2012), Theorem 1**, with the sign corrected:
`D(A x) = 960 (9 + 4√5) C(x)`, where `9 + 4√5 = 5 + 8j` and
`A x = (j x + y + z, s(z - y), x - j y - j z)`.
Cited result: sigma12-065#theorem:1 -/
theorem dye_hulekCraig {j s c : R} (hj : j ^ 2 = j + 1) (hs : s ^ 2 = -(2 + j)) (hc : 5 * c = 1)
    (x y z : R) :
    dye j c (j * x + y + z) (-s * y + s * z) (x - j * y - j * z)
      = 960 * (5 + 8 * j) * hulekCraig x y z := by
  have hU : (j * x + y + z) ^ 2 = (j + 1) * x ^ 2 + 2 * j * x * (y + z) + (y + z) ^ 2 := by
    linear_combination x ^ 2 * hj
  have hV : (-s * y + s * z) ^ 2 = -(2 + j) * (z - y) ^ 2 := by
    linear_combination (z - y) ^ 2 * hs
  have hW : (x - j * y - j * z) ^ 2 = x ^ 2 - 2 * j * x * (y + z) + (j + 1) * (y + z) ^ 2 := by
    linear_combination (y + z) ^ 2 * hj
  rw [dye_eq_squares hj, hU, hV, hW]
  -- five times the claim, with `5 c = 1`
  suffices h : 5 * (2 * ((8 * j + 6) * (((j + 1) * x ^ 2 + 2 * j * x * (y + z) + (y + z) ^ 2) ^ 3
        + (-(2 + j) * (z - y) ^ 2) ^ 3
        + (x ^ 2 - 2 * j * x * (y + z) + (j + 1) * (y + z) ^ 2) ^ 3)
      + 15 * (j + 1) * (((j + 1) * x ^ 2 + 2 * j * x * (y + z) + (y + z) ^ 2) ^ 2
          * (-(2 + j) * (z - y) ^ 2)
        + (-(2 + j) * (z - y) ^ 2) ^ 2 * (x ^ 2 - 2 * j * x * (y + z) + (j + 1) * (y + z) ^ 2)
        + (x ^ 2 - 2 * j * x * (y + z) + (j + 1) * (y + z) ^ 2) ^ 2
          * ((j + 1) * x ^ 2 + 2 * j * x * (y + z) + (y + z) ^ 2))
      + 15 * (3 * j + 2) * (((j + 1) * x ^ 2 + 2 * j * x * (y + z) + (y + z) ^ 2)
          * (-(2 + j) * (z - y) ^ 2) ^ 2
        + (-(2 + j) * (z - y) ^ 2) * (x ^ 2 - 2 * j * x * (y + z) + (j + 1) * (y + z) ^ 2) ^ 2
        + (x ^ 2 - 2 * j * x * (y + z) + (j + 1) * (y + z) ^ 2)
          * ((j + 1) * x ^ 2 + 2 * j * x * (y + z) + (y + z) ^ 2) ^ 2)))
      - (78 + 104 * j) * ((j + 1) * x ^ 2 + 2 * j * x * (y + z) + (y + z) ^ 2
        + -(2 + j) * (z - y) ^ 2
        + (x ^ 2 - 2 * j * x * (y + z) + (j + 1) * (y + z) ^ 2)) ^ 3
      = 5 * (960 * (5 + 8 * j) * hulekCraig x y z) by
    generalize (j + 1) * x ^ 2 + 2 * j * x * (y + z) + (y + z) ^ 2 = u at h ⊢
    generalize -(2 + j) * (z - y) ^ 2 = v at h ⊢
    generalize x ^ 2 - 2 * j * x * (y + z) + (j + 1) * (y + z) ^ 2 = w at h ⊢
    generalize hulekCraig x y z = C at h ⊢
    linear_combination c * h
      - (2 * ((8 * j + 6) * (u ^ 3 + v ^ 3 + w ^ 3)
          + 15 * (j + 1) * (u ^ 2 * v + v ^ 2 * w + w ^ 2 * u)
          + 15 * (3 * j + 2) * (u * v ^ 2 + v * w ^ 2 + w * u ^ 2))
        - 960 * (5 + 8 * j) * C) * hc
  unfold hulekCraig
  linear_combination (
    j^2*(-24*x^6 - 420*x^5*y - 420*x^5*z - 1740*x^4*y^2 - 4128*x^4*y*z - 1740*x^4*z^2 -
      1800*x^3*y^3 - 3000*x^3*y^2*z - 3000*x^3*y*z^2 - 1800*x^3*z^3 - 240*x^2*y^4 +
      5040*x^2*y^3*z + 12768*x^2*y^2*z^2 + 5040*x^2*y*z^3 - 240*x^2*z^4 + 2220*x*y^5 -
      900*x*y^4*z - 4200*x*y^3*z^2 - 4200*x*y^2*z^3 - 900*x*y*z^4 + 2220*x*z^5 - 300*y^6 -
      240*y^5*z + 300*y^4*z^2 - 1056*y^3*z^3 + 300*y^2*z^4 - 240*y*z^5 - 300*z^6) +
      j*(24*x^6 - 300*x^5*y - 300*x^5*z - 1860*x^4*y^2 - 9792*x^4*y*z - 1860*x^4*z^2 -
      1800*x^3*y^3 - 600*x^3*y^2*z - 600*x^3*y*z^2 - 1800*x^3*z^3 - 3360*x^2*y^4 +
      2160*x^2*y^3*z + 22752*x^2*y^2*z^2 + 2160*x^2*y*z^3 - 3360*x^2*z^4 + 11700*x*y^5 +
      900*x*y^4*z - 3000*x*y^3*z^2 - 3000*x*y^2*z^3 + 900*x*y*z^4 + 11700*x*z^5 - 1140*y^6 -
      1200*y^5*z - 300*y^4*z^2 - 12384*y^3*z^3 - 300*y^2*z^4 - 1200*y*z^5 - 1140*z^6) +
      54*x^6 - 810*x^4*y^2 - 21732*x^4*y*z - 810*x^4*z^2 - 1710*x^2*y^4 + 360*x^2*y^3*z +
      29292*x^2*y^2*z^2 + 360*x^2*y*z^3 - 1710*x^2*z^4 + 24000*x*y^5 + 24000*x*z^5 - 990*y^6
      - 900*y^5*z - 450*y^4*z^2 - 39864*y^3*z^3 - 450*y^2*z^4 - 900*y*z^5 - 990*z^6) * hj

/-- The value that fixes the sign: `D(2, 0, -2j) = -1920 (5 + 8j)` and `C(0, 1, 1) = -2`. -/
theorem dye_at_point {j c : R} (hj : j ^ 2 = j + 1) (hc : 5 * c = 1) :
    dye j c 2 0 (-2 * j) = 960 * (5 + 8 * j) * (-2) ∧ hulekCraig (0 : R) 1 1 = -2 := by
  constructor
  · have h : (2 : R) ^ 2 + 0 ^ 2 + (-2 * j) ^ 2 = 4 * (j + 2) := by linear_combination 4 * hj
    have hz : (-2 * j) ^ 2 = 4 * (j + 1) := by linear_combination 4 * hj
    rw [dye_eq_squares hj, h, hz]
    linear_combination (-(78 + 104 * j) * 64 * (4 * j + 3)) * hc
      + (-34944*c + j^2*(1024 - 6656*c) + j*(6784 - 51584*c) - 1920) * hj
  · unfold hulekCraig; ring

/-- `5 + 8j` is a unit, with inverse `13 - 8j`. -/
theorem unit_const {j : R} (hj : j ^ 2 = j + 1) : (5 + 8 * j) * (13 - 8 * j) = 1 := by
  linear_combination -64 * hj

/-- `D(A x) = 0 ↔ C(x) = 0` when `960` is invertible. -/
theorem dye_eq_zero_iff {j s c h : R} (hj : j ^ 2 = j + 1) (hs : s ^ 2 = -(2 + j)) (hc : 5 * c = 1)
    (h960 : 960 * h = 1) (x y z : R) :
    dye j c (j * x + y + z) (-s * y + s * z) (x - j * y - j * z) = 0 ↔ hulekCraig x y z = 0 := by
  rw [dye_hulekCraig hj hs hc]
  constructor
  · intro e
    have hu := unit_const hj
    linear_combination h * (13 - 8 * j) * e - (5 + 8 * j) * (13 - 8 * j) * hulekCraig x y z * h960
      - hulekCraig x y z * hu
  · intro e; rw [e, mul_zero]

/-- The rows of `A⁻¹`, with `2 h = 1` and `5 c = 1`: `(2 + j)⁻¹ = (3 - j) c` and
`s⁻¹ = -s (3 - j) c`. -/
def invA (j s c h x y z : R) : R × R × R :=
  ((3 - j) * c * (j * x + z),
    h * (x - j * ((3 - j) * c * (j * x + z)) + s * ((3 - j) * c) * y),
    h * (x - j * ((3 - j) * c * (j * x + z)) - s * ((3 - j) * c) * y))

/-- `A (A⁻¹ x) = x`. -/
theorem A_invA {j s c h : R} (hj : j ^ 2 = j + 1) (hs : s ^ 2 = -(2 + j)) (hc : 5 * c = 1)
    (hh : 2 * h = 1) (x y z : R) :
    let w := invA j s c h x y z
    j * w.1 + w.2.1 + w.2.2 = x ∧ -s * w.2.1 + s * w.2.2 = y ∧
      w.1 - j * w.2.1 - j * w.2.2 = z := by
  have hw : (2 + j) * ((3 - j) * c) = 1 := by linear_combination hc - c * hj
  refine ⟨?_, ?_, ?_⟩
  · simp only [invA]
    linear_combination (x - j * ((3 - j) * c * (j * x + z))) * hh
  · simp only [invA]
    linear_combination -(s ^ 2 * ((3 - j) * c) * y) * hh - (3 - j) * c * y * hs + y * hw
  · simp only [invA]
    linear_combination -(j * (x - j * ((3 - j) * c * (j * x + z)))) * hh
      + ((3 - j) * c * (j * x + z)) * hj + (j * x + z) * hw

/-- **Braden–Northover (2012), Theorem 1**, second statement: `D(x) = 0 ↔ C(A⁻¹ x) = 0`. -/
theorem dye_eq_zero_iff_inv {j s c h h' : R} (hj : j ^ 2 = j + 1) (hs : s ^ 2 = -(2 + j))
    (hc : 5 * c = 1) (hh : 2 * h = 1) (h960 : 960 * h' = 1) (x y z : R) :
    dye j c x y z = 0 ↔
      hulekCraig (invA j s c h x y z).1 (invA j s c h x y z).2.1 (invA j s c h x y z).2.2 = 0 := by
  obtain ⟨h1, h2, h3⟩ := A_invA hj hs hc hh x y z
  rw [← dye_eq_zero_iff hj hs hc h960, h1, h2, h3]

end BringHulekCraig
