import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Positivity
import Mathlib.Algebra.BigOperators.Group.List.Basic

/-!
# Stellar 1 → 3 refinement of a triangular facet: cotangent (P1) identities

These are the polynomial identities behind the 1 → 3 stellar refinement of a
triangular facet `(a, b, c)` at an interior point `p` into the children
`(p, a, b)`, `(p, b, c)`, `(p, c, a)`, for the cotangent-weight (P1 finite
element) discretisation. "Energy" here is the cotangent Dirichlet energy of a
field on a triangle; the word is a label only.

All statements are division-free ring identities over a generic commutative
ring `R` (points are `R × R`), except the area-proportional splitting lemmas,
which need division and are stated over a field `K`.

* `area2_stellar_add` — twice the signed area is additive over the three children.
* `cotEnergy2_eq` — for an affine field the cleared cotangent energy is
  `area2² · |grad|²`.
* `child_share` — each child's cleared energy is its area-proportional share.
* `linear_precision` — an affine field is discretely harmonic at `p` in the fan
  (cotangent weights, denominators cleared).
* `split_sum` / `leafEnergies_sum` — splitting an energy by area, once or
  recursively over a refinement tree, conserves the total.
-/

namespace MathlibExt.Electrical.FacetStellarCotan

section Ring

variable {R : Type*} [CommRing R]

/-- Euclidean dot product of two points of `R × R`. -/
def dot (u v : R × R) : R := u.1 * v.1 + u.2 * v.2

/-- Componentwise difference `u - v`. -/
def sub (u v : R × R) : R × R := (u.1 - v.1, u.2 - v.2)

/-- Twice the signed area of the triangle `(a, b, c)`. -/
def area2 (a b c : R × R) : R :=
  (b.1 - a.1) * (c.2 - a.2) - (b.2 - a.2) * (c.1 - a.1)

/-- The affine field `u ↦ g · u + k`. -/
def aff (g : R × R) (k : R) (u : R × R) : R := g.1 * u.1 + g.2 * u.2 + k

/-- Twice `area2` times the cotangent Dirichlet energy of `aff g k` on `(a, b, c)`,
denominators cleared. -/
def cotEnergy2 (g : R × R) (k : R) (a b c : R × R) : R :=
  dot (sub a c) (sub b c) * (aff g k a - aff g k b) ^ 2 +
  dot (sub b a) (sub c a) * (aff g k b - aff g k c) ^ 2 +
  dot (sub c b) (sub a b) * (aff g k c - aff g k a) ^ 2

/-- Signed area is additive over the stellar children `(p,a,b)`, `(p,b,c)`, `(p,c,a)`. -/
theorem area2_stellar_add (p a b c : R × R) :
    area2 a b c = area2 p a b + area2 p b c + area2 p c a := by
  simp only [area2]; ring

/-- The cleared cotangent energy of an affine field is `area2² · |g|²`. -/
theorem cotEnergy2_eq (g : R × R) (k : R) (a b c : R × R) :
    cotEnergy2 g k a b c = area2 a b c ^ 2 * dot g g := by
  simp only [cotEnergy2, dot, sub, aff, area2]; ring

/-- Each child's cleared energy is its area-proportional share of the parent's. -/
theorem child_share (g : R × R) (k : R) (p a b c : R × R) :
    cotEnergy2 g k p a b * area2 a b c ^ 2 = area2 p a b ^ 2 * cotEnergy2 g k a b c := by
  rw [cotEnergy2_eq, cotEnergy2_eq]; ring

/-- Linear precision: an affine field is cotangent-harmonic at the centre `p` of the fan,
denominators `area2 p a b`, `area2 p b c`, `area2 p c a` cleared. -/
theorem linear_precision (g : R × R) (k : R) (p a b c : R × R) :
    (dot (sub p b) (sub a b) * area2 p c a + dot (sub p c) (sub a c) * area2 p a b) *
        area2 p b c * (aff g k a - aff g k p) +
      (dot (sub p a) (sub b a) * area2 p b c + dot (sub p c) (sub b c) * area2 p a b) *
        area2 p c a * (aff g k b - aff g k p) +
      (dot (sub p b) (sub c b) * area2 p c a + dot (sub p a) (sub c a) * area2 p b c) *
        area2 p a b * (aff g k c - aff g k p) = 0 := by
  simp only [dot, sub, aff, area2]; ring

/-- The cleared cotangent energy of **arbitrary** vertex values `fa, fb, fc` on a triangle is a sum
of two squares (the cleared gradient of the interpolating affine field). -/
theorem cotEnergyVals_sq (a b c : R × R) (fa fb fc : R) :
    dot (sub a c) (sub b c) * (fa - fb) ^ 2 + dot (sub b a) (sub c a) * (fb - fc) ^ 2 +
      dot (sub c b) (sub a b) * (fc - fa) ^ 2 =
    ((fb - fa) * (c.2 - a.2) - (fc - fa) * (b.2 - a.2)) ^ 2 +
      ((fc - fa) * (b.1 - a.1) - (fb - fa) * (c.1 - a.1)) ^ 2 := by
  simp only [dot, sub]; ring

end Ring

/-- **Negative edges, nonnegative energy.** Over an ordered field, each triangle's cleared cotangent
energy is `≥ 0` for every choice of vertex values, whatever the signs of its three cotangent
weights. So a stellar refinement with negative old-side conductances is still a positive
semidefinite network (sum over triangles of positive area). -/
theorem cotEnergyVals_nonneg {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    (a b c : K × K) (fa fb fc : K) :
    0 ≤ dot (sub a c) (sub b c) * (fa - fb) ^ 2 + dot (sub b a) (sub c a) * (fb - fc) ^ 2 +
      dot (sub c b) (sub a b) * (fc - fa) ^ 2 := by
  rw [cotEnergyVals_sq]; positivity

section Field

variable {K : Type*} [Field K]

/-- Splitting `E` in proportion to areas `a1, a2, a3` summing to `A ≠ 0` conserves `E`. -/
theorem split_sum (E A a1 a2 a3 : K) (hA : A ≠ 0) (h : a1 + a2 + a3 = A) :
    E * a1 / A + E * a2 / A + E * a3 / A = E := by
  rw [← add_div, ← add_div, ← mul_add, ← mul_add, h, mul_div_assoc, div_self hA, mul_one]

/-- The cotangent refinement at the q-barycentre (barycentric weights ∝ 1/opposite side) has
legs `2s/(opposite side)` and old sides `−(parent conductance)`; this checks its Kron reduction
returns the parent. The geometric identification is `qBarycentre_refinement_doubledKennelly`. -/
theorem doubledKennelly_reversed_kronExact (x y z : K) (h2 : (2 : K) ≠ 0)
    (hx : x ≠ 0) (hy : y ≠ 0) (hz : z ≠ 0) (hs : x * y + y * z + z * x ≠ 0) :
    let s := x * y + y * z + z * x
    let La := 2 * s / y
    let Lb := 2 * s / z
    let Lc := 2 * s / x
    let W := La + Lb + Lc
    W = 2 * s ^ 2 / (x * y * z) ∧ W ≠ 0 ∧
      (-x + La * Lb / W = x ∧ -y + Lb * Lc / W = y ∧ -z + Lc * La / W = z) := by
  intro s La Lb Lc W
  have hs' : s ≠ 0 := hs
  have hW : W = 2 * s ^ 2 / (x * y * z) := by
    simp only [W, La, Lb, Lc, s]
    try simp only [div_eq_mul_inv, ← inv_pow, mul_inv, inv_inv, inv_one, one_mul]
    · linear_combination (2*(x*y + x*z
        + y*z)*(y*z*x⁻¹*y⁻¹*z⁻¹ - x⁻¹ - y⁻¹ - z⁻¹)) * (mul_inv_cancel₀ hx) + (2*x*x⁻¹*(x*y + x*z
        + y*z)*(z*y⁻¹*z⁻¹ - x⁻¹ - y⁻¹ - z⁻¹)) * (mul_inv_cancel₀ hy) + (-2*x*y*x⁻¹*y⁻¹*(x⁻¹
        + y⁻¹)*(x*y + x*z + y*z)) * (mul_inv_cancel₀ hz)
  have hW0 : W ≠ 0 := by
    rw [hW]; exact div_ne_zero (mul_ne_zero h2 (pow_ne_zero 2 hs')) (mul_ne_zero (mul_ne_zero hx hy) hz)
  refine ⟨hW, hW0, ?_, ?_, ?_⟩
  · rw [hW]; simp only [La, Lb, Lc, s]
    try simp only [div_eq_mul_inv, ← inv_pow, mul_inv, inv_inv, inv_one, one_mul]
    · linear_combination (2*x) * (mul_inv_cancel₀ h2) + (4*x*2⁻¹) * (mul_inv_cancel₀ hy)
        + (4*x*y*2⁻¹*y⁻¹) * (mul_inv_cancel₀ hz) + (4*x*y*z*2⁻¹*y⁻¹*z⁻¹*(x*y*(x * y + y * z
        + z * x)⁻¹ + x*z*(x * y + y * z + z * x)⁻¹ + y*z*(x * y + y * z + z * x)⁻¹
        + 1)) * (mul_inv_cancel₀ hs)
  · rw [hW]; simp only [La, Lb, Lc, s]
    try simp only [div_eq_mul_inv, ← inv_pow, mul_inv, inv_inv, inv_one, one_mul]
    · linear_combination (2*y) * (mul_inv_cancel₀ h2) + (4*y*2⁻¹) * (mul_inv_cancel₀ hx)
        + (4*x*y*2⁻¹*x⁻¹) * (mul_inv_cancel₀ hz) + (4*x*y*z*2⁻¹*x⁻¹*z⁻¹*(x*y*(x * y + y * z
        + z * x)⁻¹ + x*z*(x * y + y * z + z * x)⁻¹ + y*z*(x * y + y * z + z * x)⁻¹
        + 1)) * (mul_inv_cancel₀ hs)
  · rw [hW]; simp only [La, Lb, Lc, s]
    try simp only [div_eq_mul_inv, ← inv_pow, mul_inv, inv_inv, inv_one, one_mul]
    · linear_combination (2*z) * (mul_inv_cancel₀ h2) + (4*z*2⁻¹) * (mul_inv_cancel₀ hx)
        + (4*x*z*2⁻¹*x⁻¹) * (mul_inv_cancel₀ hy) + (4*x*y*z*2⁻¹*x⁻¹*y⁻¹*(x*y*(x * y + y * z
        + z * x)⁻¹ + x*z*(x * y + y * z + z * x)⁻¹ + y*z*(x * y + y * z + z * x)⁻¹
        + 1)) * (mul_inv_cancel₀ hs)

/-- On the q-facet `x = 1, y = q, z = q⁻¹`, the barycentric weights `∝ (1/y, 1/z, 1/x)`
normalise to `(1, q², q)/(q² + q + 1)`. -/
theorem qBarycentre_weights (q : K) (hq : q ≠ 0) :
    let x : K := 1
    let y : K := q
    let z : K := q⁻¹
    let S := 1 / x + 1 / y + 1 / z
    (1 / y) / S = 1 / (q ^ 2 + q + 1) ∧ (1 / z) / S = q ^ 2 / (q ^ 2 + q + 1) ∧
      (1 / x) / S = q / (q ^ 2 + q + 1) := by
  intro x y z S
  have hS : S = (q ^ 2 + q + 1) / q := by
    simp only [S, x, y, z]
    try simp only [div_eq_mul_inv, ← inv_pow, mul_inv, inv_inv, inv_one, one_mul]
    · linear_combination (-q - 1) * (mul_inv_cancel₀ hq)
  refine ⟨?_, ?_, ?_⟩
  · rw [hS]; simp only [x, y, z]
    try simp only [div_eq_mul_inv, ← inv_pow, mul_inv, inv_inv, inv_one, one_mul]
    · linear_combination ((q ^ 2 + q + 1)⁻¹) * (mul_inv_cancel₀ hq)
  · rw [hS]; simp only [x, y, z]
    try simp only [div_eq_mul_inv, ← inv_pow, mul_inv, inv_inv, inv_one, one_mul]
    · ring
  · rw [hS]; simp only [x, y, z]
    try simp only [div_eq_mul_inv, ← inv_pow, mul_inv, inv_inv, inv_one, one_mul]
    · ring

/-- The **Kennelly q-barycentre** of a facet with corners `a, b, c` and side conductances
`x = c(a,b)`, `y = c(b,c)`, `z = c(c,a)`: barycentric weights proportional to the reciprocal of the
opposite side, `(1/y : 1/z : 1/x)`. Adopted as the q-centre of the 1→3 facet split (owner, 2026-12-03). -/
def qBarycentre (x y z : K) (a b c : K × K) : K × K :=
  let S := 1 / y + 1 / z + 1 / x
  (((1 / y) * a.1 + (1 / z) * b.1 + (1 / x) * c.1) / S,
   ((1 / y) * a.2 + (1 / z) * b.2 + (1 / x) * c.2) / S)

/-- At the Kennelly q-barycentre the affine field equals the harmonic centre value of the Kennelly star
with legs `s/y, s/z, s/x` (`s = xy + yz + zx`), the corpus star–mesh refinement of the facet. -/
theorem aff_qBarycentre_eq_kennelly (x y z : K) (hx : x ≠ 0) (hy : y ≠ 0) (hz : z ≠ 0)
    (hs : x * y + y * z + z * x ≠ 0) (g a b c : K × K) (k : K) :
    let s := x * y + y * z + z * x
    let La := s / y
    let Lb := s / z
    let Lc := s / x
    aff g k (qBarycentre x y z a b c) =
      (La * aff g k a + Lb * aff g k b + Lc * aff g k c) / (La + Lb + Lc) := by
  intro s La Lb Lc
  have hs' : s ≠ 0 := hs
  have hS : 1 / y + 1 / z + 1 / x = s / (x * y * z) := by
    simp only [s]
    try simp only [div_eq_mul_inv, ← inv_pow, mul_inv, inv_inv, inv_one, one_mul]
    · linear_combination (y*z*x⁻¹*y⁻¹*z⁻¹ - x⁻¹ - y⁻¹ - z⁻¹) * (mul_inv_cancel₀ hx)
        + (x*x⁻¹*(z*y⁻¹*z⁻¹ - x⁻¹ - y⁻¹ - z⁻¹)) * (mul_inv_cancel₀ hy) + (-x*y*x⁻¹*y⁻¹*(x⁻¹
        + y⁻¹)) * (mul_inv_cancel₀ hz)
  have hS0 : 1 / y + 1 / z + 1 / x ≠ 0 := by
    rw [hS]; exact div_ne_zero hs' (mul_ne_zero (mul_ne_zero hx hy) hz)
  have hL : La + Lb + Lc = s * s / (x * y * z) := by
    simp only [La, Lb, Lc, s]
    try simp only [div_eq_mul_inv, ← inv_pow, mul_inv, inv_inv, inv_one, one_mul]
    · linear_combination ((x*y + x*z
        + y*z)*(y*z*x⁻¹*y⁻¹*z⁻¹ - x⁻¹ - y⁻¹ - z⁻¹)) * (mul_inv_cancel₀ hx) + (x*x⁻¹*(x*y + x*z
        + y*z)*(z*y⁻¹*z⁻¹ - x⁻¹ - y⁻¹ - z⁻¹)) * (mul_inv_cancel₀ hy) + (-x*y*x⁻¹*y⁻¹*(x⁻¹
        + y⁻¹)*(x*y + x*z + y*z)) * (mul_inv_cancel₀ hz)
  have hL0 : La + Lb + Lc ≠ 0 := by
    rw [hL]; exact div_ne_zero (mul_ne_zero hs' hs') (mul_ne_zero (mul_ne_zero hx hy) hz)
  rw [eq_div_iff hL0]
  simp only [aff, qBarycentre]
  rw [hS]
  simp only [La, Lb, Lc, s]
  try simp only [div_eq_mul_inv, ← inv_pow, mul_inv, inv_inv, inv_one, one_mul]
  · linear_combination ((x*y + x*z + y*z)*(x^2*g.1*a.1*y^2*z^3*x⁻¹^2*y⁻¹^2*z⁻¹^2*(x * y + y * z
      + z * x)⁻¹ - x^2*g.1*a.1*y*z*x⁻¹^2*y⁻¹*(x * y + y * z
      + z * x)⁻¹ - x^2*g.1*a.1*y*z*x⁻¹*y⁻¹^2*(x * y + y * z
      + z * x)⁻¹ - x^2*g.1*a.1*y*z*x⁻¹*y⁻¹*z⁻¹*(x * y + y * z + z * x)⁻¹
      + x^2*g.1*b.1*y^3*z^2*x⁻¹^2*y⁻¹^2*z⁻¹^2*(x * y + y * z
      + z * x)⁻¹ - x^2*g.1*b.1*y*z*x⁻¹^2*z⁻¹*(x * y + y * z
      + z * x)⁻¹ - x^2*g.1*b.1*y*z*x⁻¹*y⁻¹*z⁻¹*(x * y + y * z
      + z * x)⁻¹ - x^2*g.1*b.1*y*z*x⁻¹*z⁻¹^2*(x * y + y * z + z * x)⁻¹
      + x^2*g.1*c.1*y^3*z^3*x⁻¹^3*y⁻¹^2*z⁻¹^2*(x * y + y * z
      + z * x)⁻¹ - x^2*g.1*c.1*y*z*x⁻¹^3*(x * y + y * z
      + z * x)⁻¹ - x^2*g.1*c.1*y*z*x⁻¹^2*y⁻¹*(x * y + y * z
      + z * x)⁻¹ - x^2*g.1*c.1*y*z*x⁻¹^2*z⁻¹*(x * y + y * z + z * x)⁻¹
      + x^2*g.2*a.2*y^2*z^3*x⁻¹^2*y⁻¹^2*z⁻¹^2*(x * y + y * z
      + z * x)⁻¹ - x^2*g.2*a.2*y*z*x⁻¹^2*y⁻¹*(x * y + y * z
      + z * x)⁻¹ - x^2*g.2*a.2*y*z*x⁻¹*y⁻¹^2*(x * y + y * z
      + z * x)⁻¹ - x^2*g.2*a.2*y*z*x⁻¹*y⁻¹*z⁻¹*(x * y + y * z + z * x)⁻¹
      + x^2*g.2*b.2*y^3*z^2*x⁻¹^2*y⁻¹^2*z⁻¹^2*(x * y + y * z
      + z * x)⁻¹ - x^2*g.2*b.2*y*z*x⁻¹^2*z⁻¹*(x * y + y * z
      + z * x)⁻¹ - x^2*g.2*b.2*y*z*x⁻¹*y⁻¹*z⁻¹*(x * y + y * z
      + z * x)⁻¹ - x^2*g.2*b.2*y*z*x⁻¹*z⁻¹^2*(x * y + y * z + z * x)⁻¹
      + x^2*g.2*c.2*y^3*z^3*x⁻¹^3*y⁻¹^2*z⁻¹^2*(x * y + y * z
      + z * x)⁻¹ - x^2*g.2*c.2*y*z*x⁻¹^3*(x * y + y * z
      + z * x)⁻¹ - x^2*g.2*c.2*y*z*x⁻¹^2*y⁻¹*(x * y + y * z
      + z * x)⁻¹ - x^2*g.2*c.2*y*z*x⁻¹^2*z⁻¹*(x * y + y * z
      + z * x)⁻¹ - x*g.1*a.1*y*z*x⁻¹*y⁻¹*(x * y + y * z + z * x)⁻¹ - x*g.1*a.1*y*z*y⁻¹^2*(x * y
      + y * z + z * x)⁻¹ - x*g.1*a.1*y*z*y⁻¹*z⁻¹*(x * y + y * z + z * x)⁻¹
      + x*g.1*a.1*x⁻¹*y⁻¹ - x*g.1*b.1*y*z*x⁻¹*z⁻¹*(x * y + y * z
      + z * x)⁻¹ - x*g.1*b.1*y*z*y⁻¹*z⁻¹*(x * y + y * z + z * x)⁻¹ - x*g.1*b.1*y*z*z⁻¹^2*(x * y
      + y * z + z * x)⁻¹ + x*g.1*b.1*x⁻¹*z⁻¹ - x*g.1*c.1*y*z*x⁻¹^2*(x * y + y * z
      + z * x)⁻¹ - x*g.1*c.1*y*z*x⁻¹*y⁻¹*(x * y + y * z + z * x)⁻¹ - x*g.1*c.1*y*z*x⁻¹*z⁻¹*(x * y
      + y * z + z * x)⁻¹ + x*g.1*c.1*x⁻¹^2 - x*g.2*a.2*y*z*x⁻¹*y⁻¹*(x * y + y * z
      + z * x)⁻¹ - x*g.2*a.2*y*z*y⁻¹^2*(x * y + y * z + z * x)⁻¹ - x*g.2*a.2*y*z*y⁻¹*z⁻¹*(x * y
      + y * z + z * x)⁻¹ + x*g.2*a.2*x⁻¹*y⁻¹ - x*g.2*b.2*y*z*x⁻¹*z⁻¹*(x * y + y * z
      + z * x)⁻¹ - x*g.2*b.2*y*z*y⁻¹*z⁻¹*(x * y + y * z + z * x)⁻¹ - x*g.2*b.2*y*z*z⁻¹^2*(x * y
      + y * z + z * x)⁻¹ + x*g.2*b.2*x⁻¹*z⁻¹ - x*g.2*c.2*y*z*x⁻¹^2*(x * y + y * z
      + z * x)⁻¹ - x*g.2*c.2*y*z*x⁻¹*y⁻¹*(x * y + y * z + z * x)⁻¹ - x*g.2*c.2*y*z*x⁻¹*z⁻¹*(x * y
      + y * z + z * x)⁻¹ + x*g.2*c.2*x⁻¹^2 + g.1*a.1*y⁻¹ + g.1*b.1*z⁻¹ + g.1*c.1*x⁻¹
      + g.2*a.2*y⁻¹ + g.2*b.2*z⁻¹ + g.2*c.2*x⁻¹)) * (mul_inv_cancel₀ hx) + (x^2*x⁻¹^2*(x*y + x*z
      + y*z)*(x*g.1*a.1*y^2*z^3*x⁻¹*y⁻¹^2*z⁻¹^2*(x * y + y * z + z * x)⁻¹
      + x*g.1*a.1*y^2*z^3*y⁻¹^3*z⁻¹^2*(x * y + y * z
      + z * x)⁻¹ - x*g.1*a.1*y^2*z*x⁻¹*y⁻¹^2*(x * y + y * z
      + z * x)⁻¹ - x*g.1*a.1*y^2*z*y⁻¹^3*(x * y + y * z
      + z * x)⁻¹ - x*g.1*a.1*y^2*z*y⁻¹^2*z⁻¹*(x * y + y * z
      + z * x)⁻¹ - x*g.1*a.1*y*z*x⁻¹*y⁻¹*(x * y + y * z + z * x)⁻¹ - x*g.1*a.1*y*z*y⁻¹^2*(x * y
      + y * z + z * x)⁻¹ - x*g.1*a.1*y*z*y⁻¹*z⁻¹*(x * y + y * z + z * x)⁻¹
      + x*g.1*b.1*y^2*z^2*y⁻¹^2*z⁻¹^2*(x * y + y * z
      + z * x)⁻¹ - x*g.1*b.1*y^2*z*x⁻¹*y⁻¹*z⁻¹*(x * y + y * z
      + z * x)⁻¹ - x*g.1*b.1*y^2*z*y⁻¹^2*z⁻¹*(x * y + y * z
      + z * x)⁻¹ - x*g.1*b.1*y^2*z*y⁻¹*z⁻¹^2*(x * y + y * z
      + z * x)⁻¹ - x*g.1*b.1*y*z*x⁻¹*z⁻¹*(x * y + y * z + z * x)⁻¹ - x*g.1*b.1*y*z*y⁻¹*z⁻¹*(x * y
      + y * z + z * x)⁻¹ - x*g.1*b.1*y*z*z⁻¹^2*(x * y + y * z + z * x)⁻¹
      + x*g.1*c.1*y^2*z^3*x⁻¹*y⁻¹^2*z⁻¹^2*(x * y + y * z
      + z * x)⁻¹ - x*g.1*c.1*y^2*z*x⁻¹^2*y⁻¹*(x * y + y * z
      + z * x)⁻¹ - x*g.1*c.1*y^2*z*x⁻¹*y⁻¹^2*(x * y + y * z
      + z * x)⁻¹ - x*g.1*c.1*y^2*z*x⁻¹*y⁻¹*z⁻¹*(x * y + y * z
      + z * x)⁻¹ - x*g.1*c.1*y*z*x⁻¹^2*(x * y + y * z + z * x)⁻¹ - x*g.1*c.1*y*z*x⁻¹*y⁻¹*(x * y
      + y * z + z * x)⁻¹ - x*g.1*c.1*y*z*x⁻¹*z⁻¹*(x * y + y * z + z * x)⁻¹
      + x*g.2*a.2*y^2*z^3*x⁻¹*y⁻¹^2*z⁻¹^2*(x * y + y * z + z * x)⁻¹
      + x*g.2*a.2*y^2*z^3*y⁻¹^3*z⁻¹^2*(x * y + y * z
      + z * x)⁻¹ - x*g.2*a.2*y^2*z*x⁻¹*y⁻¹^2*(x * y + y * z
      + z * x)⁻¹ - x*g.2*a.2*y^2*z*y⁻¹^3*(x * y + y * z
      + z * x)⁻¹ - x*g.2*a.2*y^2*z*y⁻¹^2*z⁻¹*(x * y + y * z
      + z * x)⁻¹ - x*g.2*a.2*y*z*x⁻¹*y⁻¹*(x * y + y * z + z * x)⁻¹ - x*g.2*a.2*y*z*y⁻¹^2*(x * y
      + y * z + z * x)⁻¹ - x*g.2*a.2*y*z*y⁻¹*z⁻¹*(x * y + y * z + z * x)⁻¹
      + x*g.2*b.2*y^2*z^2*y⁻¹^2*z⁻¹^2*(x * y + y * z
      + z * x)⁻¹ - x*g.2*b.2*y^2*z*x⁻¹*y⁻¹*z⁻¹*(x * y + y * z
      + z * x)⁻¹ - x*g.2*b.2*y^2*z*y⁻¹^2*z⁻¹*(x * y + y * z
      + z * x)⁻¹ - x*g.2*b.2*y^2*z*y⁻¹*z⁻¹^2*(x * y + y * z
      + z * x)⁻¹ - x*g.2*b.2*y*z*x⁻¹*z⁻¹*(x * y + y * z + z * x)⁻¹ - x*g.2*b.2*y*z*y⁻¹*z⁻¹*(x * y
      + y * z + z * x)⁻¹ - x*g.2*b.2*y*z*z⁻¹^2*(x * y + y * z + z * x)⁻¹
      + x*g.2*c.2*y^2*z^3*x⁻¹*y⁻¹^2*z⁻¹^2*(x * y + y * z
      + z * x)⁻¹ - x*g.2*c.2*y^2*z*x⁻¹^2*y⁻¹*(x * y + y * z
      + z * x)⁻¹ - x*g.2*c.2*y^2*z*x⁻¹*y⁻¹^2*(x * y + y * z
      + z * x)⁻¹ - x*g.2*c.2*y^2*z*x⁻¹*y⁻¹*z⁻¹*(x * y + y * z
      + z * x)⁻¹ - x*g.2*c.2*y*z*x⁻¹^2*(x * y + y * z + z * x)⁻¹ - x*g.2*c.2*y*z*x⁻¹*y⁻¹*(x * y
      + y * z + z * x)⁻¹ - x*g.2*c.2*y*z*x⁻¹*z⁻¹*(x * y + y * z
      + z * x)⁻¹ - g.1*a.1*y^2*z^3*y⁻¹^2*z⁻¹^2*(x * y + y * z + z * x)⁻¹ + g.1*a.1*y*y⁻¹^2
      + g.1*a.1*y⁻¹ + g.1*b.1*y*y⁻¹*z⁻¹ + g.1*b.1*z⁻¹ + g.1*c.1*y*x⁻¹*y⁻¹
      + g.1*c.1*x⁻¹ - g.2*a.2*y^2*z^3*y⁻¹^2*z⁻¹^2*(x * y + y * z + z * x)⁻¹ + g.2*a.2*y*y⁻¹^2
      + g.2*a.2*y⁻¹ + g.2*b.2*y*y⁻¹*z⁻¹ + g.2*b.2*z⁻¹ + g.2*c.2*y*x⁻¹*y⁻¹
      + g.2*c.2*x⁻¹)) * (mul_inv_cancel₀ hy) + (-x^2*y^2*x⁻¹^2*y⁻¹^2*(x*y + x*z
      + y*z)*(x*g.1*a.1*y*z^2*x⁻¹*y⁻¹*z⁻¹*(x * y + y * z + z * x)⁻¹
      + x*g.1*a.1*y*z^2*y⁻¹^2*z⁻¹*(x * y + y * z + z * x)⁻¹ + x*g.1*a.1*y*z*x⁻¹*y⁻¹*(x * y
      + y * z + z * x)⁻¹ + x*g.1*a.1*y*z*y⁻¹^2*(x * y + y * z + z * x)⁻¹
      + x*g.1*a.1*y*z*y⁻¹*z⁻¹*(x * y + y * z + z * x)⁻¹ + x*g.1*b.1*y*z*x⁻¹*z⁻¹*(x * y + y * z
      + z * x)⁻¹ + x*g.1*b.1*y*z*y⁻¹*z⁻¹*(x * y + y * z + z * x)⁻¹ + x*g.1*b.1*y*z*z⁻¹^2*(x * y
      + y * z + z * x)⁻¹ + x*g.1*b.1*z^2*z⁻¹^2*(x * y + y * z + z * x)⁻¹
      + x*g.1*c.1*y*z^2*x⁻¹^2*z⁻¹*(x * y + y * z + z * x)⁻¹ + x*g.1*c.1*y*z^2*x⁻¹*y⁻¹*z⁻¹*(x * y
      + y * z + z * x)⁻¹ + x*g.1*c.1*y*z*x⁻¹^2*(x * y + y * z + z * x)⁻¹
      + x*g.1*c.1*y*z*x⁻¹*y⁻¹*(x * y + y * z + z * x)⁻¹ + x*g.1*c.1*y*z*x⁻¹*z⁻¹*(x * y + y * z
      + z * x)⁻¹ + x*g.2*a.2*y*z^2*x⁻¹*y⁻¹*z⁻¹*(x * y + y * z + z * x)⁻¹
      + x*g.2*a.2*y*z^2*y⁻¹^2*z⁻¹*(x * y + y * z + z * x)⁻¹ + x*g.2*a.2*y*z*x⁻¹*y⁻¹*(x * y
      + y * z + z * x)⁻¹ + x*g.2*a.2*y*z*y⁻¹^2*(x * y + y * z + z * x)⁻¹
      + x*g.2*a.2*y*z*y⁻¹*z⁻¹*(x * y + y * z + z * x)⁻¹ + x*g.2*b.2*y*z*x⁻¹*z⁻¹*(x * y + y * z
      + z * x)⁻¹ + x*g.2*b.2*y*z*y⁻¹*z⁻¹*(x * y + y * z + z * x)⁻¹ + x*g.2*b.2*y*z*z⁻¹^2*(x * y
      + y * z + z * x)⁻¹ + x*g.2*b.2*z^2*z⁻¹^2*(x * y + y * z + z * x)⁻¹
      + x*g.2*c.2*y*z^2*x⁻¹^2*z⁻¹*(x * y + y * z + z * x)⁻¹ + x*g.2*c.2*y*z^2*x⁻¹*y⁻¹*z⁻¹*(x * y
      + y * z + z * x)⁻¹ + x*g.2*c.2*y*z*x⁻¹^2*(x * y + y * z + z * x)⁻¹
      + x*g.2*c.2*y*z*x⁻¹*y⁻¹*(x * y + y * z + z * x)⁻¹ + x*g.2*c.2*y*z*x⁻¹*z⁻¹*(x * y + y * z
      + z * x)⁻¹ - g.1*a.1*z*y⁻¹*z⁻¹ - g.1*a.1*y⁻¹ + g.1*b.1*y*z^2*z⁻¹^2*(x * y + y * z
      + z * x)⁻¹ - g.1*b.1*z*z⁻¹^2 - g.1*b.1*z⁻¹ - g.1*c.1*z*x⁻¹*z⁻¹ - g.1*c.1*x⁻¹
      - g.2*a.2*z*y⁻¹*z⁻¹ - g.2*a.2*y⁻¹ + g.2*b.2*y*z^2*z⁻¹^2*(x * y + y * z
      + z * x)⁻¹ - g.2*b.2*z*z⁻¹^2 - g.2*b.2*z⁻¹ - g.2*c.2*z*x⁻¹*z⁻¹
      - g.2*c.2*x⁻¹)) * (mul_inv_cancel₀ hz) + (x^2*y^2*z^2*x⁻¹^2*y⁻¹^2*z⁻¹^2*(x*y + x*z
      + y*z)*(g.1*a.1*y⁻¹ + g.1*b.1*z⁻¹ + g.1*c.1*x⁻¹ + g.2*a.2*y⁻¹ + g.2*b.2*z⁻¹
      + g.2*c.2*x⁻¹)) * (mul_inv_cancel₀ hs)

/-- A stellar refinement tree; each node carries the (twice signed) area of its facet. -/
inductive Tri (K : Type*) where
  | leaf (a : K) : Tri K
  | node (a : K) (t1 t2 t3 : Tri K) : Tri K

namespace Tri

/-- The area carried at the root of a tree. -/
def root : Tri K → K
  | leaf a => a
  | node a _ _ _ => a

/-- Every area is nonzero and each node's area is the sum of its children's root areas. -/
def Additive : Tri K → Prop
  | leaf a => a ≠ 0
  | node a t1 t2 t3 =>
      a ≠ 0 ∧ t1.root + t2.root + t3.root = a ∧ Additive t1 ∧ Additive t2 ∧ Additive t3

/-- The energies assigned to the leaves when `E` is split recursively by area. -/
def leafEnergies (E : K) : Tri K → List K
  | leaf _ => [E]
  | node a t1 t2 t3 =>
      leafEnergies (E * t1.root / a) t1 ++ leafEnergies (E * t2.root / a) t2 ++
        leafEnergies (E * t3.root / a) t3

/-- Recursive area-proportional splitting of `E` over an additive tree conserves `E`. -/
theorem leafEnergies_sum (t : Tri K) (ht : t.Additive) (E : K) :
    (t.leafEnergies E).sum = E := by
  induction t generalizing E with
  | leaf a => simp [leafEnergies]
  | node a t1 t2 t3 ih1 ih2 ih3 =>
      obtain ⟨ha, hsum, h1, h2, h3⟩ := ht
      simp only [leafEnergies, List.sum_append, ih1 h1, ih2 h2, ih3 h3]
      exact split_sum E a t1.root t2.root t3.root ha hsum

end Tri


/-- Cotangent conductance of the edge `u v` in a triangle of twice-area `A`, opposite vertex `o`
(`cot` of the angle at `o`, since `dot = |u-o||v-o| cos` and `A = |u-o||v-o| sin`). -/
def cotW (u v o : K × K) (A : K) : K := dot (sub u o) (sub v o) / A

/-- The Kennelly q-barycentre in cleared coordinates: barycentric weights
`(D_b D_c : D_c D_a : D_a D_b)`, where `D_o` is the cotangent numerator at corner `o`,
divided by `area2 a b c ^ 2` (which equals the sum of the weights, `kenSigma_eq`). -/
def kenPt (a b c : K × K) : K × K :=
  let Da := dot (sub b a) (sub c a)
  let Db := dot (sub c b) (sub a b)
  let Dc := dot (sub a c) (sub b c)
  ((Db * Dc * a.1 + Dc * Da * b.1 + Da * Db * c.1) / area2 a b c ^ 2,
   (Db * Dc * a.2 + Dc * Da * b.2 + Da * Db * c.2) / area2 a b c ^ 2)

theorem kenSigma_eq (a b c : K × K) :
    dot (sub c b) (sub a b) * dot (sub a c) (sub b c) +
      dot (sub a c) (sub b c) * dot (sub b a) (sub c a) +
      dot (sub b a) (sub c a) * dot (sub c b) (sub a b) = area2 a b c ^ 2 := by
  simp only [dot, sub, area2]; ring

set_option maxHeartbeats 4000000 in
theorem kenPt_area_ab (a b c : K × K) (hA : area2 a b c ≠ 0) :
    area2 (kenPt a b c) a b = dot (sub b a) (sub c a) * dot (sub c b) (sub a b) / area2 a b c := by
  rw [eq_div_iff hA]
  simp only [kenPt, area2] at hA ⊢
  field_simp
  simp only [dot, sub]; ring

set_option maxHeartbeats 4000000 in
theorem kenPt_oldSide_ab (a b c : K × K) (hA : area2 a b c ≠ 0)
    (ha : dot (sub b a) (sub c a) ≠ 0) (hb : dot (sub c b) (sub a b) ≠ 0) :
    cotW a b (kenPt a b c) (area2 (kenPt a b c) a b) = - cotW a b c (area2 a b c) := by
  rw [kenPt_area_ab a b c hA]
  simp only [cotW]
  rw [div_div_eq_mul_div, div_eq_iff (mul_ne_zero ha hb), ← neg_div, div_mul_eq_mul_div, eq_div_iff hA]
  simp only [kenPt, dot, sub] at hA ⊢
  field_simp
  simp only [area2]; ring


/-- `kenPt` does not depend on which corner is listed first. -/
theorem kenPt_rotate (a b c : K × K) : kenPt b c a = kenPt a b c := by
  have h : area2 b c a = area2 a b c := by simp only [area2]; ring
  simp only [kenPt, h]
  ext <;> simp only [dot, sub] <;> ring

set_option maxHeartbeats 4000000 in
/-- The leg from the centre to `a` gets twice the Kennelly leg `2 s / y`; for cotangent
conductances `s = xy + yz + zx = 1`, so this is `2 A / D_a`. -/
theorem kenPt_leg_a (a b c : K × K) (hA : area2 a b c ≠ 0)
    (ha : dot (sub b a) (sub c a) ≠ 0) (hb : dot (sub c b) (sub a b) ≠ 0)
    (hc : dot (sub a c) (sub b c) ≠ 0) :
    cotW (kenPt a b c) a b (area2 (kenPt a b c) a b) +
      cotW (kenPt a b c) a c (area2 (kenPt a b c) c a) =
      2 * area2 a b c / dot (sub b a) (sub c a) := by
  have hca : area2 (kenPt a b c) c a =
      dot (sub a c) (sub b c) * dot (sub b a) (sub c a) / area2 a b c := by
    have h1 := kenPt_area_ab c a b (by simp only [area2] at hA ⊢; intro h; apply hA; linear_combination h)
    rw [kenPt_rotate, kenPt_rotate] at h1
    have h2 : area2 c a b = area2 a b c := by simp only [area2]; ring
    rw [h1, h2]
  rw [kenPt_area_ab a b c hA, hca]
  simp only [cotW]
  rw [div_div_eq_mul_div, div_div_eq_mul_div, div_add_div _ _ (mul_ne_zero ha hb) (mul_ne_zero hc ha),
    div_eq_div_iff (mul_ne_zero (mul_ne_zero ha hb) (mul_ne_zero hc ha)) ha]
  simp only [kenPt, dot, sub] at hA ⊢
  field_simp
  simp only [area2]; ring

theorem kennelly_weights_cleared (Da Db Dc A u v w : K) (hA : A ≠ 0) (ha : Da ≠ 0) (hb : Db ≠ 0)
    (hc : Dc ≠ 0) (hs : Db * Dc + Dc * Da + Da * Db = A ^ 2) :
    ((1 / (Da / A)) * u + (1 / (Db / A)) * v + (1 / (Dc / A)) * w) /
        (1 / (Da / A) + 1 / (Db / A) + 1 / (Dc / A)) =
      (Db * Dc * u + Dc * Da * v + Da * Db * w) / A ^ 2 := by
  have hS : 1 / (Da / A) + 1 / (Db / A) + 1 / (Dc / A) = A ^ 3 / (Da * Db * Dc) := by
    try simp only [div_eq_mul_inv, ← inv_pow, mul_inv, inv_inv, inv_one, one_mul]
    · linear_combination (A*(Db*Dc*Da⁻¹*Db⁻¹*Dc⁻¹ - Da⁻¹ - Db⁻¹ - Dc⁻¹)) * (mul_inv_cancel₀ ha)
        + (A*Da*Da⁻¹*(Dc*Db⁻¹*Dc⁻¹ - Da⁻¹ - Db⁻¹ - Dc⁻¹)) * (mul_inv_cancel₀ hb)
        + (-A*Da*Db*Da⁻¹*Db⁻¹*(Da⁻¹ + Db⁻¹)) * (mul_inv_cancel₀ hc) + (A*Da⁻¹*Db⁻¹*Dc⁻¹) * hs
  rw [hS, div_div_eq_mul_div, div_eq_div_iff (pow_ne_zero 3 hA) (pow_ne_zero 2 hA)]
  try simp only [div_eq_mul_inv, ← inv_pow, mul_inv, inv_inv, inv_one, one_mul]
  · linear_combination (A^3*(-w*Da*Db*Dc*Dc⁻¹ + w*Da*Db
      + Da*Db^2*Dc^2*u*Da⁻¹*Db⁻¹*Dc⁻¹ - Da*Db*Dc*u*Da⁻¹ - Da*Db*Dc*v*Db⁻¹ + Da*Dc*v
      + Db*Dc*u)) * (mul_inv_cancel₀ ha) + (A^3*Da*Da⁻¹*(-w*Da*Db*Dc*Dc⁻¹ + w*Da*Db
      + Da*Db*Dc^2*v*Db⁻¹*Dc⁻¹ - Da*Db*Dc*u*Da⁻¹ - Da*Db*Dc*v*Db⁻¹ + Da*Dc*v
      + Db*Dc*u)) * (mul_inv_cancel₀ hb) + (-A^3*Da*Db*Da⁻¹*Db⁻¹*(-w*Da*Db + Da*Db*Dc*u*Da⁻¹
      + Da*Db*Dc*v*Db⁻¹ - Da*Dc*v - Db*Dc*u)) * (mul_inv_cancel₀ hc)

/-- The Kennelly q-barycentre of the parent's cotangent conductances is `kenPt`. -/
theorem qBarycentre_eq_kenPt (a b c : K × K) (hA : area2 a b c ≠ 0)
    (ha : dot (sub b a) (sub c a) ≠ 0) (hb : dot (sub c b) (sub a b) ≠ 0)
    (hc : dot (sub a c) (sub b c) ≠ 0) :
    qBarycentre (cotW a b c (area2 a b c)) (cotW b c a (area2 a b c)) (cotW c a b (area2 a b c))
      a b c = kenPt a b c := by
  have hs := kenSigma_eq a b c
  have hs' : dot (sub c b) (sub a b) * dot (sub a c) (sub b c) +
      dot (sub a c) (sub b c) * dot (sub b a) (sub c a) +
      dot (sub b a) (sub c a) * dot (sub c b) (sub a b) = area2 a b c ^ 2 := hs
  simp only [qBarycentre, kenPt, cotW]
  ext
  · exact kennelly_weights_cleared _ _ _ _ _ _ _ hA ha hb hc hs'
  · exact kennelly_weights_cleared _ _ _ _ _ _ _ hA ha hb hc hs'


/-- **At the Kennelly q-barycentre the cotangent refinement is the doubled, reversed Kennelly star.**
With parent cotangent conductances `x = cotW a b c A`, `y = cotW b c a A`, `z = cotW c a b A`
(for which `xy + yz + zx = 1`, `kenSigma_eq`), the centre `p = qBarycentre x y z a b c` gives the old
side `a b` the conductance `-x` and the leg `p a` the conductance `2 A / D_a = 2 / y`. The other two
old sides and legs follow by `kenPt_rotate`. -/
theorem qBarycentre_refinement_doubledKennelly (a b c : K × K) (hA : area2 a b c ≠ 0)
    (ha : dot (sub b a) (sub c a) ≠ 0) (hb : dot (sub c b) (sub a b) ≠ 0)
    (hc : dot (sub a c) (sub b c) ≠ 0) :
    let p := qBarycentre (cotW a b c (area2 a b c)) (cotW b c a (area2 a b c))
      (cotW c a b (area2 a b c)) a b c
    cotW a b p (area2 p a b) = - cotW a b c (area2 a b c) ∧
      cotW p a b (area2 p a b) + cotW p a c (area2 p c a) = 2 * area2 a b c / dot (sub b a) (sub c a) := by
  intro p
  have hp : p = kenPt a b c := qBarycentre_eq_kenPt a b c hA ha hb hc
  rw [hp]
  exact ⟨kenPt_oldSide_ab a b c hA ha hb, kenPt_leg_a a b c hA ha hb hc⟩


/-- Planar cross product `u × v`. -/
def cross (u v : K × K) : K := u.1 * v.2 - u.2 * v.1

/-- **No local area split on a star.** On a star with legs along `u, v, w` (pairwise non-parallel)
and conductances `Lu, Lv, Lw`, the energy of the leg along `u` under the affine field with gradient
`g` is `Lu (g·u)²`. If a weighted sum of the three leg energies is a fixed multiple `κ` of the total
for every gradient `g`, all three weights equal `κ`. So a child's share that uses only the legs
adjacent to it (one weight `0`) is proportional to the total energy for every field only if it is
`0`: on a star, an area split is a choice of constants, not a local energy. -/
theorem star_share_const (h2 : (2 : K) ≠ 0) (u v w : K × K)
    (huv : cross u v ≠ 0) (huw : cross u w ≠ 0) (hvw : cross v w ≠ 0)
    (Lu Lv Lw cu cv cw κ : K) (hLu : Lu ≠ 0) (hLv : Lv ≠ 0) (hLw : Lw ≠ 0)
    (h : ∀ g : K × K, cu * Lu * dot g u ^ 2 + cv * Lv * dot g v ^ 2 + cw * Lw * dot g w ^ 2 =
      κ * (Lu * dot g u ^ 2 + Lv * dot g v ^ 2 + Lw * dot g w ^ 2)) :
    cu = κ ∧ cv = κ ∧ cw = κ := by
  set α := (cu - κ) * Lu
  set β := (cv - κ) * Lv
  set γ := (cw - κ) * Lw
  have e : ∀ g : K × K, α * dot g u ^ 2 + β * dot g v ^ 2 + γ * dot g w ^ 2 = 0 := by
    intro g; have := h g; simp only [α, β, γ]; linear_combination this
  have eu := e (-u.2, u.1)
  have ev := e (-v.2, v.1)
  have ew := e (-w.2, w.1)
  have du : dot ((-u.2, u.1) : K × K) u = 0 := by simp only [dot]; ring
  have dv : dot ((-v.2, v.1) : K × K) v = 0 := by simp only [dot]; ring
  have dw : dot ((-w.2, w.1) : K × K) w = 0 := by simp only [dot]; ring
  have c1 : dot ((-u.2, u.1) : K × K) v = cross u v := by simp only [dot, cross]; ring
  have c2 : dot ((-u.2, u.1) : K × K) w = cross u w := by simp only [dot, cross]; ring
  have c3 : dot ((-v.2, v.1) : K × K) u = - cross u v := by simp only [dot, cross]; ring
  have c4 : dot ((-v.2, v.1) : K × K) w = cross v w := by simp only [dot, cross]; ring
  have c5 : dot ((-w.2, w.1) : K × K) u = - cross u w := by simp only [dot, cross]; ring
  have c6 : dot ((-w.2, w.1) : K × K) v = - cross v w := by simp only [dot, cross]; ring
  rw [du, c1, c2] at eu
  rw [dv, c3, c4] at ev
  rw [dw, c5, c6] at ew
  set P := cross u v ^ 2
  set Q := cross u w ^ 2
  set R := cross v w ^ 2
  have hP : P ≠ 0 := pow_ne_zero 2 huv
  have hQ : Q ≠ 0 := pow_ne_zero 2 huw
  have hR : R ≠ 0 := pow_ne_zero 2 hvw
  have eu' : β * P + γ * Q = 0 := by linear_combination eu
  have ev' : α * P + γ * R = 0 := by linear_combination ev
  have ew' : α * Q + β * R = 0 := by linear_combination ew
  have hγ : γ * (2 * P * Q * R) = 0 := by
    linear_combination (P * R) * eu' + (P * Q) * ev' - (P * P) * ew'
  have hγ0 : γ = 0 := by
    rcases mul_eq_zero.mp hγ with h | h
    · exact h
    · exact absurd h (mul_ne_zero (mul_ne_zero (mul_ne_zero h2 hP) hQ) hR)
  have hβ0 : β = 0 := by
    have : β * P = 0 := by linear_combination eu' - Q * hγ0
    exact (mul_eq_zero.mp this).resolve_right hP
  have hα0 : α = 0 := by
    have : α * P = 0 := by linear_combination ev' - R * hγ0
    exact (mul_eq_zero.mp this).resolve_right hP
  refine ⟨?_, ?_, ?_⟩
  · have := (mul_eq_zero.mp hα0).resolve_right hLu; linear_combination this
  · have := (mul_eq_zero.mp hβ0).resolve_right hLv; linear_combination this
  · have := (mul_eq_zero.mp hγ0).resolve_right hLw; linear_combination this


/-- **The Kennelly q-barycentre is the orthocentre.** The segment from each corner to `kenPt` is
perpendicular to the opposite side (shown for `a`; the others follow by `kenPt_rotate`). Hence
the angle at the centre opposite the old side `a b` is `π - C`, whose cotangent is `-cot C`:
the reversed old sides of `kenPt_oldSide_ab`. -/
theorem kenPt_orthocentre (a b c : K × K) (hA : area2 a b c ≠ 0) :
    dot (sub (kenPt a b c) a) (sub b c) = 0 := by
  simp only [kenPt, dot, sub]
  field_simp
  simp only [area2]; ring

/-! ## The full statement, item by item

`prop:facet-stellar-area-split` in the generality it asserts: items 1–3 over every commutative
ring `R`, items 4–6 over every field `K` (the section variable) (item 5 with `2 ≠ 0`). -/

/-- **`prop:facet-stellar-area-split`, all six items.** -/
theorem facet_stellar_area_split_full (R : Type*) [CommRing R] :
    -- Item 1: area additivity
    (∀ p a b c : R × R, area2 a b c = area2 p a b + area2 p b c + area2 p c a) ∧
    -- Item 2: energy is area² times |grad|², and each child's share
    (∀ (g : R × R) (k : R) (p a b c : R × R),
        cotEnergy2 g k a b c = area2 a b c ^ 2 * dot g g ∧
        cotEnergy2 g k p a b * area2 a b c ^ 2 = area2 p a b ^ 2 * cotEnergy2 g k a b c) ∧
    -- Item 3: linear precision at the centre
    (∀ (g : R × R) (k : R) (p a b c : R × R),
      (dot (sub p b) (sub a b) * area2 p c a + dot (sub p c) (sub a c) * area2 p a b) *
          area2 p b c * (aff g k a - aff g k p) +
        (dot (sub p a) (sub b a) * area2 p b c + dot (sub p c) (sub b c) * area2 p a b) *
          area2 p c a * (aff g k b - aff g k p) +
        (dot (sub p b) (sub c b) * area2 p c a + dot (sub p a) (sub c a) * area2 p b c) *
          area2 p a b * (aff g k c - aff g k p) = 0) ∧
    -- Item 4: one split and every finite tree of splits conserve the energy
    (∀ E A a1 a2 a3 : K, A ≠ 0 → a1 + a2 + a3 = A → E * a1 / A + E * a2 / A + E * a3 / A = E) ∧
    (∀ (t : Tri K), t.Additive → ∀ E : K, (t.leafEnergies E).sum = E) ∧
    -- Item 5: the doubled Kennelly star with reversed sides is Kron-exact
    (∀ x y z : K, (2 : K) ≠ 0 → x ≠ 0 → y ≠ 0 → z ≠ 0 → x * y + y * z + z * x ≠ 0 →
        let s := x * y + y * z + z * x
        let La := 2 * s / y
        let Lb := 2 * s / z
        let Lc := 2 * s / x
        let W := La + Lb + Lc
        W = 2 * s ^ 2 / (x * y * z) ∧ W ≠ 0 ∧
          (-x + La * Lb / W = x ∧ -y + Lb * Lc / W = y ∧ -z + Lc * La / W = z)) ∧
    -- Item 6: it is the cotangent refinement at the Kennelly q-barycentre
    (∀ a b c : K × K,
        dot (sub c b) (sub a b) * dot (sub a c) (sub b c) +
          dot (sub a c) (sub b c) * dot (sub b a) (sub c a) +
          dot (sub b a) (sub c a) * dot (sub c b) (sub a b) = area2 a b c ^ 2) ∧
    (∀ a b c : K × K, area2 a b c ≠ 0 → dot (sub b a) (sub c a) ≠ 0 →
        dot (sub c b) (sub a b) ≠ 0 → dot (sub a c) (sub b c) ≠ 0 →
        let p := qBarycentre (cotW a b c (area2 a b c)) (cotW b c a (area2 a b c))
          (cotW c a b (area2 a b c)) a b c
        cotW a b p (area2 p a b) = - cotW a b c (area2 a b c) ∧
          cotW p a b (area2 p a b) + cotW p a c (area2 p c a) =
            2 * area2 a b c / dot (sub b a) (sub c a)) :=
  ⟨area2_stellar_add, fun g k p a b c => ⟨cotEnergy2_eq g k a b c, child_share g k p a b c⟩,
    linear_precision, split_sum, Tri.leafEnergies_sum,
    fun x y z h2 hx hy hz hs => doubledKennelly_reversed_kronExact x y z h2 hx hy hz hs,
    kenSigma_eq, fun a b c hA ha hb hc => qBarycentre_refinement_doubledKennelly a b c hA ha hb hc⟩

end Field

end MathlibExt.Electrical.FacetStellarCotan
