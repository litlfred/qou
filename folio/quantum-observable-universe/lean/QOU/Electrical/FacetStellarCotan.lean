import Mathlib.Algebra.GroupWithZero.Commute
import Mathlib.Algebra.GroupWithZero.Units.Basic
import Mathlib.Tactic.Ring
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

All statements hold over a generic commutative ring (points are `R × R`). Where a
statement divides, the quotient is written `x * Ring.inverse y` and a hypothesis says
that `y` is a unit; over a field these are the usual quotients by nonzero elements.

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

section Units

variable {K : Type*} [CommRing K]

/-- `Ring.inverse x = c` as soon as `x * c = 1`. -/
theorem inverse_eq_of_mul_eq_one {x c : K} (h : x * c = 1) : Ring.inverse x = c := by
  calc Ring.inverse x = Ring.inverse x * (x * c) := by rw [h, mul_one]
    _ = (Ring.inverse x * x) * c := by ring
    _ = c := by rw [Ring.inverse_mul_cancel x (isUnit_of_mul_eq_one x c h), one_mul]

/-- The inverse of a unit's inverse is the unit. -/
theorem inverse_inverse_of_isUnit {x : K} (hx : IsUnit x) : Ring.inverse (Ring.inverse x) = x :=
  inverse_eq_of_mul_eq_one (by rw [mul_comm, Ring.mul_inverse_cancel x hx])

/-- Splitting `E` in proportion to areas `a1, a2, a3` summing to a unit `A` conserves `E`. -/
theorem split_sum (E A a1 a2 a3 : K) (hA : IsUnit A) (h : a1 + a2 + a3 = A) :
    E * a1 * Ring.inverse A + E * a2 * Ring.inverse A + E * a3 * Ring.inverse A = E := by
  linear_combination (E * Ring.inverse A) * h + E * Ring.mul_inverse_cancel A hA

/-- The cotangent refinement at the q-barycentre (barycentric weights ∝ 1/opposite side) has
legs `2s/(opposite side)` and old sides `−(parent conductance)`; this checks its Kron reduction
returns the parent. Quotients are written `x * Ring.inverse y`, and the hypotheses say which
elements are units. The geometric identification is `qBarycentre_refinement_doubledKennelly`. -/
theorem doubledKennelly_reversed_kronExact (x y z : K) (h2 : IsUnit (2 : K))
    (hx : IsUnit x) (hy : IsUnit y) (hz : IsUnit z) (hs : IsUnit (x * y + y * z + z * x)) :
    let s := x * y + y * z + z * x
    let La := 2 * s * Ring.inverse y
    let Lb := 2 * s * Ring.inverse z
    let Lc := 2 * s * Ring.inverse x
    let W := La + Lb + Lc
    W = 2 * s ^ 2 * Ring.inverse (x * y * z) ∧ IsUnit W ∧
      (-x + La * Lb * Ring.inverse W = x ∧ -y + Lb * Lc * Ring.inverse W = y ∧
        -z + Lc * La * Ring.inverse W = z) := by
  intro s La Lb Lc W
  have ex := Ring.mul_inverse_cancel x hx
  have ey := Ring.mul_inverse_cancel y hy
  have ez := Ring.mul_inverse_cancel z hz
  have e2 := Ring.mul_inverse_cancel 2 h2
  have es : (x * y + y * z + z * x) * Ring.inverse (x * y + y * z + z * x) = 1 :=
    Ring.mul_inverse_cancel _ hs
  have hxyz : Ring.inverse (x * y * z) = Ring.inverse x * Ring.inverse y * Ring.inverse z := by
    rw [Ring.mul_inverse_rev, Ring.mul_inverse_rev]; ring
  have hW : W = 2 * s ^ 2 * Ring.inverse (x * y * z) := by
    rw [hxyz]; simp only [W, La, Lb, Lc, s]; grind
  have hWi : W * (Ring.inverse 2 * Ring.inverse s ^ 2 * (x * y * z)) = 1 := by
    rw [hW, hxyz]; simp only [s]; grind
  have hiW : Ring.inverse W = Ring.inverse 2 * Ring.inverse s ^ 2 * (x * y * z) :=
    inverse_eq_of_mul_eq_one hWi
  refine ⟨hW, isUnit_of_mul_eq_one _ _ hWi, ?_, ?_, ?_⟩ <;> rw [hiW] <;>
    simp only [La, Lb, Lc, s] <;> grind

/-- On the q-facet `x = 1, y = q, z = q⁻¹`, the barycentric weights `∝ (1/y, 1/z, 1/x)`
normalise to `(1, q², q)/(q² + q + 1)`. -/
theorem qBarycentre_weights (q : K) (hq : IsUnit q) :
    let x : K := 1
    let y : K := q
    let z : K := Ring.inverse q
    let S := Ring.inverse x + Ring.inverse y + Ring.inverse z
    Ring.inverse y * Ring.inverse S = Ring.inverse (q ^ 2 + q + 1) ∧
      Ring.inverse z * Ring.inverse S = q ^ 2 * Ring.inverse (q ^ 2 + q + 1) ∧
      Ring.inverse x * Ring.inverse S = q * Ring.inverse (q ^ 2 + q + 1) := by
  intro x y z S
  have eq := Ring.mul_inverse_cancel q hq
  have hiq := inverse_inverse_of_isUnit hq
  have hS : S = (q ^ 2 + q + 1) * Ring.inverse q := by
    simp only [S, x, y, z, Ring.inverse_one, hiq]; linear_combination (-1 - q) * eq
  have hiS : Ring.inverse S = q * Ring.inverse (q ^ 2 + q + 1) := by
    rw [hS, Ring.mul_inverse_rev, hiq]
  refine ⟨?_, ?_, ?_⟩ <;> simp only [x, y, z, Ring.inverse_one, hiq, hiS]
  · linear_combination Ring.inverse (q ^ 2 + q + 1) * eq
  · ring
  · ring

/-- The **Kennelly q-barycentre** of a facet with corners `a, b, c` and side conductances
`x = c(a,b)`, `y = c(b,c)`, `z = c(c,a)`: barycentric weights proportional to the reciprocal of the
opposite side, `(1/y : 1/z : 1/x)`. Adopted as the q-centre of the 1→3 facet split (owner, 2026-12-03). -/
noncomputable def qBarycentre (x y z : K) (a b c : K × K) : K × K :=
  let S := Ring.inverse y + Ring.inverse z + Ring.inverse x
  ((Ring.inverse y * a.1 + Ring.inverse z * b.1 + Ring.inverse x * c.1) * Ring.inverse S,
   (Ring.inverse y * a.2 + Ring.inverse z * b.2 + Ring.inverse x * c.2) * Ring.inverse S)

/-- At the Kennelly q-barycentre the affine field equals the harmonic centre value of the Kennelly star
with legs `s/y, s/z, s/x` (`s = xy + yz + zx`), the corpus star–mesh refinement of the facet. -/
theorem aff_qBarycentre_eq_kennelly (x y z : K) (hx : IsUnit x) (hy : IsUnit y) (hz : IsUnit z)
    (hs : IsUnit (x * y + y * z + z * x)) (g a b c : K × K) (k : K) :
    let s := x * y + y * z + z * x
    let La := s * Ring.inverse y
    let Lb := s * Ring.inverse z
    let Lc := s * Ring.inverse x
    aff g k (qBarycentre x y z a b c) =
      (La * aff g k a + Lb * aff g k b + Lc * aff g k c) * Ring.inverse (La + Lb + Lc) := by
  intro s La Lb Lc
  have ex := Ring.mul_inverse_cancel x hx
  have ey := Ring.mul_inverse_cancel y hy
  have ez := Ring.mul_inverse_cancel z hz
  have es : (x * y + y * z + z * x) * Ring.inverse (x * y + y * z + z * x) = 1 :=
    Ring.mul_inverse_cancel _ hs
  have hiS : Ring.inverse (Ring.inverse y + Ring.inverse z + Ring.inverse x) =
      Ring.inverse s * (x * y * z) := by
    apply inverse_eq_of_mul_eq_one; simp only [s]; grind
  have hiL : Ring.inverse (La + Lb + Lc) = Ring.inverse s ^ 2 * (x * y * z) := by
    apply inverse_eq_of_mul_eq_one; simp only [La, Lb, Lc, s]; grind
  rw [hiL]
  simp only [aff, qBarycentre]
  rw [hiS]
  simp only [La, Lb, Lc, s]
  grind

/-! ### Recursive splitting over a refinement tree -/

/-- A stellar refinement tree; each node carries the (twice signed) area of its facet. -/
inductive Tri (K : Type*) where
  | leaf (a : K) : Tri K
  | node (a : K) (t1 t2 t3 : Tri K) : Tri K

namespace Tri

/-- The area carried at the root of a tree. -/
def root : Tri K → K
  | leaf a => a
  | node a _ _ _ => a

/-- Every area is a unit and each node's area is the sum of its children's root areas. -/
def Additive : Tri K → Prop
  | leaf a => IsUnit a
  | node a t1 t2 t3 =>
      IsUnit a ∧ t1.root + t2.root + t3.root = a ∧ Additive t1 ∧ Additive t2 ∧ Additive t3

/-- The energies assigned to the leaves when `E` is split recursively by area. -/
noncomputable def leafEnergies (E : K) : Tri K → List K
  | leaf _ => [E]
  | node a t1 t2 t3 =>
      leafEnergies (E * t1.root * Ring.inverse a) t1 ++
        leafEnergies (E * t2.root * Ring.inverse a) t2 ++
        leafEnergies (E * t3.root * Ring.inverse a) t3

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
noncomputable def cotW (u v o : K × K) (A : K) : K := dot (sub u o) (sub v o) * Ring.inverse A

/-- The Kennelly q-barycentre in cleared coordinates: barycentric weights
`(D_b D_c : D_c D_a : D_a D_b)`, where `D_o` is the cotangent numerator at corner `o`,
divided by `area2 a b c ^ 2` (which equals the sum of the weights, `kenSigma_eq`). -/
noncomputable def kenPt (a b c : K × K) : K × K :=
  let Da := dot (sub b a) (sub c a)
  let Db := dot (sub c b) (sub a b)
  let Dc := dot (sub a c) (sub b c)
  ((Db * Dc * a.1 + Dc * Da * b.1 + Da * Db * c.1) * Ring.inverse (area2 a b c ^ 2),
   (Db * Dc * a.2 + Dc * Da * b.2 + Da * Db * c.2) * Ring.inverse (area2 a b c ^ 2))

theorem kenSigma_eq (a b c : K × K) :
    dot (sub c b) (sub a b) * dot (sub a c) (sub b c) +
      dot (sub a c) (sub b c) * dot (sub b a) (sub c a) +
      dot (sub b a) (sub c a) * dot (sub c b) (sub a b) = area2 a b c ^ 2 := by
  simp only [dot, sub, area2]; ring

set_option maxRecDepth 100000 in
set_option maxHeartbeats 4000000 in
theorem kenPt_area_ab (a b c : K × K) (hA : IsUnit (area2 a b c)) :
    area2 (kenPt a b c) a b =
      dot (sub b a) (sub c a) * dot (sub c b) (sub a b) * Ring.inverse (area2 a b c) := by
  have h1 := Ring.mul_inverse_cancel _ hA
  clear hA
  simp only [kenPt, area2, dot, sub] at h1 ⊢
  rw [← Ring.inverse_pow]
  generalize Ring.inverse ((b.1 - a.1) * (c.2 - a.2) - (b.2 - a.2) * (c.1 - a.1)) = iA at *
  linear_combination (-a.1^3*b.1*iA + a.1^3*c.1*iA - a.1^2*a.2*b.2*iA + a.1^2*a.2*c.2*iA
      + 2*a.1^2*b.1^2*iA - a.1^2*b.1*c.1*iA - a.1^2*c.1^2*iA - a.1*a.2^2*b.1*iA + a.1*a.2^2*c.1*iA
      + 4*a.1*a.2*b.1*b.2*iA - a.1*a.2*b.1*c.2*iA - a.1*a.2*b.2*c.1*iA - 2*a.1*a.2*c.1*c.2*iA
      - a.1*b.1^3*iA - a.1*b.1^2*c.1*iA - a.1*b.1*b.2^2*iA - a.1*b.1*b.2*c.2*iA
      + 2*a.1*b.1*c.1^2*iA + 2*a.1*b.2*c.1*c.2*iA - a.1*b.2 - a.2^3*b.2*iA + a.2^3*c.2*iA
      + 2*a.2^2*b.2^2*iA - a.2^2*b.2*c.2*iA - a.2^2*c.2^2*iA - a.2*b.1^2*b.2*iA
      - a.2*b.1*b.2*c.1*iA + 2*a.2*b.1*c.1*c.2*iA + a.2*b.1 - a.2*b.2^3*iA - a.2*b.2^2*c.2*iA
      + 2*a.2*b.2*c.2^2*iA + b.1^3*c.1*iA + b.1^2*b.2*c.2*iA - b.1^2*c.1^2*iA + b.1*b.2^2*c.1*iA
      - 2*b.1*b.2*c.1*c.2*iA + b.2^3*c.2*iA - b.2^2*c.2^2*iA) * h1

set_option maxRecDepth 100000 in
set_option maxHeartbeats 4000000 in
/-- The legs from the corners `a, b` to `kenPt` meet at the angle opposite the old side `a b`:
their dot product is `-D_a D_b D_c / area2²`. -/
theorem kenPt_dot_ab (a b c : K × K) (hA : IsUnit (area2 a b c)) :
    dot (sub a (kenPt a b c)) (sub b (kenPt a b c)) =
      -(dot (sub b a) (sub c a) * dot (sub c b) (sub a b) * dot (sub a c) (sub b c)) *
        Ring.inverse (area2 a b c) ^ 2 := by
  have h1 := Ring.mul_inverse_cancel _ hA
  clear hA
  simp only [kenPt, area2, dot, sub] at h1 ⊢
  rw [← Ring.inverse_pow]
  generalize Ring.inverse ((b.1 - a.1) * (c.2 - a.2) - (b.2 - a.2) * (c.1 - a.1)) = iA at *
  linear_combination (a.1^5*b.1^2*b.2*iA^3 - a.1^5*b.1^2*c.2*iA^3 - 2*a.1^5*b.1*b.2*c.1*iA^3
      + 2*a.1^5*b.1*c.1*c.2*iA^3 + a.1^5*b.2*c.1^2*iA^3 - a.1^5*c.1^2*c.2*iA^3
      - a.1^4*a.2*b.1^3*iA^3 + 3*a.1^4*a.2*b.1^2*c.1*iA^3 + 2*a.1^4*a.2*b.1*b.2^2*iA^3
      - 4*a.1^4*a.2*b.1*b.2*c.2*iA^3 - 3*a.1^4*a.2*b.1*c.1^2*iA^3 + 2*a.1^4*a.2*b.1*c.2^2*iA^3
      - 2*a.1^4*a.2*b.2^2*c.1*iA^3 + 4*a.1^4*a.2*b.2*c.1*c.2*iA^3 + a.1^4*a.2*c.1^3*iA^3
      - 2*a.1^4*a.2*c.1*c.2^2*iA^3 - 2*a.1^4*b.1^3*b.2*iA^3 + 3*a.1^4*b.1^3*c.2*iA^3
      + a.1^4*b.1^2*b.2*c.1*iA^3 - 4*a.1^4*b.1^2*c.1*c.2*iA^3 + a.1^4*b.1^2*iA^2
      + 4*a.1^4*b.1*b.2*c.1^2*iA^3 - a.1^4*b.1*c.1^2*c.2*iA^3 - 2*a.1^4*b.1*c.1*iA^2
      - 3*a.1^4*b.2*c.1^3*iA^3 + 2*a.1^4*c.1^3*c.2*iA^3 + a.1^4*c.1^2*iA^2
      - a.1^3*a.2^2*b.1^2*b.2*iA^3 + a.1^3*a.2^2*b.1^2*c.2*iA^3 + 2*a.1^3*a.2^2*b.1*b.2*c.1*iA^3
      - 2*a.1^3*a.2^2*b.1*c.1*c.2*iA^3 + a.1^3*a.2^2*b.2^3*iA^3 - 3*a.1^3*a.2^2*b.2^2*c.2*iA^3
      - a.1^3*a.2^2*b.2*c.1^2*iA^3 + 3*a.1^3*a.2^2*b.2*c.2^2*iA^3 + a.1^3*a.2^2*c.1^2*c.2*iA^3
      - a.1^3*a.2^2*c.2^3*iA^3 + 2*a.1^3*a.2*b.1^4*iA^3 - 4*a.1^3*a.2*b.1^3*c.1*iA^3
      - 6*a.1^3*a.2*b.1^2*b.2^2*iA^3 + 10*a.1^3*a.2*b.1^2*b.2*c.2*iA^3
      - 4*a.1^3*a.2*b.1^2*c.2^2*iA^3 + 2*a.1^3*a.2*b.1*b.2^2*c.1*iA^3 + 2*a.1^3*a.2*b.1*b.2*iA^2
      + 4*a.1^3*a.2*b.1*c.1^3*iA^3 - 2*a.1^3*a.2*b.1*c.1*c.2^2*iA^3 - 2*a.1^3*a.2*b.1*c.2*iA^2
      + 4*a.1^3*a.2*b.2^2*c.1^2*iA^3 - 10*a.1^3*a.2*b.2*c.1^2*c.2*iA^3 - 2*a.1^3*a.2*b.2*c.1*iA^2
      - 2*a.1^3*a.2*c.1^4*iA^3 + 6*a.1^3*a.2*c.1^2*c.2^2*iA^3 + 2*a.1^3*a.2*c.1*c.2*iA^2
      + a.1^3*b.1^4*b.2*iA^3 - 3*a.1^3*b.1^4*c.2*iA^3 + 4*a.1^3*b.1^3*b.2*c.1*iA^3
      - 2*a.1^3*b.1^3*iA^2 + a.1^3*b.1^2*b.2^3*iA^3 + a.1^3*b.1^2*b.2^2*c.2*iA^3
      - 8*a.1^3*b.1^2*b.2*c.1^2*iA^3 - 2*a.1^3*b.1^2*b.2*c.2^2*iA^3 + 8*a.1^3*b.1^2*c.1^2*c.2*iA^3
      + 2*a.1^3*b.1^2*c.1*iA^2 - 6*a.1^3*b.1*b.2^2*c.1*c.2*iA^3 + 6*a.1^3*b.1*b.2*c.1*c.2^2*iA^3
      - 4*a.1^3*b.1*c.1^3*c.2*iA^3 + 2*a.1^3*b.1*c.1^2*iA^2 + 2*a.1^3*b.2^2*c.1^2*c.2*iA^3
      + 3*a.1^3*b.2*c.1^4*iA^3 - a.1^3*b.2*c.1^2*c.2^2*iA^3 - a.1^3*c.1^4*c.2*iA^3
      - 2*a.1^3*c.1^3*iA^2 - a.1^3*c.1^2*c.2^3*iA^3 - a.1^2*a.2^3*b.1^3*iA^3
      + 3*a.1^2*a.2^3*b.1^2*c.1*iA^3 + a.1^2*a.2^3*b.1*b.2^2*iA^3 - 2*a.1^2*a.2^3*b.1*b.2*c.2*iA^3
      - 3*a.1^2*a.2^3*b.1*c.1^2*iA^3 + a.1^2*a.2^3*b.1*c.2^2*iA^3 - a.1^2*a.2^3*b.2^2*c.1*iA^3
      + 2*a.1^2*a.2^3*b.2*c.1*c.2*iA^3 + a.1^2*a.2^3*c.1^3*iA^3 - a.1^2*a.2^3*c.1*c.2^2*iA^3
      + 6*a.1^2*a.2^2*b.1^3*b.2*iA^3 - a.1^2*a.2^2*b.1^3*c.2*iA^3
      - 11*a.1^2*a.2^2*b.1^2*b.2*c.1*iA^3 - 4*a.1^2*a.2^2*b.1^2*c.1*c.2*iA^3
      + a.1^2*a.2^2*b.1^2*iA^2 - 6*a.1^2*a.2^2*b.1*b.2^3*iA^3 + 11*a.1^2*a.2^2*b.1*b.2^2*c.2*iA^3
      + 4*a.1^2*a.2^2*b.1*b.2*c.1^2*iA^3 - 4*a.1^2*a.2^2*b.1*b.2*c.2^2*iA^3
      + 11*a.1^2*a.2^2*b.1*c.1^2*c.2*iA^3 - 2*a.1^2*a.2^2*b.1*c.1*iA^2
      - a.1^2*a.2^2*b.1*c.2^3*iA^3 + a.1^2*a.2^2*b.2^3*c.1*iA^3 + 4*a.1^2*a.2^2*b.2^2*c.1*c.2*iA^3
      + a.1^2*a.2^2*b.2^2*iA^2 + a.1^2*a.2^2*b.2*c.1^3*iA^3 - 11*a.1^2*a.2^2*b.2*c.1*c.2^2*iA^3
      - 2*a.1^2*a.2^2*b.2*c.2*iA^2 - 6*a.1^2*a.2^2*c.1^3*c.2*iA^3 + a.1^2*a.2^2*c.1^2*iA^2
      + 6*a.1^2*a.2^2*c.1*c.2^3*iA^3 + a.1^2*a.2^2*c.2^2*iA^2 - a.1^2*a.2*b.1^5*iA^3
      - a.1^2*a.2*b.1^4*c.1*iA^3 + a.1^2*a.2*b.1^3*b.2^2*iA^3 - 10*a.1^2*a.2*b.1^3*b.2*c.2*iA^3
      + 8*a.1^2*a.2*b.1^3*c.1^2*iA^3 + 2*a.1^2*a.2*b.1^3*c.2^2*iA^3
      + 11*a.1^2*a.2*b.1^2*b.2^2*c.1*iA^3 - 6*a.1^2*a.2*b.1^2*b.2*iA^2
      - 8*a.1^2*a.2*b.1^2*c.1^3*iA^3 + 10*a.1^2*a.2*b.1^2*c.1*c.2^2*iA^3
      + 2*a.1^2*a.2*b.1^2*c.2*iA^2 + 2*a.1^2*a.2*b.1*b.2^4*iA^3 + 2*a.1^2*a.2*b.1*b.2^3*c.2*iA^3
      - 10*a.1^2*a.2*b.1*b.2^2*c.1^2*iA^3 - 10*a.1^2*a.2*b.1*b.2^2*c.2^2*iA^3
      + 4*a.1^2*a.2*b.1*b.2*c.1*iA^2 + 6*a.1^2*a.2*b.1*b.2*c.2^3*iA^3 + a.1^2*a.2*b.1*c.1^4*iA^3
      - 11*a.1^2*a.2*b.1*c.1^2*c.2^2*iA^3 + 4*a.1^2*a.2*b.1*c.1*c.2*iA^2
      - 6*a.1^2*a.2*b.2^3*c.1*c.2*iA^3 - 2*a.1^2*a.2*b.2^2*c.1^3*iA^3
      + 10*a.1^2*a.2*b.2^2*c.1*c.2^2*iA^3 + 10*a.1^2*a.2*b.2*c.1^3*c.2*iA^3
      + 2*a.1^2*a.2*b.2*c.1^2*iA^2 - 2*a.1^2*a.2*b.2*c.1*c.2^3*iA^3 + a.1^2*a.2*c.1^5*iA^3
      - a.1^2*a.2*c.1^3*c.2^2*iA^3 - 6*a.1^2*a.2*c.1^2*c.2*iA^2 - 2*a.1^2*a.2*c.1*c.2^4*iA^3
      + a.1^2*b.1^5*c.2*iA^3 - 3*a.1^2*b.1^4*b.2*c.1*iA^3 + 4*a.1^2*b.1^4*c.1*c.2*iA^3
      + a.1^2*b.1^4*iA^2 - a.1^2*b.1^3*b.2^2*c.2*iA^3 + 4*a.1^2*b.1^3*b.2*c.2^2*iA^3
      - 8*a.1^2*b.1^3*c.1^2*c.2*iA^3 + 2*a.1^2*b.1^3*c.1*iA^2 - 3*a.1^2*b.1^2*b.2^3*c.1*iA^3
      + 4*a.1^2*b.1^2*b.2^2*c.1*c.2*iA^3 + a.1^2*b.1^2*b.2^2*iA^2 + 8*a.1^2*b.1^2*b.2*c.1^3*iA^3
      - 10*a.1^2*b.1^2*b.2*c.1*c.2^2*iA^3 + 2*a.1^2*b.1^2*b.2*c.2*iA^2 - 6*a.1^2*b.1^2*c.1^2*iA^2
      - 2*a.1^2*b.1*b.2^4*c.2*iA^3 + 4*a.1^2*b.1*b.2^3*c.2^2*iA^3
      + 10*a.1^2*b.1*b.2^2*c.1^2*c.2*iA^3 - 2*a.1^2*b.1*b.2^2*c.2^3*iA^3
      - 4*a.1^2*b.1*b.2*c.1^4*iA^3 - 4*a.1^2*b.1*b.2*c.1^2*c.2^2*iA^3
      - 6*a.1^2*b.1*b.2*c.1*c.2*iA^2 - a.1^2*b.1*b.2*iA + 3*a.1^2*b.1*c.1^4*c.2*iA^3
      + 2*a.1^2*b.1*c.1^3*iA^2 + 3*a.1^2*b.1*c.1^2*c.2^3*iA^3 + a.1^2*b.1*c.2*iA
      + 2*a.1^2*b.2^3*c.1*c.2^2*iA^3 - 4*a.1^2*b.2^2*c.1^3*c.2*iA^3 - 4*a.1^2*b.2^2*c.1*c.2^3*iA^3
      - a.1^2*b.2*c.1^5*iA^3 + a.1^2*b.2*c.1^3*c.2^2*iA^3 + 2*a.1^2*b.2*c.1^2*c.2*iA^2
      + 2*a.1^2*b.2*c.1*c.2^4*iA^3 + a.1^2*c.1^4*iA^2 + a.1^2*c.1^2*c.2^2*iA^2
      - 2*a.1*a.2^4*b.1^2*b.2*iA^3 + 2*a.1*a.2^4*b.1^2*c.2*iA^3 + 4*a.1*a.2^4*b.1*b.2*c.1*iA^3
      - 4*a.1*a.2^4*b.1*c.1*c.2*iA^3 + a.1*a.2^4*b.2^3*iA^3 - 3*a.1*a.2^4*b.2^2*c.2*iA^3
      - 2*a.1*a.2^4*b.2*c.1^2*iA^3 + 3*a.1*a.2^4*b.2*c.2^2*iA^3 + 2*a.1*a.2^4*c.1^2*c.2*iA^3
      - a.1*a.2^4*c.2^3*iA^3 + 6*a.1*a.2^3*b.1^2*b.2^2*iA^3 - 2*a.1*a.2^3*b.1^2*b.2*c.2*iA^3
      - 4*a.1*a.2^3*b.1^2*c.2^2*iA^3 - 10*a.1*a.2^3*b.1*b.2^2*c.1*iA^3 + 2*a.1*a.2^3*b.1*b.2*iA^2
      + 10*a.1*a.2^3*b.1*c.1*c.2^2*iA^3 - 2*a.1*a.2^3*b.1*c.2*iA^2 - 2*a.1*a.2^3*b.2^4*iA^3
      + 4*a.1*a.2^3*b.2^3*c.2*iA^3 + 4*a.1*a.2^3*b.2^2*c.1^2*iA^3 + 2*a.1*a.2^3*b.2*c.1^2*c.2*iA^3
      - 2*a.1*a.2^3*b.2*c.1*iA^2 - 4*a.1*a.2^3*b.2*c.2^3*iA^3 - 6*a.1*a.2^3*c.1^2*c.2^2*iA^3
      + 2*a.1*a.2^3*c.1*c.2*iA^2 + 2*a.1*a.2^3*c.2^4*iA^3 - 2*a.1*a.2^2*b.1^4*b.2*iA^3
      - 2*a.1*a.2^2*b.1^3*b.2*c.1*iA^3 + 6*a.1*a.2^2*b.1^3*c.1*c.2*iA^3
      - a.1*a.2^2*b.1^2*b.2^3*iA^3 - 11*a.1*a.2^2*b.1^2*b.2^2*c.2*iA^3
      + 10*a.1*a.2^2*b.1^2*b.2*c.1^2*iA^3 + 10*a.1*a.2^2*b.1^2*b.2*c.2^2*iA^3
      - 10*a.1*a.2^2*b.1^2*c.1^2*c.2*iA^3 + 2*a.1*a.2^2*b.1^2*c.2^3*iA^3
      + 10*a.1*a.2^2*b.1*b.2^3*c.1*iA^3 - 6*a.1*a.2^2*b.1*b.2^2*iA^2
      - 6*a.1*a.2^2*b.1*b.2*c.1^3*iA^3 + 4*a.1*a.2^2*b.1*b.2*c.2*iA^2
      + 2*a.1*a.2^2*b.1*c.1^3*c.2*iA^3 - 10*a.1*a.2^2*b.1*c.1*c.2^3*iA^3
      + 2*a.1*a.2^2*b.1*c.2^2*iA^2 + a.1*a.2^2*b.2^5*iA^3 + a.1*a.2^2*b.2^4*c.2*iA^3
      - 2*a.1*a.2^2*b.2^3*c.1^2*iA^3 - 8*a.1*a.2^2*b.2^3*c.2^2*iA^3
      - 10*a.1*a.2^2*b.2^2*c.1^2*c.2*iA^3 + 2*a.1*a.2^2*b.2^2*c.1*iA^2
      + 8*a.1*a.2^2*b.2^2*c.2^3*iA^3 + 11*a.1*a.2^2*b.2*c.1^2*c.2^2*iA^3
      + 4*a.1*a.2^2*b.2*c.1*c.2*iA^2 - a.1*a.2^2*b.2*c.2^4*iA^3 + 2*a.1*a.2^2*c.1^4*c.2*iA^3
      + a.1*a.2^2*c.1^2*c.2^3*iA^3 - 6*a.1*a.2^2*c.1*c.2^2*iA^2 - a.1*a.2^2*c.2^5*iA^3
      + 2*a.1*a.2*b.1^5*c.1*iA^3 + 4*a.1*a.2*b.1^4*b.2*c.2*iA^3 - 4*a.1*a.2*b.1^4*c.1^2*iA^3
      - 2*a.1*a.2*b.1^3*b.2^2*c.1*iA^3 + 2*a.1*a.2*b.1^3*b.2*iA^2 - 6*a.1*a.2*b.1^3*c.1*c.2^2*iA^3
      + 2*a.1*a.2*b.1^2*b.2^3*c.2*iA^3 - 4*a.1*a.2*b.1^2*b.2^2*c.1^2*iA^3
      + 4*a.1*a.2*b.1^2*b.2^2*c.2^2*iA^3 + 4*a.1*a.2*b.1^2*b.2*c.1*iA^2
      - 6*a.1*a.2*b.1^2*b.2*c.2^3*iA^3 + 4*a.1*a.2*b.1^2*c.1^4*iA^3
      + 4*a.1*a.2*b.1^2*c.1^2*c.2^2*iA^3 - 6*a.1*a.2*b.1^2*c.1*c.2*iA^2 + a.1*a.2*b.1^2*iA
      - 4*a.1*a.2*b.1*b.2^4*c.1*iA^3 + 2*a.1*a.2*b.1*b.2^3*iA^2 + 6*a.1*a.2*b.1*b.2^2*c.1^3*iA^3
      + 4*a.1*a.2*b.1*b.2^2*c.2*iA^2 - 6*a.1*a.2*b.1*b.2*c.1^2*iA^2 - 6*a.1*a.2*b.1*b.2*c.2^2*iA^2
      - 2*a.1*a.2*b.1*c.1^5*iA^3 + 2*a.1*a.2*b.1*c.1^3*c.2^2*iA^3 + 4*a.1*a.2*b.1*c.1^2*c.2*iA^2
      + 4*a.1*a.2*b.1*c.1*c.2^4*iA^3 - a.1*a.2*b.1*c.1*iA - 2*a.1*a.2*b.2^5*c.2*iA^3
      + 4*a.1*a.2*b.2^4*c.2^2*iA^3 + 6*a.1*a.2*b.2^3*c.1^2*c.2*iA^3
      - 4*a.1*a.2*b.2^2*c.1^2*c.2^2*iA^3 - 6*a.1*a.2*b.2^2*c.1*c.2*iA^2
      - 4*a.1*a.2*b.2^2*c.2^4*iA^3 - a.1*a.2*b.2^2*iA - 4*a.1*a.2*b.2*c.1^4*c.2*iA^3
      - 2*a.1*a.2*b.2*c.1^2*c.2^3*iA^3 + 4*a.1*a.2*b.2*c.1*c.2^2*iA^2 + 2*a.1*a.2*b.2*c.2^5*iA^3
      + a.1*a.2*b.2*c.2*iA + 2*a.1*a.2*c.1^3*c.2*iA^2 + 2*a.1*a.2*c.1*c.2^3*iA^2
      - 2*a.1*b.1^5*c.1*c.2*iA^3 + 3*a.1*b.1^4*b.2*c.1^2*iA^3 - 2*a.1*b.1^4*b.2*c.2^2*iA^3
      + a.1*b.1^4*c.1^2*c.2*iA^3 - 2*a.1*b.1^4*c.1*iA^2 + 2*a.1*b.1^3*b.2^2*c.1*c.2*iA^3
      - 4*a.1*b.1^3*b.2*c.1^3*iA^3 + 2*a.1*b.1^3*b.2*c.1*c.2^2*iA^3 - 2*a.1*b.1^3*b.2*c.2*iA^2
      + 4*a.1*b.1^3*c.1^3*c.2*iA^3 + 2*a.1*b.1^3*c.1^2*iA^2 + 3*a.1*b.1^2*b.2^3*c.1^2*iA^3
      - a.1*b.1^2*b.2^3*c.2^2*iA^3 - 11*a.1*b.1^2*b.2^2*c.1^2*c.2*iA^3
      - 2*a.1*b.1^2*b.2^2*c.1*iA^2 + a.1*b.1^2*b.2^2*c.2^3*iA^3 - a.1*b.1^2*b.2*c.1^4*iA^3
      + 11*a.1*b.1^2*b.2*c.1^2*c.2^2*iA^3 + 4*a.1*b.1^2*b.2*c.1*c.2*iA^2
      - 3*a.1*b.1^2*c.1^4*c.2*iA^3 + 2*a.1*b.1^2*c.1^3*iA^2 - 3*a.1*b.1^2*c.1^2*c.2^3*iA^3
      - a.1*b.1^2*c.2*iA + 4*a.1*b.1*b.2^4*c.1*c.2*iA^3 - 10*a.1*b.1*b.2^3*c.1*c.2^2*iA^3
      - 2*a.1*b.1*b.2^3*c.2*iA^2 - 2*a.1*b.1*b.2^2*c.1^3*c.2*iA^3
      + 10*a.1*b.1*b.2^2*c.1*c.2^3*iA^3 + 2*a.1*b.1*b.2^2*c.2^2*iA^2 + 2*a.1*b.1*b.2*c.1^5*iA^3
      - 2*a.1*b.1*b.2*c.1^3*c.2^2*iA^3 + 4*a.1*b.1*b.2*c.1^2*c.2*iA^2
      - 4*a.1*b.1*b.2*c.1*c.2^4*iA^3 + a.1*b.1*b.2*c.1*iA - 2*a.1*b.1*c.1^4*iA^2
      - 2*a.1*b.1*c.1^2*c.2^2*iA^2 - a.1*b.1 + a.1*b.2^5*c.2^2*iA^3 - 3*a.1*b.2^4*c.2^3*iA^3
      - a.1*b.2^3*c.1^2*c.2^2*iA^3 + 3*a.1*b.2^3*c.2^4*iA^3 + 2*a.1*b.2^2*c.1^4*c.2*iA^3
      + a.1*b.2^2*c.1^2*c.2^3*iA^3 + 2*a.1*b.2^2*c.1*c.2^2*iA^2 - a.1*b.2^2*c.2^5*iA^3
      - 2*a.1*b.2*c.1^3*c.2*iA^2 - 2*a.1*b.2*c.1*c.2^3*iA^2 - a.2^5*b.1*b.2^2*iA^3
      + 2*a.2^5*b.1*b.2*c.2*iA^3 - a.2^5*b.1*c.2^2*iA^3 + a.2^5*b.2^2*c.1*iA^3
      - 2*a.2^5*b.2*c.1*c.2*iA^3 + a.2^5*c.1*c.2^2*iA^3 + 2*a.2^4*b.1*b.2^3*iA^3
      - a.2^4*b.1*b.2^2*c.2*iA^3 - 4*a.2^4*b.1*b.2*c.2^2*iA^3 + 3*a.2^4*b.1*c.2^3*iA^3
      - 3*a.2^4*b.2^3*c.1*iA^3 + 4*a.2^4*b.2^2*c.1*c.2*iA^3 + a.2^4*b.2^2*iA^2
      + a.2^4*b.2*c.1*c.2^2*iA^3 - 2*a.2^4*b.2*c.2*iA^2 - 2*a.2^4*c.1*c.2^3*iA^3
      + a.2^4*c.2^2*iA^2 - a.2^3*b.1^3*b.2^2*iA^3 - a.2^3*b.1^2*b.2^2*c.1*iA^3
      + 6*a.2^3*b.1^2*b.2*c.1*c.2*iA^3 - 2*a.2^3*b.1^2*c.1*c.2^2*iA^3 - a.2^3*b.1*b.2^4*iA^3
      - 4*a.2^3*b.1*b.2^3*c.2*iA^3 + 2*a.2^3*b.1*b.2^2*c.1^2*iA^3 + 8*a.2^3*b.1*b.2^2*c.2^2*iA^3
      - 6*a.2^3*b.1*b.2*c.1^2*c.2*iA^3 + a.2^3*b.1*c.1^2*c.2^2*iA^3 - 3*a.2^3*b.1*c.2^4*iA^3
      + 3*a.2^3*b.2^4*c.1*iA^3 - 2*a.2^3*b.2^3*iA^2 - 8*a.2^3*b.2^2*c.1*c.2^2*iA^3
      + 2*a.2^3*b.2^2*c.2*iA^2 + 4*a.2^3*b.2*c.1*c.2^3*iA^3 + 2*a.2^3*b.2*c.2^2*iA^2
      + a.2^3*c.1^3*c.2^2*iA^3 + a.2^3*c.1*c.2^4*iA^3 - 2*a.2^3*c.2^3*iA^2
      + 2*a.2^2*b.1^4*b.2*c.1*iA^3 + 3*a.2^2*b.1^3*b.2^2*c.2*iA^3 - 4*a.2^2*b.1^3*b.2*c.1^2*iA^3
      - 2*a.2^2*b.1^3*c.1^2*c.2*iA^3 + a.2^2*b.1^2*b.2^3*c.1*iA^3
      - 4*a.2^2*b.1^2*b.2^2*c.1*c.2*iA^3 + a.2^2*b.1^2*b.2^2*iA^2 + 2*a.2^2*b.1^2*b.2*c.1^3*iA^3
      - 10*a.2^2*b.1^2*b.2*c.1*c.2^2*iA^3 + 4*a.2^2*b.1^2*c.1^3*c.2*iA^3
      + 4*a.2^2*b.1^2*c.1*c.2^3*iA^3 + 3*a.2^2*b.1*b.2^4*c.2*iA^3 - 4*a.2^2*b.1*b.2^3*c.1^2*iA^3
      + 10*a.2^2*b.1*b.2^2*c.1^2*c.2*iA^3 + 2*a.2^2*b.1*b.2^2*c.1*iA^2
      - 8*a.2^2*b.1*b.2^2*c.2^3*iA^3 + 4*a.2^2*b.1*b.2*c.1^2*c.2^2*iA^3
      - 6*a.2^2*b.1*b.2*c.1*c.2*iA^2 + 4*a.2^2*b.1*b.2*c.2^4*iA^3 + a.2^2*b.1*b.2*iA
      - 2*a.2^2*b.1*c.1^4*c.2*iA^3 - a.2^2*b.1*c.1^2*c.2^3*iA^3 + 2*a.2^2*b.1*c.1*c.2^2*iA^2
      + a.2^2*b.1*c.2^5*iA^3 - a.2^2*b.2^5*c.1*iA^3 - 4*a.2^2*b.2^4*c.1*c.2*iA^3
      + a.2^2*b.2^4*iA^2 + 8*a.2^2*b.2^3*c.1*c.2^2*iA^3 + 2*a.2^2*b.2^3*c.2*iA^2
      - 6*a.2^2*b.2^2*c.2^2*iA^2 - 3*a.2^2*b.2*c.1^3*c.2^2*iA^3 - 3*a.2^2*b.2*c.1*c.2^4*iA^3
      - a.2^2*b.2*c.1*iA + 2*a.2^2*b.2*c.2^3*iA^2 + a.2^2*c.1^2*c.2^2*iA^2 + a.2^2*c.2^4*iA^2
      - a.2*b.1^5*c.1^2*iA^3 - 4*a.2*b.1^4*b.2*c.1*c.2*iA^3 + 3*a.2*b.1^4*c.1^3*iA^3
      + a.2*b.1^3*b.2^2*c.1^2*iA^3 - 3*a.2*b.1^3*b.2^2*c.2^2*iA^3
      + 10*a.2*b.1^3*b.2*c.1^2*c.2*iA^3 - 2*a.2*b.1^3*b.2*c.1*iA^2 - 3*a.2*b.1^3*c.1^4*iA^3
      + a.2*b.1^3*c.1^2*c.2^2*iA^3 - 2*a.2*b.1^2*b.2^3*c.1*c.2*iA^3 - a.2*b.1^2*b.2^2*c.1^3*iA^3
      + 11*a.2*b.1^2*b.2^2*c.1*c.2^2*iA^3 - 2*a.2*b.1^2*b.2^2*c.2*iA^2
      - 10*a.2*b.1^2*b.2*c.1^3*c.2*iA^3 + 2*a.2*b.1^2*b.2*c.1^2*iA^2
      + 2*a.2*b.1^2*b.2*c.1*c.2^3*iA^3 + a.2*b.1^2*c.1^5*iA^3 - a.2*b.1^2*c.1^3*c.2^2*iA^3
      + 2*a.2*b.1^2*c.1^2*c.2*iA^2 - 2*a.2*b.1^2*c.1*c.2^4*iA^3 + 2*a.2*b.1*b.2^4*c.1^2*iA^3
      - 3*a.2*b.1*b.2^4*c.2^2*iA^3 - 2*a.2*b.1*b.2^3*c.1^2*c.2*iA^3 - 2*a.2*b.1*b.2^3*c.1*iA^2
      + 4*a.2*b.1*b.2^3*c.2^3*iA^3 - 11*a.2*b.1*b.2^2*c.1^2*c.2^2*iA^3
      + 4*a.2*b.1*b.2^2*c.1*c.2*iA^2 + a.2*b.1*b.2^2*c.2^4*iA^3 + 4*a.2*b.1*b.2*c.1^4*c.2*iA^3
      + 2*a.2*b.1*b.2*c.1^2*c.2^3*iA^3 + 4*a.2*b.1*b.2*c.1*c.2^2*iA^2 - 2*a.2*b.1*b.2*c.2^5*iA^3
      - a.2*b.1*b.2*c.2*iA - 2*a.2*b.1*c.1^3*c.2*iA^2 - 2*a.2*b.1*c.1*c.2^3*iA^2
      + 2*a.2*b.2^5*c.1*c.2*iA^3 - a.2*b.2^4*c.1*c.2^2*iA^3 - 2*a.2*b.2^4*c.2*iA^2
      - 4*a.2*b.2^3*c.1*c.2^3*iA^3 + 2*a.2*b.2^3*c.2^2*iA^2 + 3*a.2*b.2^2*c.1^3*c.2^2*iA^3
      + 3*a.2*b.2^2*c.1*c.2^4*iA^3 + a.2*b.2^2*c.1*iA + 2*a.2*b.2^2*c.2^3*iA^2
      - 2*a.2*b.2*c.1^2*c.2^2*iA^2 - 2*a.2*b.2*c.2^4*iA^2 - a.2*b.2 + b.1^5*c.1^2*c.2*iA^3
      - b.1^4*b.2*c.1^3*iA^3 + 2*b.1^4*b.2*c.1*c.2^2*iA^3 - 2*b.1^4*c.1^3*c.2*iA^3
      + b.1^4*c.1^2*iA^2 - b.1^3*b.2^2*c.1^2*c.2*iA^3 + b.1^3*b.2^2*c.2^3*iA^3
      + 2*b.1^3*b.2*c.1^4*iA^3 - 6*b.1^3*b.2*c.1^2*c.2^2*iA^3 + 2*b.1^3*b.2*c.1*c.2*iA^2
      + b.1^3*c.1^4*c.2*iA^3 - 2*b.1^3*c.1^3*iA^2 + b.1^3*c.1^2*c.2^3*iA^3
      - b.1^2*b.2^3*c.1^3*iA^3 + b.1^2*b.2^3*c.1*c.2^2*iA^3 + 6*b.1^2*b.2^2*c.1^3*c.2*iA^3
      + b.1^2*b.2^2*c.1^2*iA^2 - 6*b.1^2*b.2^2*c.1*c.2^3*iA^3 + b.1^2*b.2^2*c.2^2*iA^2
      - b.1^2*b.2*c.1^5*iA^3 + b.1^2*b.2*c.1^3*c.2^2*iA^3 - 6*b.1^2*b.2*c.1^2*c.2*iA^2
      + 2*b.1^2*b.2*c.1*c.2^4*iA^3 + b.1^2*c.1^4*iA^2 + b.1^2*c.1^2*c.2^2*iA^2
      - 2*b.1*b.2^4*c.1^2*c.2*iA^3 + b.1*b.2^4*c.2^3*iA^3 + 6*b.1*b.2^3*c.1^2*c.2^2*iA^3
      + 2*b.1*b.2^3*c.1*c.2*iA^2 - 2*b.1*b.2^3*c.2^4*iA^3 - 2*b.1*b.2^2*c.1^4*c.2*iA^3
      - b.1*b.2^2*c.1^2*c.2^3*iA^3 - 6*b.1*b.2^2*c.1*c.2^2*iA^2 + b.1*b.2^2*c.2^5*iA^3
      + 2*b.1*b.2*c.1^3*c.2*iA^2 + 2*b.1*b.2*c.1*c.2^3*iA^2 - b.2^5*c.1*c.2^2*iA^3
      + 2*b.2^4*c.1*c.2^3*iA^3 + b.2^4*c.2^2*iA^2 - b.2^3*c.1^3*c.2^2*iA^3 - b.2^3*c.1*c.2^4*iA^3
      - 2*b.2^3*c.2^3*iA^2 + b.2^2*c.1^2*c.2^2*iA^2 + b.2^2*c.2^4*iA^2) * h1

theorem kenPt_oldSide_ab (a b c : K × K) (hA : IsUnit (area2 a b c))
    (ha : IsUnit (dot (sub b a) (sub c a))) (hb : IsUnit (dot (sub c b) (sub a b))) :
    cotW a b (kenPt a b c) (area2 (kenPt a b c) a b) = - cotW a b c (area2 a b c) := by
  rw [kenPt_area_ab a b c hA]
  simp only [cotW]
  rw [kenPt_dot_ab a b c hA, Ring.mul_inverse_rev, Ring.mul_inverse_rev,
    inverse_inverse_of_isUnit hA]
  have eA := Ring.mul_inverse_cancel _ hA
  have ea := Ring.mul_inverse_cancel _ ha
  have eb := Ring.mul_inverse_cancel _ hb
  grind

/-- `kenPt` does not depend on which corner is listed first. -/
theorem kenPt_rotate (a b c : K × K) : kenPt b c a = kenPt a b c := by
  have h : area2 b c a = area2 a b c := by simp only [area2]; ring
  simp only [kenPt, h]
  ext <;> simp only [dot, sub] <;> ring

set_option maxRecDepth 100000 in
/-- From `b`, the leg to `kenPt` projects onto the side `b a` as the corner numerator `D_b`. -/
theorem kenPt_dot_b (a b c : K × K) (hA : IsUnit (area2 a b c)) :
    dot (sub (kenPt a b c) b) (sub a b) = dot (sub c b) (sub a b) := by
  have h1 := Ring.mul_inverse_cancel _ hA
  clear hA
  simp only [kenPt, area2, dot, sub] at h1 ⊢
  rw [← Ring.inverse_pow]
  generalize Ring.inverse ((b.1 - a.1) * (c.2 - a.2) - (b.2 - a.2) * (c.1 - a.1)) = iA at *
  grind

set_option maxRecDepth 100000 in
/-- From `c`, the leg to `kenPt` projects onto the side `c a` as the corner numerator `D_c`. -/
theorem kenPt_dot_c (a b c : K × K) (hA : IsUnit (area2 a b c)) :
    dot (sub (kenPt a b c) c) (sub a c) = dot (sub a c) (sub b c) := by
  have h1 := Ring.mul_inverse_cancel _ hA
  clear hA
  simp only [kenPt, area2, dot, sub] at h1 ⊢
  rw [← Ring.inverse_pow]
  generalize Ring.inverse ((b.1 - a.1) * (c.2 - a.2) - (b.2 - a.2) * (c.1 - a.1)) = iA at *
  grind

/-- The leg from the centre to `a` gets twice the Kennelly leg `2 s / y`; for cotangent
conductances `s = xy + yz + zx = 1`, so this is `2 A / D_a`. -/
theorem kenPt_leg_a (a b c : K × K) (hA : IsUnit (area2 a b c))
    (_ha : IsUnit (dot (sub b a) (sub c a))) (hb : IsUnit (dot (sub c b) (sub a b)))
    (hc : IsUnit (dot (sub a c) (sub b c))) :
    cotW (kenPt a b c) a b (area2 (kenPt a b c) a b) +
      cotW (kenPt a b c) a c (area2 (kenPt a b c) c a) =
      2 * area2 a b c * Ring.inverse (dot (sub b a) (sub c a)) := by
  have hca : area2 (kenPt a b c) c a =
      dot (sub a c) (sub b c) * dot (sub b a) (sub c a) * Ring.inverse (area2 a b c) := by
    have hA' : IsUnit (area2 c a b) := by
      have h2 : area2 c a b = area2 a b c := by simp only [area2]; ring
      rw [h2]; exact hA
    have h1 := kenPt_area_ab c a b hA'
    rw [kenPt_rotate, kenPt_rotate] at h1
    have h2 : area2 c a b = area2 a b c := by simp only [area2]; ring
    rw [h1, h2]
  rw [kenPt_area_ab a b c hA, hca]
  simp only [cotW]
  rw [kenPt_dot_b a b c hA, kenPt_dot_c a b c hA, Ring.mul_inverse_rev, Ring.mul_inverse_rev,
    Ring.mul_inverse_rev, Ring.mul_inverse_rev, inverse_inverse_of_isUnit hA]
  have eb := Ring.mul_inverse_cancel _ hb
  have ec := Ring.mul_inverse_cancel _ hc
  linear_combination (area2 a b c * Ring.inverse (dot (sub b a) (sub c a))) * eb +
    (area2 a b c * Ring.inverse (dot (sub b a) (sub c a))) * ec

/-- The Kennelly weights in cleared form: inverting `D_o / A` and normalising gives
`(D_b D_c : D_c D_a : D_a D_b) / A²` when `D_b D_c + D_c D_a + D_a D_b = A²`. -/
theorem kennelly_weights_cleared (Da Db Dc A u v w : K) (hA : IsUnit A) (ha : IsUnit Da)
    (hb : IsUnit Db) (hc : IsUnit Dc) (hs : Db * Dc + Dc * Da + Da * Db = A ^ 2) :
    (Ring.inverse (Da * Ring.inverse A) * u + Ring.inverse (Db * Ring.inverse A) * v +
        Ring.inverse (Dc * Ring.inverse A) * w) *
      Ring.inverse (Ring.inverse (Da * Ring.inverse A) + Ring.inverse (Db * Ring.inverse A) +
        Ring.inverse (Dc * Ring.inverse A)) =
      (Db * Dc * u + Dc * Da * v + Da * Db * w) * Ring.inverse (A ^ 2) := by
  have eA := Ring.mul_inverse_cancel _ hA
  have ea := Ring.mul_inverse_cancel _ ha
  have eb := Ring.mul_inverse_cancel _ hb
  have ec := Ring.mul_inverse_cancel _ hc
  simp only [Ring.mul_inverse_rev, inverse_inverse_of_isUnit hA]
  have hiS : Ring.inverse (A * Ring.inverse Da + A * Ring.inverse Db + A * Ring.inverse Dc) =
      Ring.inverse A ^ 3 * (Da * Db * Dc) := by
    apply inverse_eq_of_mul_eq_one; grind
  rw [hiS, ← Ring.inverse_pow]
  grind

/-- The Kennelly q-barycentre of the parent's cotangent conductances is `kenPt`. -/
theorem qBarycentre_eq_kenPt (a b c : K × K) (hA : IsUnit (area2 a b c))
    (ha : IsUnit (dot (sub b a) (sub c a))) (hb : IsUnit (dot (sub c b) (sub a b)))
    (hc : IsUnit (dot (sub a c) (sub b c))) :
    qBarycentre (cotW a b c (area2 a b c)) (cotW b c a (area2 a b c)) (cotW c a b (area2 a b c))
      a b c = kenPt a b c := by
  have hs := kenSigma_eq a b c
  simp only [qBarycentre, kenPt, cotW]
  ext
  · exact kennelly_weights_cleared _ _ _ _ _ _ _ hA ha hb hc hs
  · exact kennelly_weights_cleared _ _ _ _ _ _ _ hA ha hb hc hs

/-- **At the Kennelly q-barycentre the cotangent refinement is the doubled, reversed Kennelly star.**
With parent cotangent conductances `x = cotW a b c A`, `y = cotW b c a A`, `z = cotW c a b A`
(for which `xy + yz + zx = 1`, `kenSigma_eq`), the centre `p = qBarycentre x y z a b c` gives the old
side `a b` the conductance `-x` and the leg `p a` the conductance `2 A / D_a = 2 / y`. The other two
old sides and legs follow by `kenPt_rotate`. -/
theorem qBarycentre_refinement_doubledKennelly (a b c : K × K) (hA : IsUnit (area2 a b c))
    (ha : IsUnit (dot (sub b a) (sub c a))) (hb : IsUnit (dot (sub c b) (sub a b)))
    (hc : IsUnit (dot (sub a c) (sub b c))) :
    let p := qBarycentre (cotW a b c (area2 a b c)) (cotW b c a (area2 a b c))
      (cotW c a b (area2 a b c)) a b c
    cotW a b p (area2 p a b) = - cotW a b c (area2 a b c) ∧
      cotW p a b (area2 p a b) + cotW p a c (area2 p c a) =
        2 * area2 a b c * Ring.inverse (dot (sub b a) (sub c a)) := by
  intro p
  have hp : p = kenPt a b c := qBarycentre_eq_kenPt a b c hA ha hb hc
  rw [hp]
  exact ⟨kenPt_oldSide_ab a b c hA ha hb, kenPt_leg_a a b c hA ha hb hc⟩

/-- Planar cross product `u × v`. -/
def cross (u v : K × K) : K := u.1 * v.2 - u.2 * v.1

/-- **No local area split on a star.** On a star with legs along `u, v, w` (pairwise non-parallel)
and unit conductances `Lu, Lv, Lw`, the energy of the leg along `u` under the affine field with
gradient `g` is `Lu (g·u)²`. If a weighted sum of the three leg energies is a fixed multiple `κ` of
the total for every gradient `g`, all three weights equal `κ`. So a child's share that uses only the
legs adjacent to it (one weight `0`) is proportional to the total energy for every field only if it
is `0`: on a star, an area split is a choice of constants, not a local energy. -/
theorem star_share_const (h2 : IsUnit (2 : K)) (u v w : K × K)
    (huv : IsUnit (cross u v)) (huw : IsUnit (cross u w)) (hvw : IsUnit (cross v w))
    (Lu Lv Lw cu cv cw κ : K) (hLu : IsUnit Lu) (hLv : IsUnit Lv) (hLw : IsUnit Lw)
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
  have hP : IsUnit P := huv.pow 2
  have hQ : IsUnit Q := huw.pow 2
  have hR : IsUnit R := hvw.pow 2
  have eu' : β * P + γ * Q = 0 := by linear_combination eu
  have ev' : α * P + γ * R = 0 := by linear_combination ev
  have ew' : α * Q + β * R = 0 := by linear_combination ew
  have hγ : γ * (2 * P * Q * R) = 0 := by
    linear_combination (P * R) * eu' + (P * Q) * ev' - (P * P) * ew'
  have hγ0 : γ = 0 := (((h2.mul hP).mul hQ).mul hR).mul_left_eq_zero.mp hγ
  have hβ0 : β = 0 := by
    have : β * P = 0 := by linear_combination eu' - Q * hγ0
    exact hP.mul_left_eq_zero.mp this
  have hα0 : α = 0 := by
    have : α * P = 0 := by linear_combination ev' - R * hγ0
    exact hP.mul_left_eq_zero.mp this
  refine ⟨?_, ?_, ?_⟩
  · have := hLu.mul_left_eq_zero.mp hα0; linear_combination this
  · have := hLv.mul_left_eq_zero.mp hβ0; linear_combination this
  · have := hLw.mul_left_eq_zero.mp hγ0; linear_combination this

set_option maxRecDepth 100000 in
/-- **The Kennelly q-barycentre is the orthocentre.** The segment from each corner to `kenPt` is
perpendicular to the opposite side (shown for `a`; the others follow by `kenPt_rotate`). Hence
the angle at the centre opposite the old side `a b` is `π - C`, whose cotangent is `-cot C`:
the reversed old sides of `kenPt_oldSide_ab`. -/
theorem kenPt_orthocentre (a b c : K × K) (hA : IsUnit (area2 a b c)) :
    dot (sub (kenPt a b c) a) (sub b c) = 0 := by
  have h1 := Ring.mul_inverse_cancel _ hA
  clear hA
  simp only [kenPt, area2, dot, sub] at h1 ⊢
  rw [← Ring.inverse_pow]
  generalize Ring.inverse ((b.1 - a.1) * (c.2 - a.2) - (b.2 - a.2) * (c.1 - a.1)) = iA at *
  grind

/-! ## The full statement, item by item

`prop:facet-stellar-area-split`: items 1–3 over every commutative ring `R`, items 4–6 over every
commutative ring `K` (the section variable) in which the elements the statement divides by are
units. Over a field these are the nonzero elements, so each item holds over every field (item 5
with `2 ≠ 0`). -/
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
    (∀ E A a1 a2 a3 : K, IsUnit A → a1 + a2 + a3 = A →
        E * a1 * Ring.inverse A + E * a2 * Ring.inverse A + E * a3 * Ring.inverse A = E) ∧
    (∀ (t : Tri K), t.Additive → ∀ E : K, (t.leafEnergies E).sum = E) ∧
    -- Item 5: the doubled Kennelly star with reversed sides is Kron-exact
    (∀ x y z : K, IsUnit (2 : K) → IsUnit x → IsUnit y → IsUnit z →
        IsUnit (x * y + y * z + z * x) →
        let s := x * y + y * z + z * x
        let La := 2 * s * Ring.inverse y
        let Lb := 2 * s * Ring.inverse z
        let Lc := 2 * s * Ring.inverse x
        let W := La + Lb + Lc
        W = 2 * s ^ 2 * Ring.inverse (x * y * z) ∧ IsUnit W ∧
          (-x + La * Lb * Ring.inverse W = x ∧ -y + Lb * Lc * Ring.inverse W = y ∧
            -z + Lc * La * Ring.inverse W = z)) ∧
    -- Item 6: it is the cotangent refinement at the Kennelly q-barycentre
    (∀ a b c : K × K,
        dot (sub c b) (sub a b) * dot (sub a c) (sub b c) +
          dot (sub a c) (sub b c) * dot (sub b a) (sub c a) +
          dot (sub b a) (sub c a) * dot (sub c b) (sub a b) = area2 a b c ^ 2) ∧
    (∀ a b c : K × K, IsUnit (area2 a b c) → IsUnit (dot (sub b a) (sub c a)) →
        IsUnit (dot (sub c b) (sub a b)) → IsUnit (dot (sub a c) (sub b c)) →
        let p := qBarycentre (cotW a b c (area2 a b c)) (cotW b c a (area2 a b c))
          (cotW c a b (area2 a b c)) a b c
        cotW a b p (area2 p a b) = - cotW a b c (area2 a b c) ∧
          cotW p a b (area2 p a b) + cotW p a c (area2 p c a) =
            2 * area2 a b c * Ring.inverse (dot (sub b a) (sub c a))) :=
  ⟨area2_stellar_add, fun g k p a b c => ⟨cotEnergy2_eq g k a b c, child_share g k p a b c⟩,
    linear_precision, split_sum, Tri.leafEnergies_sum,
    fun x y z h2 hx hy hz hs => doubledKennelly_reversed_kronExact x y z h2 hx hy hz hs,
    kenSigma_eq, fun a b c hA ha hb hc => qBarycentre_refinement_doubledKennelly a b c hA ha hb hc⟩

end Units

end MathlibExt.Electrical.FacetStellarCotan
