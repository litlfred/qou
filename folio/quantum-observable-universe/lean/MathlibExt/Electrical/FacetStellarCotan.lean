import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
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

end Ring

section Field

variable {K : Type*} [Field K]

/-- Splitting `E` in proportion to areas `a1, a2, a3` summing to `A ≠ 0` conserves `E`. -/
theorem split_sum (E A a1 a2 a3 : K) (hA : A ≠ 0) (h : a1 + a2 + a3 = A) :
    E * a1 / A + E * a2 / A + E * a3 / A = E := by
  rw [← add_div, ← add_div, ← mul_add, ← mul_add, h, mul_div_assoc, div_self hA, mul_one]

/-- The cotangent refinement at the q-barycentre (barycentric weights ∝ 1/opposite side) has
legs `2s/(opposite side)` and old sides `−(parent conductance)`; this checks its Kron reduction
returns the parent (the geometric identification is probe evidence only, not proved here). -/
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
    simp only [W, La, Lb, Lc, s]; field_simp; ring
  have hW0 : W ≠ 0 := by
    rw [hW]; exact div_ne_zero (mul_ne_zero h2 (pow_ne_zero 2 hs')) (mul_ne_zero (mul_ne_zero hx hy) hz)
  refine ⟨hW, hW0, ?_, ?_, ?_⟩ <;>
  · rw [hW]; simp only [La, Lb, Lc]; field_simp; ring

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
    simp only [S, x, y, z]; field_simp; ring
  refine ⟨?_, ?_, ?_⟩ <;>
  · rw [hS]; simp only [x, y, z]; field_simp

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
    simp only [s]; field_simp; ring
  have hS0 : 1 / y + 1 / z + 1 / x ≠ 0 := by
    rw [hS]; exact div_ne_zero hs' (mul_ne_zero (mul_ne_zero hx hy) hz)
  have hL : La + Lb + Lc = s * s / (x * y * z) := by
    simp only [La, Lb, Lc]; field_simp; simp only [s]; ring
  have hL0 : La + Lb + Lc ≠ 0 := by
    rw [hL]; exact div_ne_zero (mul_ne_zero hs' hs') (mul_ne_zero (mul_ne_zero hx hy) hz)
  rw [eq_div_iff hL0]
  simp only [aff, qBarycentre]
  rw [hS]
  simp only [La, Lb, Lc]
  field_simp
  ring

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

end Field

end MathlibExt.Electrical.FacetStellarCotan
