import QOU.BringsSurface.ColourCubicIso50a1
import QOU.BringsSurface.ColorEllipticStatement
import BraidKnotOctonion.color_elliptic
import Mathlib.AlgebraicGeometry.EllipticCurve.Weierstrass
import Mathlib.FieldTheory.Separable
import Mathlib.FieldTheory.IsAlgClosed.Basic
import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
import Mathlib.Tactic.ComputeDegree
import Mathlib.Algebra.Algebra.Rat

/-!
# The colour cubic and its elliptic curves: the block, formalised

Owner ruling 2026-12-11 ("Formalise now"), block `prop:color-elliptic`. The old reference
`QOU.Brings.color_elliptic_of_powerSum` proves only the elimination step. This module proves the
algebraic content of both items; `ColourCubicIso50a1.lean` supplies the map to 50a1.

* `h3_in_bring_ideal` — on Bring's surface `p₁ = p₂ = p₃ = 0`, `h₃(x₂, x₀, x₁) = 0`: an explicit
  identity `6 h₃ = A p₁ + 3(x₀+x₁+x₂) p₂ + 2 p₃`.
* `colourCubic_smooth` — item 1, smoothness: over a reduced ring in which `60` is a unit, the
  three partial derivatives of `h₃(X, z, w)` vanish together only at `X = z = w = 0`, which is not a point of
  `P²`. (Nullstellensatz certificates: `60 X⁴, 60 z⁴, 60 w⁴` lie in the Jacobian ideal.)
* `disc_eq_neg_sextic` — the discriminant of `F(·, z)` in `X` is `−D(z, w)` (homogeneous form),
  and `disc_eq_prod_sq` — for a split cubic it is `∏ (rᵢ − rⱼ)²`, so a fibre has a repeated root
  exactly over a zero of `D`.
* `sextic_at_infinity` — `D(1, 0) = 16`, so `z = ∞` is not a branch point.
* `sextic_bezout`, `sextic_separable`, `sextic_six_roots` — over an integral domain that is a
  `ℚ`-algebra and over which `D` splits, `D` has six distinct zeros; the splitting hypothesis is
  discharged over `AlgebraicClosure ℚ` in `sextic_six_roots_algClosure`.
* `ellipticFibre`, `ellipticFibre_Δ`, `ellipticFibre_isElliptic_iff`, `ellipticFibre_j` —
  item 2: `E_z : y² = F(X, z)` is the Weierstrass curve `[0, z+1, 0, z²+z+1, z³+z²+z+1]`; its
  discriminant is `−16 D(z, 1)`, so over a ring in which `2` is a unit it is elliptic exactly
  where `D(z, 1)` is a unit, and `j(E_z) · D(z, 1) = 256 (2z² + z + 2)³`, which gives `128` at
  `z = 0` and `110592/739` at `z = 2`, so it is not constant.

## Cited, not formalised

That a smooth plane cubic has genus `1` (degree–genus formula, Hartshorne) and that a projective
equivalence preserves the `j`-invariant. Everything else in the block is a polynomial identity or
a finite computation here.
-/

namespace QOU.BringsSurface.ColourEllipticBlock

open QOU.BringsSurface.ColourCubicIso50a1 Polynomial

/-! ## The cubic on Bring's surface -/

/-- `6 h₃(x₂, x₀, x₁)` lies in the ideal `(p₁, p₂, p₃)` of Bring's surface. -/
theorem h3_in_bring_ideal {R : Type*} [CommRing R] (x0 x1 x2 x3 x4 : R) :
    6 * colourCubic x2 x0 x1 =
      (x0 ^ 2 + 2 * x0 * x1 + 2 * x0 * x2 - x0 * x3 - x0 * x4 + x1 ^ 2 + 2 * x1 * x2 - x1 * x3
          - x1 * x4 + x2 ^ 2 - x2 * x3 - x2 * x4 - 2 * x3 ^ 2 + 2 * x3 * x4 - 2 * x4 ^ 2) *
          (x0 + x1 + x2 + x3 + x4) +
        3 * (x0 + x1 + x2) * (x0 ^ 2 + x1 ^ 2 + x2 ^ 2 + x3 ^ 2 + x4 ^ 2) +
        2 * (x0 ^ 3 + x1 ^ 3 + x2 ^ 3 + x3 ^ 3 + x4 ^ 3) := by
  simp only [colourCubic]; ring

/-- On Bring's surface (with `6` a unit), each colour coordinate satisfies the cubic. -/
theorem h3_vanishes_on_bring {R : Type*} [CommRing R] (h6 : IsUnit (6 : R)) (x0 x1 x2 x3 x4 : R)
    (p1 : x0 + x1 + x2 + x3 + x4 = 0) (p2 : x0 ^ 2 + x1 ^ 2 + x2 ^ 2 + x3 ^ 2 + x4 ^ 2 = 0)
    (p3 : x0 ^ 3 + x1 ^ 3 + x2 ^ 3 + x3 ^ 3 + x4 ^ 3 = 0) : colourCubic x2 x0 x1 = 0 := by
  have h := h3_in_bring_ideal x0 x1 x2 x3 x4
  rw [p1, p2, p3] at h
  simp only [mul_zero, add_zero] at h
  exact h6.mul_right_eq_zero.mp h

/-! ## Item 1: smoothness of the plane cubic -/

/-- `∂h₃/∂X`. -/
def hX {R : Type*} [CommRing R] (X z w : R) : R :=
  3 * X ^ 2 + 2 * (z + w) * X + (z ^ 2 + z * w + w ^ 2)
/-- `∂h₃/∂z`. -/
def hz {R : Type*} [CommRing R] (X z w : R) : R :=
  X ^ 2 + (2 * z + w) * X + (3 * z ^ 2 + 2 * z * w + w ^ 2)
/-- `∂h₃/∂w`. -/
def hw {R : Type*} [CommRing R] (X z w : R) : R :=
  X ^ 2 + (z + 2 * w) * X + (z ^ 2 + 2 * z * w + 3 * w ^ 2)

/-- Euler: `3 h₃ = X ∂_X h₃ + z ∂_z h₃ + w ∂_w h₃`, so a common zero of the partials lies on the
curve. -/
theorem euler {R : Type*} [CommRing R] (X z w : R) :
    3 * colourCubic X z w = X * hX X z w + z * hz X z w + w * hw X z w := by
  simp only [colourCubic, hX, hz, hw]; ring

/-- Nullstellensatz certificates: `60 X⁴`, `60 z⁴`, `60 w⁴` lie in the Jacobian ideal. -/
theorem jacobian_certificates {R : Type*} [CommRing R] (X z w : R) :
    60 * X ^ 4 = (20 * X ^ 2 - 15 * X * w - 15 * X * z + 12 * w * z) * hX X z w +
        (5 * X * z - 3 * w * z) * hz X z w + (5 * X * w - 3 * w * z) * hw X z w ∧
      60 * z ^ 4 = (-3 * X * w + 5 * X * z) * hX X z w +
        (12 * X * w - 15 * X * z - 15 * w * z + 20 * z ^ 2) * hz X z w +
        (-3 * X * w + 5 * w * z) * hw X z w ∧
      60 * w ^ 4 = (2 * X * w - 6 * w ^ 2 + 6 * z ^ 2) * hX X z w +
        (12 * X * w + 24 * w ^ 2 + 20 * w * z + 6 * z ^ 2) * hz X z w +
        (-18 * X * w + 14 * w ^ 2 - 30 * w * z - 24 * z ^ 2) * hw X z w := by
  simp only [hX, hz, hw]; refine ⟨by ring, by ring, by ring⟩

/-- **Item 1, smoothness.** Over a reduced commutative ring in which `60` is a unit (for
example a field of characteristic zero), the partial derivatives of `h₃` have no common zero
other than `0`: the plane cubic `h₃ = 0` is smooth. -/
theorem colourCubic_smooth {R : Type*} [CommRing R] [IsReduced R] (h60 : IsUnit (60 : R))
    (X z w : R) (h1 : hX X z w = 0) (h2 : hz X z w = 0) (h3 : hw X z w = 0) :
    X = 0 ∧ z = 0 ∧ w = 0 := by
  obtain ⟨c1, c2, c3⟩ := jacobian_certificates X z w
  rw [h1, h2, h3] at c1 c2 c3
  simp only [mul_zero, add_zero] at c1 c2 c3
  exact ⟨IsReduced.eq_zero X ⟨4, h60.mul_right_eq_zero.mp c1⟩,
    IsReduced.eq_zero z ⟨4, h60.mul_right_eq_zero.mp c2⟩,
    IsReduced.eq_zero w ⟨4, h60.mul_right_eq_zero.mp c3⟩⟩

/-! ## Item 1: the branch locus -/

/-- The binary sextic `D(z, w)`. -/
def sextic {R : Type*} [CommRing R] (z w : R) : R :=
  16 * z ^ 6 + 24 * z ^ 5 * w + 35 * z ^ 4 * w ^ 2 + 50 * z ^ 3 * w ^ 3 + 35 * z ^ 2 * w ^ 4 +
    24 * z * w ^ 5 + 16 * w ^ 6

/-- Discriminant of the monic cubic `X³ + b X² + c X + d`. -/
def disc3 {R : Type*} [CommRing R] (b c d : R) : R :=
  b ^ 2 * c ^ 2 - 4 * c ^ 3 - 4 * b ^ 3 * d - 27 * d ^ 2 + 18 * b * c * d

/-- For a split cubic, the discriminant is the product of the squared root differences. -/
theorem disc_eq_prod_sq {R : Type*} [CommRing R] (r1 r2 r3 : R) :
    disc3 (-(r1 + r2 + r3)) (r1 * r2 + r1 * r3 + r2 * r3) (-(r1 * r2 * r3)) =
      ((r1 - r2) * (r1 - r3) * (r2 - r3)) ^ 2 := by
  simp only [disc3]; ring

/-- **The discriminant of `h₃(·, z, w)` in `X` is `−D(z, w)`.** -/
theorem disc_eq_neg_sextic {R : Type*} [CommRing R] (z w : R) :
    disc3 (z + w) (z ^ 2 + z * w + w ^ 2) (z ^ 3 + z ^ 2 * w + z * w ^ 2 + w ^ 3) =
      -sextic z w := by
  simp only [disc3, sextic]; ring

/-- In an integral domain, over `[z : w]`, let `r₁, r₂, r₃` be the three colour roots of `h₃(·, z, w)`
(Vieta: `h₃(X, z, w) = (X − r₁)(X − r₂)(X − r₃)`). Two of them coincide exactly when
`D(z, w) = 0`: the projection is branched over the zeros of `D` and nowhere else. -/
theorem repeated_root_iff {R : Type*} [CommRing R] [IsDomain R] (z w r1 r2 r3 : R)
    (v1 : r1 + r2 + r3 = -(z + w)) (v2 : r1 * r2 + r1 * r3 + r2 * r3 = z ^ 2 + z * w + w ^ 2)
    (v3 : r1 * r2 * r3 = -(z ^ 3 + z ^ 2 * w + z * w ^ 2 + w ^ 3)) :
    (r1 = r2 ∨ r1 = r3 ∨ r2 = r3) ↔ sextic z w = 0 := by
  have key : ((r1 - r2) * (r1 - r3) * (r2 - r3)) ^ 2 = -sextic z w := by
    rw [← disc_eq_prod_sq, ← disc_eq_neg_sextic]
    congr 1
    · rw [v1]; ring
    · rw [v3]; ring
  constructor
  · rintro (h | h | h) <;>
    · rw [h] at key; simp at key; exact key
  · intro hD
    rw [hD, neg_zero] at key
    have := pow_eq_zero_iff (n := 2) (by norm_num) |>.mp key
    rcases mul_eq_zero.mp this with h | h
    · rcases mul_eq_zero.mp h with h | h
      · exact Or.inl (sub_eq_zero.mp h)
      · exact Or.inr (Or.inl (sub_eq_zero.mp h))
    · exact Or.inr (Or.inr (sub_eq_zero.mp h))

/-- **`z = ∞` is not a branch point**: `D(1, 0) = 16`. -/
theorem sextic_at_infinity {R : Type*} [CommRing R] : sextic (1 : R) 0 = 16 := by
  simp only [sextic]; ring

/-- `D(z, 1)` as a polynomial. -/
noncomputable def sexticPoly : ℚ[X] :=
  16 * X ^ 6 + 24 * X ^ 5 + 35 * X ^ 4 + 50 * X ^ 3 + 35 * X ^ 2 + 24 * X + 16

theorem derivative_sexticPoly :
    derivative sexticPoly = 96 * X ^ 5 + 120 * X ^ 4 + 140 * X ^ 3 + 150 * X ^ 2 + 70 * X + 24 := by
  simp only [sexticPoly, derivative_add, derivative_mul, derivative_X_pow, derivative_X,
    derivative_ofNat, zero_mul, zero_add, mul_one]
  push_cast
  simp only [map_ofNat]
  ring

/-- Bézout certificate: `A·D + B·D' = 16000`. -/
theorem sextic_bezout :
    (-19776 * X ^ 4 - 18576 * X ^ 3 + 4184 * X ^ 2 + 4364 * X + 4684) * sexticPoly +
      (3296 * X ^ 5 + 3920 * X ^ 4 + 1450 * X ^ 3 + 2620 * X ^ 2 - 430 * X - 2456) *
        derivative sexticPoly = (16000 : ℚ[X]) := by
  rw [derivative_sexticPoly, sexticPoly]; ring

/-- `D(z, 1)` is separable over `ℚ`. -/
theorem sextic_separable : sexticPoly.Separable := by
  have h := sextic_bezout
  refine ⟨C (1 / 16000) * (-19776 * X ^ 4 - 18576 * X ^ 3 + 4184 * X ^ 2 + 4364 * X + 4684),
    C (1 / 16000) * (3296 * X ^ 5 + 3920 * X ^ 4 + 1450 * X ^ 3 + 2620 * X ^ 2 - 430 * X - 2456),
    ?_⟩
  rw [mul_assoc, mul_assoc, ← mul_add, h, show (16000 : ℚ[X]) = C 16000 from rfl, ← C_mul]
  norm_num

theorem sextic_natDegree : sexticPoly.natDegree = 6 := by
  unfold sexticPoly; compute_degree!

/-- **The branch locus is six distinct points.** Over an integral domain that is a `ℚ`-algebra,
if `D(z, 1)` splits (it has six roots counted with multiplicity), the six roots are distinct.
Separability (`sextic_separable`) is what forbids a repeated root; that the polynomial splits is
the named hypothesis, true over any algebraically closed field (`sextic_six_roots_algClosure`). -/
theorem sextic_six_roots {R : Type*} [CommRing R] [IsDomain R] [DecidableEq R] [Algebra ℚ R]
    (hsplit : Multiset.card (sexticPoly.aroots R) = 6) :
    Fintype.card (sexticPoly.rootSet R) = 6 := by
  simp_rw [rootSet_def, Finset.coe_sort_coe, Fintype.card_coe]
  rw [Multiset.toFinset_card_of_nodup (nodup_roots sextic_separable.map), hsplit]

/-- The splitting hypothesis discharged over the algebraic closure of `ℚ`: there `D(z, 1)` has
exactly six distinct zeros. -/
theorem sextic_six_roots_algClosure :
    Fintype.card (sexticPoly.rootSet (AlgebraicClosure ℚ)) = 6 := by
  rw [card_rootSet_eq_natDegree sextic_separable (IsAlgClosed.splits_codomain _), sextic_natDegree]

/-! ## Item 2: the fibrewise elliptic curves -/

/-- `E_z : y² = F(X, z)`, the Weierstrass curve `[0, z+1, 0, z²+z+1, z³+z²+z+1]`. -/
def ellipticFibre {R : Type*} [CommRing R] (z : R) : WeierstrassCurve R :=
  ⟨0, z + 1, 0, z ^ 2 + z + 1, z ^ 3 + z ^ 2 + z + 1⟩

/-- Its discriminant is `−16 D(z, 1)`. -/
theorem ellipticFibre_Δ {R : Type*} [CommRing R] (z : R) :
    (ellipticFibre z).Δ = -16 * sextic z 1 := by
  simp only [ellipticFibre, WeierstrassCurve.Δ, WeierstrassCurve.b₂, WeierstrassCurve.b₄,
    WeierstrassCurve.b₆, WeierstrassCurve.b₈, sextic]
  ring

theorem ellipticFibre_c₄ {R : Type*} [CommRing R] (z : R) :
    (ellipticFibre z).c₄ = -16 * (2 * z ^ 2 + z + 2) := by
  simp only [ellipticFibre, WeierstrassCurve.c₄, WeierstrassCurve.b₂, WeierstrassCurve.b₄]
  ring

/-- **`E_z` is an elliptic curve exactly where `D(z, 1)` is a unit** (over a commutative ring in
which `2` is a unit; over a field, exactly off the zeros of `D`). -/
theorem ellipticFibre_isElliptic_iff {R : Type*} [CommRing R] (h2 : IsUnit (2 : R)) (z : R) :
    (ellipticFibre z).IsElliptic ↔ IsUnit (sextic z 1) := by
  rw [WeierstrassCurve.isElliptic_iff, ellipticFibre_Δ]
  have h16 : IsUnit (-16 : R) := by
    have : (-16 : R) = -(2 ^ 4) := by norm_num
    rw [this]; exact (h2.pow 4).neg
  rw [IsUnit.mul_iff]
  exact and_iff_right h16

/-- **The `j`-invariant of `E_z`**: `j(E_z) · D(z, 1) = 256 (2z² + z + 2)³`, over any commutative
ring. Since `D(z, 1)` is a unit on an elliptic fibre, this is `j = 256 (2z² + z + 2)³ / D(z, 1)`
with the division a product by the unit inverse. -/
theorem ellipticFibre_j {R : Type*} [CommRing R] (z : R) [(ellipticFibre z).IsElliptic] :
    (ellipticFibre z).j * sextic z 1 = 256 * (2 * z ^ 2 + z + 2) ^ 3 := by
  have hu : (-16 * sextic z 1) * ↑(ellipticFibre z).Δ'⁻¹ = 1 := by
    rw [← ellipticFibre_Δ, ← WeierstrassCurve.coe_Δ', Units.mul_inv]
  rw [WeierstrassCurve.j, ellipticFibre_c₄]
  linear_combination (256 * (2 * z ^ 2 + z + 2) ^ 3) * hu

/-- `j` is not constant: `128` at `z = 0` and `110592/739` at `z = 2`. -/
theorem j_values :
    256 * (2 * (0 : ℚ) ^ 2 + 0 + 2) ^ 3 / sextic (0 : ℚ) 1 = 128 ∧
      256 * (2 * (2 : ℚ) ^ 2 + 2 + 2) ^ 3 / sextic (2 : ℚ) 1 = 110592 / 739 := by
  simp only [sextic]; norm_num

/-! ## The block -/

/-- **`prop:color-elliptic`.** Over an integral domain `R` in which `60` is a unit (for example
any field of characteristic zero):
the colour coordinates of Bring's surface satisfy `h₃`; the plane cubic `h₃ = 0` is smooth and
projectively equivalent to 50a1 (forward and backward maps, `M M' = 5 I`); its projection to
`[z : w]` has a repeated root exactly over the zeros of `D` (six distinct points over an
algebraically closed field, `sextic_six_roots`), with `z = ∞` not among them; and `E_z` is
elliptic exactly where `D(z, 1)` is a unit (over a field: off those zeros), with
`j(E_z) · D(z, 1) = 256 (2z² + z + 2)³`. -/
theorem color_elliptic_block (K : Type*) [CommRing K] [IsDomain K] (h60 : IsUnit (60 : K)) :
    (∀ x0 x1 x2 x3 x4 : K, x0 + x1 + x2 + x3 + x4 = 0 →
        x0 ^ 2 + x1 ^ 2 + x2 ^ 2 + x3 ^ 2 + x4 ^ 2 = 0 →
        x0 ^ 3 + x1 ^ 3 + x2 ^ 3 + x3 ^ 3 + x4 ^ 3 = 0 → colourCubic x2 x0 x1 = 0) ∧
    (∀ X z w : K, hX X z w = 0 → hz X z w = 0 → hw X z w = 0 → X = 0 ∧ z = 0 ∧ w = 0) ∧
    (∀ X z w : K, cubic50a1 (fwd X z w).1 (fwd X z w).2.1 (fwd X z w).2.2 =
        25 * colourCubic X z w) ∧
    (∀ A B C : K, colourCubic (bwd A B C).1 (bwd A B C).2.1 (bwd A B C).2.2 =
        5 * cubic50a1 A B C) ∧
    (∀ z w r1 r2 r3 : K, r1 + r2 + r3 = -(z + w) →
        r1 * r2 + r1 * r3 + r2 * r3 = z ^ 2 + z * w + w ^ 2 →
        r1 * r2 * r3 = -(z ^ 3 + z ^ 2 * w + z * w ^ 2 + w ^ 3) →
        ((r1 = r2 ∨ r1 = r3 ∨ r2 = r3) ↔ sextic z w = 0)) ∧
    sextic (1 : K) 0 = 16 ∧
    sexticPoly.Separable ∧ sexticPoly.natDegree = 6 ∧
    (∀ z : K, (ellipticFibre z).IsElliptic ↔ IsUnit (sextic z 1)) ∧
    (∀ (z : K) [(ellipticFibre z).IsElliptic],
        (ellipticFibre z).j * sextic z 1 = 256 * (2 * z ^ 2 + z + 2) ^ 3) := by
  have h2 : IsUnit (2 : K) := isUnit_of_mul_isUnit_left (y := 30) (by norm_num; exact h60)
  have h6 : IsUnit (6 : K) := isUnit_of_mul_isUnit_left (y := 10) (by norm_num; exact h60)
  exact ⟨fun x0 x1 x2 x3 x4 p1 p2 p3 => h3_vanishes_on_bring h6 x0 x1 x2 x3 x4 p1 p2 p3,
    fun X z w a b c => colourCubic_smooth h60 X z w a b c, cubic50a1_fwd, colourCubic_bwd,
    fun z w r1 r2 r3 v1 v2 v3 => repeated_root_iff z w r1 r2 r3 v1 v2 v3, sextic_at_infinity,
    sextic_separable, sextic_natDegree, ellipticFibre_isElliptic_iff h2,
    fun z _ => ellipticFibre_j z⟩

/-- **`prop:color-elliptic`, bundled (2026-12-11).** The conjunction of
`QOU.Brings.ColorEllipticStatement.color_elliptic_statement` (the elimination identity over any
commutative ring in which `6` is a unit, the two-way projective equivalence with 50a1, the
invariants `c₄ = 25`, `Δ = −1250`, `j = −25/2` of 50a1, the discriminant `−D(z, 1)`,
`D(1, 0) = 16`, and `j(E_z)` at `z = 0, 2`) with `color_elliptic_block` over an integral domain
`K` in which `60` is a unit, for example any field of characteristic zero (smoothness of the plane
cubic, repeated colour roots exactly over the zeros of `D`, `D` separable of degree `6`, `E_z`
elliptic exactly where `D(z, 1)` is a unit, i.e. off the zeros of `D` over a field, and
`j(E_z) · D(z, 1) = 256 (2z² + z + 2)³`). -/
theorem color_elliptic_full (K : Type*) [CommRing K] [IsDomain K] (h60 : IsUnit (60 : K)) :
    type_of% QOU.Brings.ColorEllipticStatement.color_elliptic_statement ∧
      type_of% (color_elliptic_block K h60) :=
  ⟨QOU.Brings.ColorEllipticStatement.color_elliptic_statement, color_elliptic_block K h60⟩

end QOU.BringsSurface.ColourEllipticBlock
