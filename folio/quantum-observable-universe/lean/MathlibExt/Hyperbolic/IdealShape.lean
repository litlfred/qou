/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import Mathlib.Algebra.Ring.Units
import Mathlib.Tactic.LinearCombination

/-!
# Shape parameters of ideal tetrahedra, over a commutative ring

An ideal tetrahedron in hyperbolic 3-space is determined up to isometry by one
*shape parameter* `z`: put its vertices at `0, ∞, 1, z` on the sphere at infinity.
The three pairs of opposite edges carry the parameters

  `z`,   `z′ = (1 − z)⁻¹`,   `z″ = 1 − z⁻¹`,

and `z · z′ · z″ = −1` [thurston1978, §4.1].

All of this is algebra, so it is stated here over an arbitrary commutative ring `R`, with
the non-degeneracy conditions `z ≠ 0, 1` read as "`z` and `1 − z` are units". No fraction
appears: `z′` and `z″` are units built from `z`, `1 − z` and their inverses.

## Main definitions

* `Hyperbolic.IdealShape R`: a unit `z` together with the unit `w = 1 − z`.
* `IdealShape.z'`, `IdealShape.z''`: the other two edge parameters.
* `IdealShape.rotate`: the shape seen from the next pair of opposite edges (`z ↦ z′`),
  an even relabelling of the vertices.
* `IdealShape.flip`: the shape of the mirror tetrahedron (`z ↦ z⁻¹`), an odd relabelling.

## Main results

* `IdealShape.z_mul_z'_mul_z''`: `z · z′ · z″ = −1`.
* `IdealShape.rotate_rotate_rotate`: rotating three times is the identity, and
  `IdealShape.rotate_rotate_z`: rotating twice gives `z″`.
* `IdealShape.flip_flip`: the mirror is an involution.

## References

* [thurston1978] W. P. Thurston, *The geometry and topology of 3-manifolds*, §4.1.
* [purcell2020] J. S. Purcell, *Hyperbolic Knot Theory*, Def. 4.2, Lemma 4.3.

TODO upstream: `Mathlib.Geometry.Hyperbolic` (new directory); the ring-level shape algebra
has no Mathlib counterpart at the pinned revision.
-/

set_option autoImplicit false

namespace Hyperbolic

/-- The shape of an ideal tetrahedron over a commutative ring `R`: a unit `z` whose
complement `w = 1 − z` is also a unit. Over a field this is `z ∉ {0, 1}`. -/
@[ext]
structure IdealShape (R : Type*) [CommRing R] where
  /-- The shape parameter `z`. -/
  z : Rˣ
  /-- The complement `1 − z`, as a unit. -/
  w : Rˣ
  /-- `w` is `1 − z`. -/
  w_eq : (w : R) = 1 - z

namespace IdealShape

variable {R : Type*} [CommRing R] (s : IdealShape R)

/-- The second edge parameter `z′ = (1 − z)⁻¹`. -/
def z' : Rˣ := s.w⁻¹

/-- The third edge parameter `z″ = 1 − z⁻¹`, written as the unit `−(1 − z) z⁻¹`. -/
def z'' : Rˣ := -(s.w * s.z⁻¹)

theorem coe_z' : ((s.z' : Rˣ) : R) * (1 - s.z) = 1 := by
  rw [← s.w_eq]; exact Units.inv_mul s.w

theorem coe_z'' : ((s.z'' : Rˣ) : R) = 1 - ((s.z⁻¹ : Rˣ) : R) := by
  have h : (s.z : R) * ((s.z⁻¹ : Rˣ) : R) = 1 := Units.mul_inv s.z
  simp only [z'', Units.val_neg, Units.val_mul, s.w_eq]
  linear_combination h

/-- **`z · z′ · z″ = −1`.** -/
theorem z_mul_z'_mul_z'' : s.z * s.z' * s.z'' = -1 := by
  ext
  have h1 : (s.z : R) * ((s.z⁻¹ : Rˣ) : R) = 1 := Units.mul_inv s.z
  have h2 : (s.w : R) * ((s.w⁻¹ : Rˣ) : R) = 1 := Units.mul_inv s.w
  simp only [z', z'', Units.val_mul, Units.val_neg, Units.val_one]
  linear_combination (-((s.w : R) * ((s.w⁻¹ : Rˣ) : R))) * h1 - h2

/-- The same tetrahedron seen from the next pair of opposite edges: shape `z′`, whose
complement `1 − z′ = −z z′` is again a unit. This is the cyclic relabelling of the
three vertices other than one, an orientation-preserving relabelling. -/
def rotate : IdealShape R where
  z := s.z'
  w := -(s.z * s.z')
  w_eq := by
    have h2 : (s.w : R) * ((s.w⁻¹ : Rˣ) : R) = 1 := Units.mul_inv s.w
    rw [s.w_eq] at h2
    simp only [z', Units.val_neg, Units.val_mul]
    linear_combination h2

@[simp] theorem rotate_z : s.rotate.z = s.z' := rfl

@[simp] theorem rotate_w : s.rotate.w = -(s.z * s.z') := rfl

/-- Rotating twice gives the third edge parameter `z″`. -/
theorem rotate_rotate_z : s.rotate.rotate.z = s.z'' := by
  simp only [rotate_z, z', rotate_w, z'']
  rw [inv_neg, mul_inv_rev, inv_inv, mul_comm]

/-- Rotating three times is the identity: the three pairs of opposite edges are permuted
cyclically. -/
theorem rotate_rotate_rotate : s.rotate.rotate.rotate = s := by
  ext <;> simp only [rotate_z, rotate_w, z'] <;>
    simp only [inv_neg, mul_inv_rev, inv_inv, neg_mul, mul_neg, neg_neg, inv_mul_cancel_right]

/-- The mirror image (an odd relabelling of the vertices): shape `z⁻¹`, with complement
`1 − z⁻¹ = z″`. -/
def flip : IdealShape R where
  z := s.z⁻¹
  w := s.z''
  w_eq := s.coe_z''

@[simp] theorem flip_z : s.flip.z = s.z⁻¹ := rfl

@[simp] theorem flip_w : s.flip.w = s.z'' := rfl

/-- The mirror is an involution. -/
theorem flip_flip : s.flip.flip = s := by
  ext
  · simp
  · simp only [flip_w, z'', flip_z, inv_inv, neg_mul, neg_neg]
    rw [mul_assoc, inv_mul_cancel, mul_one]

/-- The product of the three edge parameters is unchanged by rotation. -/
theorem rotate_z_mul_z'_mul_z'' : s.rotate.z * s.rotate.z' * s.rotate.z'' = -1 :=
  s.rotate.z_mul_z'_mul_z''

end IdealShape

end Hyperbolic
