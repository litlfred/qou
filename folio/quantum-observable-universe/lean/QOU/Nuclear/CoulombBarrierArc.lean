import Mathlib.RingTheory.Derivation.Basic
import Mathlib.Tactic.LinearCombination

/-!
# The Coulomb barrier integrand has an exact primitive: an arc minus a chord

The exponent of Coulomb barrier penetration is an integral of `y = √(b/r − 1)`, where `r` is the
separation and `b` the outer turning point. No root, limit or measured value is needed to integrate
it. In a commutative ring with a derivation `D` (`D r = 1`, `D b = 0`), let `y` satisfy
`r·y² = b − r`, put `w = r·y`, and let `θ` be the arc coordinate `2w·Dθ = −1` of the circle
`w² = r(b − r)`. Then

`D(b·θ − w) = −y`.

So the integral is `b·θ − w`: twice the area between an arc of the circle of diameter `b` and its
chord. The real form, with `θ = arccos √(r/b)`, is in
`QOU.Transcendental.Nuclear.CoulombBarrierReal`.

* `circle`: `w² = r(b − r)`.
* `two_w_mul_primitive`: the identity multiplied by `2w`, in any commutative ring.
* `primitive`: the identity itself, when `2w` is not a zero divisor.
* `primitive_unique`: two primitives differ by a constant of `D`.

Classical source for the integral: Gamow (1928).

-- Ref: [gamow1928]
-/

namespace QOU.Nuclear.CoulombBarrierArc

variable {k A : Type*} [CommRing k] [CommRing A] [Algebra k A]

/-- The point `(r, r·y)` lies on the circle of diameter `b`. -/
theorem circle {r y b : A} (hy : r * y ^ 2 = b - r) : (r * y) ^ 2 = r * (b - r) := by
  linear_combination r * hy

/-- **Barrier primitive, multiplied by `2w`.** Holds in every commutative ring. -/
theorem two_w_mul_primitive (D : Derivation k A A) {r y b θ : A} (hr : D r = 1) (hb : D b = 0)
    (hy : r * y ^ 2 = b - r) (hθ : 2 * (r * y) * D θ = -1) :
    2 * (r * y) * (D (b * θ - r * y) + y) = 0 := by
  have hw : 2 * (r * y) * D (r * y) = b - 2 * r := by
    have h := congrArg D (circle hy)
    simp only [sq, D.leibniz, map_sub, hr, hb, smul_eq_mul] at h ⊢
    linear_combination h
  have hbθ : D (b * θ) = b * D θ := by simp [D.leibniz, hb]
  rw [map_sub, hbθ]
  linear_combination b * hθ - hw + 2 * hy

/-- **Barrier primitive.** `D(bθ − w) = −y` when `2w` is not a zero divisor. The hypothesis fails
only where the integrand itself vanishes, at the turning point. -/
theorem primitive (D : Derivation k A A) {r y b θ : A} (hr : D r = 1) (hb : D b = 0)
    (hy : r * y ^ 2 = b - r) (hθ : 2 * (r * y) * D θ = -1)
    (hreg : IsLeftRegular (2 * (r * y))) : D (b * θ - r * y) = -y := by
  have h : D (b * θ - r * y) + y = 0 :=
    hreg (by simpa using two_w_mul_primitive D hr hb hy hθ)
  linear_combination h

/-- Any other primitive differs from `bθ − w` by a constant of `D`. -/
theorem primitive_unique (D : Derivation k A A) {r y b θ F : A} (hr : D r = 1) (hb : D b = 0)
    (hy : r * y ^ 2 = b - r) (hθ : 2 * (r * y) * D θ = -1)
    (hreg : IsLeftRegular (2 * (r * y))) (hF : D F = -y) : D (F - (b * θ - r * y)) = 0 := by
  rw [map_sub, hF, primitive D hr hb hy hθ hreg, sub_self]

end QOU.Nuclear.CoulombBarrierArc
