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

All statements hold over a generic commutative ring (`[CommRing R]` / `[CommRing K]`):
items 1–3 are division-free polynomial identities and items 4–6 use explicit units
`u : Kˣ` for every denominator.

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

/-- **Negative edges, nonnegative energy.** Over a strictly ordered commutative ring, each triangle's
cleared cotangent energy is `≥ 0` for every choice of vertex values, whatever the signs of its three
cotangent weights. -/
theorem cotEnergyVals_nonneg {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    (a b c : K × K) (fa fb fc : K) :
    0 ≤ dot (sub a c) (sub b c) * (fa - fb) ^ 2 + dot (sub b a) (sub c a) * (fb - fc) ^ 2 +
      dot (sub c b) (sub a b) * (fc - fa) ^ 2 := by
  rw [cotEnergyVals_sq]; positivity

section UnitRing

variable {K : Type*} [CommRing K]

private theorem uinv_mul (u : Kˣ) : (u : K) * ((u⁻¹ : Kˣ) : K) = 1 := by
  rw [← Units.val_mul, mul_inv_cancel, Units.val_one]

/-- Splitting `E` in proportion to areas `a1, a2, a3` summing to a unit `A : Kˣ` conserves `E`. -/
theorem split_sum (E : K) (A : Kˣ) (a1 a2 a3 : K) (h : a1 + a2 + a3 = (A : K)) :
    E * a1 * ((A⁻¹ : Kˣ) : K) + E * a2 * ((A⁻¹ : Kˣ) : K) + E * a3 * ((A⁻¹ : Kˣ) : K) = E := by
  have hA := uinv_mul A
  linear_combination (E * ((A⁻¹ : Kˣ) : K)) * h + E * hA

/-- The cotangent refinement at the q-barycentre (barycentric weights ∝ 1/opposite side) has
legs `2s/(opposite side)` and old sides `−(parent conductance)`; this checks its Kron reduction
returns the parent over any `[CommRing K]` with units `u2, x, y, z, s : Kˣ`. -/
theorem doubledKennelly_reversed_kronExact (u2 x y z s : Kˣ)
    (hu2 : (u2 : K) = 2) (hs : (s : K) = (x : K) * (y : K) + (y : K) * (z : K) + (z : K) * (x : K)) :
    let La := 2 * (s : K) * ((y⁻¹ : Kˣ) : K)
    let Lb := 2 * (s : K) * ((z⁻¹ : Kˣ) : K)
    let Lc := 2 * (s : K) * ((x⁻¹ : Kˣ) : K)
    let W := La + Lb + Lc
    let uW : Kˣ := u2 * s ^ 2 * (x * y * z)⁻¹
    W = (uW : K) ∧
      (-(x : K) + La * Lb * ((uW⁻¹ : Kˣ) : K) = (x : K) ∧
       -(y : K) + Lb * Lc * ((uW⁻¹ : Kˣ) : K) = (y : K) ∧
       -(z : K) + Lc * La * ((uW⁻¹ : Kˣ) : K) = (z : K)) := by
  intro La Lb Lc W uW
  have hx := uinv_mul x; have hy := uinv_mul y; have hz := uinv_mul z
  have h2 : (2 : K) * ((u2⁻¹ : Kˣ) : K) = 1 := by rw [← hu2, uinv_mul]
  have hs_inv := uinv_mul s
  have hxy : (x : K) * (y : K) * ((x⁻¹ : Kˣ) : K) * ((y⁻¹ : Kˣ) : K) = 1 := by
    linear_combination (y : K) * ((y⁻¹ : Kˣ) : K) * hx + hy
  have hyz : (y : K) * (z : K) * ((y⁻¹ : Kˣ) : K) * ((z⁻¹ : Kˣ) : K) = 1 := by
    linear_combination (z : K) * ((z⁻¹ : Kˣ) : K) * hy + hz
  have hzx : (z : K) * (x : K) * ((z⁻¹ : Kˣ) : K) * ((x⁻¹ : Kˣ) : K) = 1 := by
    linear_combination (x : K) * ((x⁻¹ : Kˣ) : K) * hz + hx
  have hs2 : (s : K) ^ 2 * ((s⁻¹ : Kˣ) : K) ^ 2 = 1 := by rw [← mul_pow, hs_inv, one_pow]
  have huWinv : ((uW⁻¹ : Kˣ) : K) =
      ((u2⁻¹ : Kˣ) : K) * ((s⁻¹ : Kˣ) : K) ^ 2 * (x : K) * (y : K) * (z : K) := by
    simp only [uW, mul_inv_rev, inv_inv, Units.val_mul]
    rw [← inv_pow, Units.val_pow_eq_pow_val]
    ring
  refine ⟨?_, ?_, ?_, ?_⟩
  · simp only [W, La, Lb, Lc, uW, Units.val_mul, Units.val_pow_eq_pow_val, hu2, mul_inv_rev]
    linear_combination (-2 * (s : K) * ((x⁻¹ : Kˣ) : K) * ((y⁻¹ : Kˣ) : K) * ((z⁻¹ : Kˣ) : K)) * hs
      - (2 * (s : K) * ((x⁻¹ : Kˣ) : K)) * hyz
      - (2 * (s : K) * ((y⁻¹ : Kˣ) : K)) * hzx
      - (2 * (s : K) * ((z⁻¹ : Kˣ) : K)) * hxy
  · rw [huWinv]; simp only [La, Lb]
    linear_combination (4 * (x : K) * (s : K) ^ 2 * ((s⁻¹ : Kˣ) : K) ^ 2 * ((u2⁻¹ : Kˣ) : K)) * hyz
      + (4 * (x : K) * ((u2⁻¹ : Kˣ) : K)) * hs2 + (2 * (x : K)) * h2
  · rw [huWinv]; simp only [Lb, Lc]
    linear_combination (4 * (y : K) * (s : K) ^ 2 * ((s⁻¹ : Kˣ) : K) ^ 2 * ((u2⁻¹ : Kˣ) : K)) * hzx
      + (4 * (y : K) * ((u2⁻¹ : Kˣ) : K)) * hs2 + (2 * (y : K)) * h2
  · rw [huWinv]; simp only [Lc, La]
    linear_combination (4 * (z : K) * (s : K) ^ 2 * ((s⁻¹ : Kˣ) : K) ^ 2 * ((u2⁻¹ : Kˣ) : K)) * hxy
      + (4 * (z : K) * ((u2⁻¹ : Kˣ) : K)) * hs2 + (2 * (z : K)) * h2

/-- On the q-facet `x = 1, y = q, z = q⁻¹`, the barycentric weights `∝ (1/y, 1/z, 1/x)`
normalise to `(1, q², q) · (q² + q + 1)⁻¹`. -/
theorem qBarycentre_weights (q uS : Kˣ) (huS : (uS : K) = (q : K) ^ 2 + (q : K) + 1) :
    let uDen : Kˣ := uS * q⁻¹
    (1 + ((q⁻¹ : Kˣ) : K) + (q : K)) = (uDen : K) ∧
      (((q⁻¹ : Kˣ) : K) * ((uDen⁻¹ : Kˣ) : K) = ((uS⁻¹ : Kˣ) : K) ∧
       (q : K) * ((uDen⁻¹ : Kˣ) : K) = (q : K) ^ 2 * ((uS⁻¹ : Kˣ) : K) ∧
       1 * ((uDen⁻¹ : Kˣ) : K) = (q : K) * ((uS⁻¹ : Kˣ) : K)) := by
  intro uDen
  have hq := uinv_mul q
  have hDen : (uDen : K) = ((q : K) ^ 2 + (q : K) + 1) * ((q⁻¹ : Kˣ) : K) := by
    simp only [uDen, Units.val_mul, huS]
  have hDenInv : ((uDen⁻¹ : Kˣ) : K) = (q : K) * ((uS⁻¹ : Kˣ) : K) := by
    simp only [uDen, mul_inv_rev, inv_inv, Units.val_mul]
  refine ⟨?_, ?_, ?_, ?_⟩
  · rw [hDen]; linear_combination -((q : K) + 1) * hq
  · rw [hDenInv]; linear_combination ((uS⁻¹ : Kˣ) : K) * hq
  · rw [hDenInv]; ring
  · rw [hDenInv]; ring

/-- The **Kennelly q-barycentre** of a facet with corners `a, b, c` and side-conductance units
`x = c(a,b)`, `y = c(b,c)`, `z = c(c,a)` and sum unit `uS` (`uS = y⁻¹ + z⁻¹ + x⁻¹`):
barycentric weights proportional to `(y⁻¹, z⁻¹, x⁻¹)`. -/
def qBarycentre (x y z uS : Kˣ) (a b c : K × K) : K × K :=
  ((((y⁻¹ : Kˣ) : K) * a.1 + ((z⁻¹ : Kˣ) : K) * b.1 + ((x⁻¹ : Kˣ) : K) * c.1) * ((uS⁻¹ : Kˣ) : K),
   (((y⁻¹ : Kˣ) : K) * a.2 + ((z⁻¹ : Kˣ) : K) * b.2 + ((x⁻¹ : Kˣ) : K) * c.2) * ((uS⁻¹ : Kˣ) : K))

/-- At the Kennelly q-barycentre the affine field equals the harmonic centre value of the Kennelly star
with legs `s · y⁻¹, s · z⁻¹, s · x⁻¹` (`s = xy + yz + zx`). -/
theorem aff_qBarycentre_eq_kennelly (x y z s : Kˣ)
    (hs : (s : K) = (x : K) * (y : K) + (y : K) * (z : K) + (z : K) * (x : K))
    (g a b c : K × K) (k : K) :
    let uS : Kˣ := s * (x * y * z)⁻¹
    let uL : Kˣ := s ^ 2 * (x * y * z)⁻¹
    let La := (s : K) * ((y⁻¹ : Kˣ) : K)
    let Lb := (s : K) * ((z⁻¹ : Kˣ) : K)
    let Lc := (s : K) * ((x⁻¹ : Kˣ) : K)
    ((y⁻¹ : Kˣ) : K) + ((z⁻¹ : Kˣ) : K) + ((x⁻¹ : Kˣ) : K) = (uS : K) ∧
    La + Lb + Lc = (uL : K) ∧
    aff g k (qBarycentre x y z uS a b c) =
      (La * aff g k a + Lb * aff g k b + Lc * aff g k c) * ((uL⁻¹ : Kˣ) : K) := by
  intro uS uL La Lb Lc
  have hx := uinv_mul x; have hy := uinv_mul y; have hz := uinv_mul z; have hsi := uinv_mul s
  have hxy : (x : K) * (y : K) * ((x⁻¹ : Kˣ) : K) * ((y⁻¹ : Kˣ) : K) = 1 := by
    linear_combination (y : K) * ((y⁻¹ : Kˣ) : K) * hx + hy
  have hyz : (y : K) * (z : K) * ((y⁻¹ : Kˣ) : K) * ((z⁻¹ : Kˣ) : K) = 1 := by
    linear_combination (z : K) * ((z⁻¹ : Kˣ) : K) * hy + hz
  have hzx : (z : K) * (x : K) * ((z⁻¹ : Kˣ) : K) * ((x⁻¹ : Kˣ) : K) = 1 := by
    linear_combination (x : K) * ((x⁻¹ : Kˣ) : K) * hz + hx
  have hS' : ((y⁻¹ : Kˣ) : K) + ((z⁻¹ : Kˣ) : K) + ((x⁻¹ : Kˣ) : K) = (uS : K) := by
    simp only [uS, Units.val_mul, mul_inv_rev]
    linear_combination (-((x⁻¹ : Kˣ) : K) * ((y⁻¹ : Kˣ) : K) * ((z⁻¹ : Kˣ) : K)) * hs
      - ((x⁻¹ : Kˣ) : K) * hyz - ((y⁻¹ : Kˣ) : K) * hzx - ((z⁻¹ : Kˣ) : K) * hxy
  have hL : La + Lb + Lc = (uL : K) := by
    have h1 : (uL : K) = (s : K) * (uS : K) := by
      simp only [uL, uS, Units.val_mul, Units.val_pow_eq_pow_val]; ring
    rw [h1, ← hS']
    simp only [La, Lb, Lc]; ring
  refine ⟨hS', hL, ?_⟩
  have huL : ((uL⁻¹ : Kˣ) : K) = ((s⁻¹ : Kˣ) : K) * ((uS⁻¹ : Kˣ) : K) := by
    simp only [uL, uS, mul_inv_rev, inv_inv, Units.val_mul]
    rw [← inv_pow, Units.val_pow_eq_pow_val]
    ring
  have hSuS : (uS : K) * ((uS⁻¹ : Kˣ) : K) = 1 := uinv_mul uS
  rw [huL]
  simp only [aff, qBarycentre, La, Lb, Lc]
  have hsum : (((y⁻¹ : Kˣ) : K) + ((z⁻¹ : Kˣ) : K) + ((x⁻¹ : Kˣ) : K)) * ((uS⁻¹ : Kˣ) : K) = 1 := by
    rw [hS', hSuS]
  linear_combination (-(g.1 * a.1 + g.2 * a.2 + k) * ((y⁻¹ : Kˣ) : K) * ((uS⁻¹ : Kˣ) : K)
    - (g.1 * b.1 + g.2 * b.2 + k) * ((z⁻¹ : Kˣ) : K) * ((uS⁻¹ : Kˣ) : K)
    - (g.1 * c.1 + g.2 * c.2 + k) * ((x⁻¹ : Kˣ) : K) * ((uS⁻¹ : Kˣ) : K)) * hsi
    - k * hsum

/-- A stellar refinement tree; each node carries the (twice signed) area unit of its facet. -/
inductive Tri (K : Type*) [CommRing K] where
  | leaf (a : Kˣ) : Tri K
  | node (a : Kˣ) (t1 t2 t3 : Tri K) : Tri K

namespace Tri

/-- The area unit carried at the root of a tree. -/
def root : Tri K → Kˣ
  | leaf a => a
  | node a _ _ _ => a

/-- Each node's area is the sum of its children's root areas. -/
def Additive : Tri K → Prop
  | leaf _ => True
  | node a t1 t2 t3 =>
      (t1.root : K) + (t2.root : K) + (t3.root : K) = (a : K) ∧
        Additive t1 ∧ Additive t2 ∧ Additive t3

/-- The energies assigned to the leaves when `E` is split recursively by area. -/
def leafEnergies (E : K) : Tri K → List K
  | leaf _ => [E]
  | node a t1 t2 t3 =>
      leafEnergies (E * (t1.root : K) * ((a⁻¹ : Kˣ) : K)) t1 ++
      leafEnergies (E * (t2.root : K) * ((a⁻¹ : Kˣ) : K)) t2 ++
      leafEnergies (E * (t3.root : K) * ((a⁻¹ : Kˣ) : K)) t3

/-- Recursive area-proportional splitting of `E` over an additive tree conserves `E`. -/
theorem leafEnergies_sum (t : Tri K) (ht : t.Additive) (E : K) :
    (t.leafEnergies E).sum = E := by
  induction t generalizing E with
  | leaf a => simp [leafEnergies]
  | node a t1 t2 t3 ih1 ih2 ih3 =>
      obtain ⟨hsum, h1, h2, h3⟩ := ht
      simp only [leafEnergies, List.sum_append, ih1 h1, ih2 h2, ih3 h3]
      exact split_sum E a (t1.root : K) (t2.root : K) (t3.root : K) hsum

end Tri

/-- Cotangent conductance of the edge `u v` in a triangle of twice-area unit `uA`, opposite vertex `o`. -/
def cotW (u v o : K × K) (uA : Kˣ) : K := dot (sub u o) (sub v o) * ((uA⁻¹ : Kˣ) : K)

/-- The Kennelly q-barycentre in cleared coordinates: barycentric weights
`(D_b D_c : D_c D_a : D_a D_b)` scaled by `(uA²)⁻¹` where `uA = area2 a b c`. -/
def kenPt (a b c : K × K) (uA : Kˣ) : K × K :=
  let Da := dot (sub b a) (sub c a)
  let Db := dot (sub c b) (sub a b)
  let Dc := dot (sub a c) (sub b c)
  ((Db * Dc * a.1 + Dc * Da * b.1 + Da * Db * c.1) * ((uA⁻¹ : Kˣ) : K) ^ 2,
   (Db * Dc * a.2 + Dc * Da * b.2 + Da * Db * c.2) * ((uA⁻¹ : Kˣ) : K) ^ 2)

theorem kenSigma_eq (a b c : K × K) :
    dot (sub c b) (sub a b) * dot (sub a c) (sub b c) +
      dot (sub a c) (sub b c) * dot (sub b a) (sub c a) +
      dot (sub b a) (sub c a) * dot (sub c b) (sub a b) = area2 a b c ^ 2 := by
  simp only [dot, sub, area2]; ring

set_option maxHeartbeats 4000000 in
theorem kenPt_area_ab (a b c : K × K) (uA : Kˣ) (hA : (uA : K) = area2 a b c) :
    area2 (kenPt a b c uA) a b =
      dot (sub b a) (sub c a) * dot (sub c b) (sub a b) * ((uA⁻¹ : Kˣ) : K) := by
  have hu : area2 a b c * ((uA⁻¹ : Kˣ) : K) = 1 := by rw [← hA]; exact uinv_mul uA
  have hA2 : area2 a b c ^ 2 * ((uA⁻¹ : Kˣ) : K) ^ 2 = 1 := by rw [← mul_pow, hu, one_pow]
  set px := dot (sub c b) (sub a b) * dot (sub a c) (sub b c) * a.1 +
    dot (sub a c) (sub b c) * dot (sub b a) (sub c a) * b.1 +
    dot (sub b a) (sub c a) * dot (sub c b) (sub a b) * c.1
  set py := dot (sub c b) (sub a b) * dot (sub a c) (sub b c) * a.2 +
    dot (sub a c) (sub b c) * dot (sub b a) (sub c a) * b.2 +
    dot (sub b a) (sub c a) * dot (sub c b) (sub a b) * c.2
  have hcl :
      (a.1 * area2 a b c ^ 2 - px) * (b.2 * area2 a b c ^ 2 - py) -
      (a.2 * area2 a b c ^ 2 - py) * (b.1 * area2 a b c ^ 2 - px) =
      area2 a b c ^ 3 * (dot (sub b a) (sub c a) * dot (sub c b) (sub a b)) := by
    simp only [px, py, dot, sub, area2]; ring
  have hscale :
      area2 a b c ^ 2 * area2 (kenPt a b c uA) a b =
      ((a.1 * area2 a b c ^ 2 - px) * (b.2 * area2 a b c ^ 2 - py) -
       (a.2 * area2 a b c ^ 2 - py) * (b.1 * area2 a b c ^ 2 - px)) * ((uA⁻¹ : Kˣ) : K) ^ 2 := by
    change area2 a b c ^ 2 * ((a.1 - px * ((uA⁻¹ : Kˣ) : K) ^ 2) * (b.2 - py * ((uA⁻¹ : Kˣ) : K) ^ 2) -
      (a.2 - py * ((uA⁻¹ : Kˣ) : K) ^ 2) * (b.1 - px * ((uA⁻¹ : Kˣ) : K) ^ 2)) =
      ((a.1 * area2 a b c ^ 2 - px) * (b.2 * area2 a b c ^ 2 - py) -
       (a.2 * area2 a b c ^ 2 - py) * (b.1 * area2 a b c ^ 2 - px)) * ((uA⁻¹ : Kˣ) : K) ^ 2
    linear_combination (-(a.1 * b.2 - a.2 * b.1) * area2 a b c ^ 2) * hA2
  have hnum : area2 a b c ^ 2 * area2 (kenPt a b c uA) a b =
      area2 a b c * (dot (sub b a) (sub c a) * dot (sub c b) (sub a b)) := by
    rw [hscale, hcl]
    linear_combination (area2 a b c * (dot (sub b a) (sub c a) * dot (sub c b) (sub a b))) * hA2
  linear_combination ((uA⁻¹ : Kˣ) : K) ^ 2 * hnum
    - area2 (kenPt a b c uA) a b * hA2
    + (dot (sub b a) (sub c a) * dot (sub c b) (sub a b) * ((uA⁻¹ : Kˣ) : K)) * hu

set_option maxHeartbeats 4000000 in
theorem kenPt_oldSide_ab (a b c : K × K) (uA uDa uDb : Kˣ)
    (hA : (uA : K) = area2 a b c)
    (ha : (uDa : K) = dot (sub b a) (sub c a)) (hb : (uDb : K) = dot (sub c b) (sub a b)) :
    let uAab : Kˣ := uDa * uDb * uA⁻¹
    area2 (kenPt a b c uA) a b = (uAab : K) ∧
      cotW a b (kenPt a b c uA) uAab = -cotW a b c uA := by
  intro uAab
  have hAab : area2 (kenPt a b c uA) a b = (uAab : K) := by
    rw [kenPt_area_ab a b c uA hA]
    simp only [uAab, Units.val_mul, ha, hb]
  refine ⟨hAab, ?_⟩
  have hu : area2 a b c * ((uA⁻¹ : Kˣ) : K) = 1 := by rw [← hA]; exact uinv_mul uA
  have hA2 : area2 a b c ^ 2 * ((uA⁻¹ : Kˣ) : K) ^ 2 = 1 := by rw [← mul_pow, hu, one_pow]
  have hA4 : area2 a b c ^ 4 * ((uA⁻¹ : Kˣ) : K) ^ 4 = 1 := by rw [← mul_pow, hu, one_pow]
  have hnum :
      dot (sub a (kenPt a b c uA)) (sub b (kenPt a b c uA)) * area2 a b c ^ 4 =
        -(dot (sub a c) (sub b c) * (dot (sub b a) (sub c a) * dot (sub c b) (sub a b))) *
          area2 a b c ^ 2 := by
    set px := dot (sub c b) (sub a b) * dot (sub a c) (sub b c) * a.1 +
      dot (sub a c) (sub b c) * dot (sub b a) (sub c a) * b.1 +
      dot (sub b a) (sub c a) * dot (sub c b) (sub a b) * c.1
    set py := dot (sub c b) (sub a b) * dot (sub a c) (sub b c) * a.2 +
      dot (sub a c) (sub b c) * dot (sub b a) (sub c a) * b.2 +
      dot (sub b a) (sub c a) * dot (sub c b) (sub a b) * c.2
    have hcl :
        (a.1 * area2 a b c ^ 2 - px) * (b.1 * area2 a b c ^ 2 - px) +
        (a.2 * area2 a b c ^ 2 - py) * (b.2 * area2 a b c ^ 2 - py) =
        -(dot (sub a c) (sub b c) * (dot (sub b a) (sub c a) * dot (sub c b) (sub a b))) *
          area2 a b c ^ 2 := by
      simp only [px, py, dot, sub, area2]; ring
    have hsc :
        dot (sub a (kenPt a b c uA)) (sub b (kenPt a b c uA)) * area2 a b c ^ 4 =
        (a.1 * area2 a b c ^ 2 - px) * (b.1 * area2 a b c ^ 2 - px) +
        (a.2 * area2 a b c ^ 2 - py) * (b.2 * area2 a b c ^ 2 - py) := by
      change ((a.1 - px * ((uA⁻¹ : Kˣ) : K) ^ 2) * (b.1 - px * ((uA⁻¹ : Kˣ) : K) ^ 2) +
              (a.2 - py * ((uA⁻¹ : Kˣ) : K) ^ 2) * (b.2 - py * ((uA⁻¹ : Kˣ) : K) ^ 2)) *
              area2 a b c ^ 4 = _
      linear_combination (-(a.1 + b.1) * px * area2 a b c ^ 2 - (a.2 + b.2) * py * area2 a b c ^ 2) * hA2
        + (px ^ 2 + py ^ 2) * hA4
    rw [hsc, hcl]
  have hda : dot (sub b a) (sub c a) * ((uDa⁻¹ : Kˣ) : K) = 1 := by rw [← ha]; exact uinv_mul uDa
  have hdb : dot (sub c b) (sub a b) * ((uDb⁻¹ : Kˣ) : K) = 1 := by rw [← hb]; exact uinv_mul uDb
  have huAabInv : ((uAab⁻¹ : Kˣ) : K) =
      (uA : K) * ((uDb⁻¹ : Kˣ) : K) * ((uDa⁻¹ : Kˣ) : K) := by
    simp only [uAab, mul_inv_rev, inv_inv, Units.val_mul]
    ring
  simp only [cotW, huAabInv, hA]
  have hdot : dot (sub a (kenPt a b c uA)) (sub b (kenPt a b c uA)) =
      -(dot (sub a c) (sub b c) * (dot (sub b a) (sub c a) * dot (sub c b) (sub a b))) *
        ((uA⁻¹ : Kˣ) : K) ^ 2 := by
    linear_combination ((uA⁻¹ : Kˣ) : K) ^ 4 * hnum
      - dot (sub a (kenPt a b c uA)) (sub b (kenPt a b c uA)) * hA4
      + (-(dot (sub a c) (sub b c) * (dot (sub b a) (sub c a) * dot (sub c b) (sub a b))) *
        ((uA⁻¹ : Kˣ) : K) ^ 2) * hA2
  rw [hdot]
  linear_combination
    (-dot (sub a c) (sub b c) * ((uA⁻¹ : Kˣ) : K) * (dot (sub c b) (sub a b) * ((uDb⁻¹ : Kˣ) : K)) *
      (area2 a b c * ((uA⁻¹ : Kˣ) : K))) * hda
    + (-dot (sub a c) (sub b c) * ((uA⁻¹ : Kˣ) : K) * (area2 a b c * ((uA⁻¹ : Kˣ) : K))) * hdb
    + (-dot (sub a c) (sub b c) * ((uA⁻¹ : Kˣ) : K)) * hu

/-- `kenPt` does not depend on which corner is listed first. -/
theorem kenPt_rotate (a b c : K × K) (uA : Kˣ) : kenPt b c a uA = kenPt a b c uA := by
  simp only [kenPt]
  ext <;> simp only [dot, sub] <;> ring

set_option maxHeartbeats 4000000 in
/-- The leg from the centre to `a` gets twice the Kennelly leg `2 s / y`; for cotangent
conductances `s = xy + yz + zx = 1`, so this is `2 A · D_a⁻¹`. -/
theorem kenPt_leg_a (a b c : K × K) (uA uDa uDb uDc : Kˣ)
    (hA : (uA : K) = area2 a b c)
    (ha : (uDa : K) = dot (sub b a) (sub c a))
    (hb : (uDb : K) = dot (sub c b) (sub a b))
    (hc : (uDc : K) = dot (sub a c) (sub b c)) :
    let uAab : Kˣ := uDa * uDb * uA⁻¹
    let uAca : Kˣ := uDc * uDa * uA⁻¹
    area2 (kenPt a b c uA) a b = (uAab : K) ∧
    area2 (kenPt a b c uA) c a = (uAca : K) ∧
    cotW (kenPt a b c uA) a b uAab + cotW (kenPt a b c uA) a c uAca =
      2 * area2 a b c * ((uDa⁻¹ : Kˣ) : K) := by
  intro uAab uAca
  have hAab : area2 (kenPt a b c uA) a b = (uAab : K) := by
    rw [kenPt_area_ab a b c uA hA]; simp only [uAab, Units.val_mul, ha, hb]
  have hAca : area2 (kenPt a b c uA) c a = (uAca : K) := by
    have hrot : area2 c a b = area2 a b c := by simp only [area2]; ring
    have h1 := kenPt_area_ab c a b uA (by rw [hrot]; exact hA)
    rw [kenPt_rotate, kenPt_rotate] at h1
    rw [h1]; simp only [uAca, Units.val_mul, ha, hc]
  refine ⟨hAab, hAca, ?_⟩
  have hu : area2 a b c * ((uA⁻¹ : Kˣ) : K) = 1 := by rw [← hA]; exact uinv_mul uA
  have hA2 : area2 a b c ^ 2 * ((uA⁻¹ : Kˣ) : K) ^ 2 = 1 := by rw [← mul_pow, hu, one_pow]
  have hdb : dot (sub c b) (sub a b) * ((uDb⁻¹ : Kˣ) : K) = 1 := by rw [← hb]; exact uinv_mul uDb
  have hdc : dot (sub a c) (sub b c) * ((uDc⁻¹ : Kˣ) : K) = 1 := by rw [← hc]; exact uinv_mul uDc
  set px := dot (sub c b) (sub a b) * dot (sub a c) (sub b c) * a.1 +
    dot (sub a c) (sub b c) * dot (sub b a) (sub c a) * b.1 +
    dot (sub b a) (sub c a) * dot (sub c b) (sub a b) * c.1
  set py := dot (sub c b) (sub a b) * dot (sub a c) (sub b c) * a.2 +
    dot (sub a c) (sub b c) * dot (sub b a) (sub c a) * b.2 +
    dot (sub b a) (sub c a) * dot (sub c b) (sub a b) * c.2
  have hcl :
      ((px - b.1 * area2 a b c ^ 2) * (a.1 - b.1) + (py - b.2 * area2 a b c ^ 2) * (a.2 - b.2)) *
        dot (sub a c) (sub b c) +
      ((px - c.1 * area2 a b c ^ 2) * (a.1 - c.1) + (py - c.2 * area2 a b c ^ 2) * (a.2 - c.2)) *
        dot (sub c b) (sub a b) =
      2 * dot (sub c b) (sub a b) * dot (sub a c) (sub b c) * area2 a b c ^ 2 := by
    simp only [px, py, dot, sub, area2]; ring
  have hd1 : dot (sub (kenPt a b c uA) b) (sub a b) * area2 a b c ^ 2 =
      (px - b.1 * area2 a b c ^ 2) * (a.1 - b.1) + (py - b.2 * area2 a b c ^ 2) * (a.2 - b.2) := by
    change ((px * ((uA⁻¹ : Kˣ) : K) ^ 2 - b.1) * (a.1 - b.1) +
            (py * ((uA⁻¹ : Kˣ) : K) ^ 2 - b.2) * (a.2 - b.2)) * area2 a b c ^ 2 = _
    linear_combination (px * (a.1 - b.1) + py * (a.2 - b.2)) * hA2
  have hd2 : dot (sub (kenPt a b c uA) c) (sub a c) * area2 a b c ^ 2 =
      (px - c.1 * area2 a b c ^ 2) * (a.1 - c.1) + (py - c.2 * area2 a b c ^ 2) * (a.2 - c.2) := by
    change ((px * ((uA⁻¹ : Kˣ) : K) ^ 2 - c.1) * (a.1 - c.1) +
            (py * ((uA⁻¹ : Kˣ) : K) ^ 2 - c.2) * (a.2 - c.2)) * area2 a b c ^ 2 = _
    linear_combination (px * (a.1 - c.1) + py * (a.2 - c.2)) * hA2
  have hcomb :
      dot (sub (kenPt a b c uA) b) (sub a b) * dot (sub a c) (sub b c) +
      dot (sub (kenPt a b c uA) c) (sub a c) * dot (sub c b) (sub a b) =
      2 * dot (sub c b) (sub a b) * dot (sub a c) (sub b c) := by
    have hmul :
        (dot (sub (kenPt a b c uA) b) (sub a b) * dot (sub a c) (sub b c) +
         dot (sub (kenPt a b c uA) c) (sub a c) * dot (sub c b) (sub a b)) * area2 a b c ^ 2 =
        2 * dot (sub c b) (sub a b) * dot (sub a c) (sub b c) * area2 a b c ^ 2 := by
      linear_combination dot (sub a c) (sub b c) * hd1 + dot (sub c b) (sub a b) * hd2 + hcl
    linear_combination ((uA⁻¹ : Kˣ) : K) ^ 2 * hmul
      - (dot (sub (kenPt a b c uA) b) (sub a b) * dot (sub a c) (sub b c) +
         dot (sub (kenPt a b c uA) c) (sub a c) * dot (sub c b) (sub a b) -
         2 * dot (sub c b) (sub a b) * dot (sub a c) (sub b c)) * hA2
  have huAabInv : ((uAab⁻¹ : Kˣ) : K) =
      area2 a b c * ((uDb⁻¹ : Kˣ) : K) * ((uDa⁻¹ : Kˣ) : K) := by
    simp only [uAab, mul_inv_rev, inv_inv, Units.val_mul, hA]; ring
  have huAcaInv : ((uAca⁻¹ : Kˣ) : K) =
      area2 a b c * ((uDc⁻¹ : Kˣ) : K) * ((uDa⁻¹ : Kˣ) : K) := by
    simp only [uAca, mul_inv_rev, inv_inv, Units.val_mul, hA]; ring
  simp only [cotW, huAabInv, huAcaInv]
  linear_combination
    (area2 a b c * ((uDa⁻¹ : Kˣ) : K) * ((uDb⁻¹ : Kˣ) : K) * ((uDc⁻¹ : Kˣ) : K)) * hcomb
    + (area2 a b c * ((uDa⁻¹ : Kˣ) : K) *
        (dot (sub (kenPt a b c uA) b) (sub a b) * ((uDb⁻¹ : Kˣ) : K) - 2)) * (-hdc)
    + (area2 a b c * ((uDa⁻¹ : Kˣ) : K) *
        (dot (sub (kenPt a b c uA) c) (sub a c) * ((uDc⁻¹ : Kˣ) : K) -
          2 * dot (sub a c) (sub b c) * ((uDc⁻¹ : Kˣ) : K))) * (-hdb)

theorem kennelly_weights_cleared (uDa uDb uDc uA : Kˣ) (u v w : K)
    (hs : (uDb : K) * (uDc : K) + (uDc : K) * (uDa : K) + (uDa : K) * (uDb : K) = (uA : K) ^ 2) :
    let x : Kˣ := uDc * uA⁻¹
    let y : Kˣ := uDa * uA⁻¹
    let z : Kˣ := uDb * uA⁻¹
    let uS : Kˣ := uA ^ 3 * (uDa * uDb * uDc)⁻¹
    ((y⁻¹ : Kˣ) : K) + ((z⁻¹ : Kˣ) : K) + ((x⁻¹ : Kˣ) : K) = (uS : K) ∧
    (((y⁻¹ : Kˣ) : K) * u + ((z⁻¹ : Kˣ) : K) * v + ((x⁻¹ : Kˣ) : K) * w) * ((uS⁻¹ : Kˣ) : K) =
      ((uDb : K) * (uDc : K) * u + (uDc : K) * (uDa : K) * v + (uDa : K) * (uDb : K) * w) *
        ((uA⁻¹ : Kˣ) : K) ^ 2 := by
  intro x y z uS
  have ha := uinv_mul uDa; have hb := uinv_mul uDb; have hc := uinv_mul uDc; have hA := uinv_mul uA
  have hxy : (uDa : K) * (uDb : K) * ((uDa⁻¹ : Kˣ) : K) * ((uDb⁻¹ : Kˣ) : K) = 1 := by
    linear_combination (uDb : K) * ((uDb⁻¹ : Kˣ) : K) * ha + hb
  have hyz : (uDb : K) * (uDc : K) * ((uDb⁻¹ : Kˣ) : K) * ((uDc⁻¹ : Kˣ) : K) = 1 := by
    linear_combination (uDc : K) * ((uDc⁻¹ : Kˣ) : K) * hb + hc
  have hzx : (uDc : K) * (uDa : K) * ((uDc⁻¹ : Kˣ) : K) * ((uDa⁻¹ : Kˣ) : K) = 1 := by
    linear_combination (uDa : K) * ((uDa⁻¹ : Kˣ) : K) * hc + ha
  constructor
  · simp only [x, y, z, uS, mul_inv_rev, inv_inv, Units.val_mul, Units.val_pow_eq_pow_val]
    linear_combination ((uA : K) * ((uDa⁻¹ : Kˣ) : K) * ((uDb⁻¹ : Kˣ) : K) * ((uDc⁻¹ : Kˣ) : K)) * hs
      - ((uA : K) * ((uDa⁻¹ : Kˣ) : K)) * hyz
      - ((uA : K) * ((uDb⁻¹ : Kˣ) : K)) * hzx
      - ((uA : K) * ((uDc⁻¹ : Kˣ) : K)) * hxy
  · simp only [x, y, z, uS, mul_inv_rev, inv_inv, Units.val_mul]
    rw [← inv_pow, Units.val_pow_eq_pow_val]
    linear_combination
      ((uDb : K) * (uDc : K) * u * ((uA⁻¹ : Kˣ) : K) ^ 2 * ((uA : K) * ((uA⁻¹ : Kˣ) : K))) * ha
      + ((uDc : K) * (uDa : K) * v * ((uA⁻¹ : Kˣ) : K) ^ 2 * ((uA : K) * ((uA⁻¹ : Kˣ) : K))) * hb
      + ((uDa : K) * (uDb : K) * w * ((uA⁻¹ : Kˣ) : K) ^ 2 * ((uA : K) * ((uA⁻¹ : Kˣ) : K))) * hc
      + (((uDb : K) * (uDc : K) * u + (uDc : K) * (uDa : K) * v + (uDa : K) * (uDb : K) * w) *
        ((uA⁻¹ : Kˣ) : K) ^ 2) * hA

/-- The Kennelly q-barycentre of the parent's cotangent conductances is `kenPt`. -/
theorem qBarycentre_eq_kenPt (a b c : K × K) (uA uDa uDb uDc : Kˣ)
    (hA : (uA : K) = area2 a b c)
    (ha : (uDa : K) = dot (sub b a) (sub c a))
    (hb : (uDb : K) = dot (sub c b) (sub a b))
    (hc : (uDc : K) = dot (sub a c) (sub b c)) :
    let uS : Kˣ := uA ^ 3 * (uDa * uDb * uDc)⁻¹
    qBarycentre (uDc * uA⁻¹) (uDa * uA⁻¹) (uDb * uA⁻¹) uS a b c = kenPt a b c uA := by
  intro uS
  have hs : (uDb : K) * (uDc : K) + (uDc : K) * (uDa : K) + (uDa : K) * (uDb : K) = (uA : K) ^ 2 := by
    rw [hA, ha, hb, hc]; exact kenSigma_eq a b c
  simp only [qBarycentre, kenPt]
  ext
  · rw [← ha, ← hb, ← hc]; exact (kennelly_weights_cleared uDa uDb uDc uA a.1 b.1 c.1 hs).2
  · rw [← ha, ← hb, ← hc]; exact (kennelly_weights_cleared uDa uDb uDc uA a.2 b.2 c.2 hs).2

/-- **At the Kennelly q-barycentre the cotangent refinement is the doubled, reversed Kennelly star.** -/
theorem qBarycentre_refinement_doubledKennelly (a b c : K × K) (uA uDa uDb uDc : Kˣ)
    (hA : (uA : K) = area2 a b c)
    (ha : (uDa : K) = dot (sub b a) (sub c a))
    (hb : (uDb : K) = dot (sub c b) (sub a b))
    (hc : (uDc : K) = dot (sub a c) (sub b c)) :
    let uS : Kˣ := uA ^ 3 * (uDa * uDb * uDc)⁻¹
    let p := qBarycentre (uDc * uA⁻¹) (uDa * uA⁻¹) (uDb * uA⁻¹) uS a b c
    let uAab : Kˣ := uDa * uDb * uA⁻¹
    let uAca : Kˣ := uDc * uDa * uA⁻¹
    area2 p a b = (uAab : K) ∧
    area2 p c a = (uAca : K) ∧
    cotW a b p uAab = -cotW a b c uA ∧
    cotW p a b uAab + cotW p a c uAca = 2 * area2 a b c * ((uDa⁻¹ : Kˣ) : K) := by
  intro uS p uAab uAca
  have hp : p = kenPt a b c uA := qBarycentre_eq_kenPt a b c uA uDa uDb uDc hA ha hb hc
  rw [hp]
  have h1 := kenPt_oldSide_ab a b c uA uDa uDb hA ha hb
  have h2 := kenPt_leg_a a b c uA uDa uDb uDc hA ha hb hc
  exact ⟨h1.1, h2.2.1, h1.2, h2.2.2⟩

/-- Planar cross product `u × v`. -/
def cross (u v : K × K) : K := u.1 * v.2 - u.2 * v.1

/-- **No local area split on a star** over any `[CommRing K] [NoZeroDivisors K]`. -/
theorem star_share_const [NoZeroDivisors K] (h2 : (2 : K) ≠ 0) (u v w : K × K)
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
perpendicular to the opposite side (shown for `a`; the others follow by `kenPt_rotate`). -/
theorem kenPt_orthocentre (a b c : K × K) (uA : Kˣ) (hA : (uA : K) = area2 a b c) :
    dot (sub (kenPt a b c uA) a) (sub b c) = 0 := by
  have hu : area2 a b c * ((uA⁻¹ : Kˣ) : K) = 1 := by rw [← hA]; exact uinv_mul uA
  have hA2 : area2 a b c ^ 2 * ((uA⁻¹ : Kˣ) : K) ^ 2 = 1 := by rw [← mul_pow, hu, one_pow]
  set px := dot (sub c b) (sub a b) * dot (sub a c) (sub b c) * a.1 +
    dot (sub a c) (sub b c) * dot (sub b a) (sub c a) * b.1 +
    dot (sub b a) (sub c a) * dot (sub c b) (sub a b) * c.1
  set py := dot (sub c b) (sub a b) * dot (sub a c) (sub b c) * a.2 +
    dot (sub a c) (sub b c) * dot (sub b a) (sub c a) * b.2 +
    dot (sub b a) (sub c a) * dot (sub c b) (sub a b) * c.2
  have hcl : (px - a.1 * area2 a b c ^ 2) * (b.1 - c.1) +
      (py - a.2 * area2 a b c ^ 2) * (b.2 - c.2) = 0 := by
    simp only [px, py, dot, sub, area2]; ring
  change (px * ((uA⁻¹ : Kˣ) : K) ^ 2 - a.1) * (b.1 - c.1) +
      (py * ((uA⁻¹ : Kˣ) : K) ^ 2 - a.2) * (b.2 - c.2) = 0
  linear_combination ((uA⁻¹ : Kˣ) : K) ^ 2 * hcl
    + (a.1 * (b.1 - c.1) + a.2 * (b.2 - c.2)) * hA2

/-! ## The full statement, item by item

`prop:facet-stellar-area-split` in full `[CommRing]` generality: items 1–3 division-free over every
commutative ring `R`, items 4–6 over every commutative ring `K` with explicit unit denominators. -/

/-- **`prop:facet-stellar-area-split`, all six items over `[CommRing]`.** -/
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
    (∀ (E : K) (A : Kˣ) (a1 a2 a3 : K), a1 + a2 + a3 = (A : K) →
        E * a1 * ((A⁻¹ : Kˣ) : K) + E * a2 * ((A⁻¹ : Kˣ) : K) + E * a3 * ((A⁻¹ : Kˣ) : K) = E) ∧
    (∀ (t : Tri K), t.Additive → ∀ E : K, (t.leafEnergies E).sum = E) ∧
    -- Item 5: the doubled Kennelly star with reversed sides is Kron-exact
    (∀ u2 x y z s : Kˣ, (u2 : K) = 2 →
        (s : K) = (x : K) * (y : K) + (y : K) * (z : K) + (z : K) * (x : K) →
        let La := 2 * (s : K) * ((y⁻¹ : Kˣ) : K)
        let Lb := 2 * (s : K) * ((z⁻¹ : Kˣ) : K)
        let Lc := 2 * (s : K) * ((x⁻¹ : Kˣ) : K)
        let W := La + Lb + Lc
        let uW : Kˣ := u2 * s ^ 2 * (x * y * z)⁻¹
        W = (uW : K) ∧
          (-(x : K) + La * Lb * ((uW⁻¹ : Kˣ) : K) = (x : K) ∧
           -(y : K) + Lb * Lc * ((uW⁻¹ : Kˣ) : K) = (y : K) ∧
           -(z : K) + Lc * La * ((uW⁻¹ : Kˣ) : K) = (z : K))) ∧
    -- Item 6: it is the cotangent refinement at the Kennelly q-barycentre
    (∀ a b c : K × K,
        dot (sub c b) (sub a b) * dot (sub a c) (sub b c) +
          dot (sub a c) (sub b c) * dot (sub b a) (sub c a) +
          dot (sub b a) (sub c a) * dot (sub c b) (sub a b) = area2 a b c ^ 2) ∧
    (∀ (a b c : K × K) (uA uDa uDb uDc : Kˣ),
        (uA : K) = area2 a b c → (uDa : K) = dot (sub b a) (sub c a) →
        (uDb : K) = dot (sub c b) (sub a b) → (uDc : K) = dot (sub a c) (sub b c) →
        let uS : Kˣ := uA ^ 3 * (uDa * uDb * uDc)⁻¹
        let p := qBarycentre (uDc * uA⁻¹) (uDa * uA⁻¹) (uDb * uA⁻¹) uS a b c
        let uAab : Kˣ := uDa * uDb * uA⁻¹
        let uAca : Kˣ := uDc * uDa * uA⁻¹
        area2 p a b = (uAab : K) ∧ area2 p c a = (uAca : K) ∧
        cotW a b p uAab = -cotW a b c uA ∧
        cotW p a b uAab + cotW p a c uAca = 2 * area2 a b c * ((uDa⁻¹ : Kˣ) : K)) :=
  ⟨area2_stellar_add, fun g k p a b c => ⟨cotEnergy2_eq g k a b c, child_share g k p a b c⟩,
    linear_precision, split_sum, Tri.leafEnergies_sum,
    fun u2 x y z s hu2 hs => doubledKennelly_reversed_kronExact u2 x y z s hu2 hs,
    kenSigma_eq,
    fun a b c uA uDa uDb uDc hA ha hb hc =>
      qBarycentre_refinement_doubledKennelly a b c uA uDa uDb uDc hA ha hb hc⟩

end UnitRing

end MathlibExt.Electrical.FacetStellarCotan
