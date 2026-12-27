import Mathlib.RingTheory.Derivation.Basic
import QOU.MassTheory.TorusInflection

/-!
# The inflections of the standard torus knots

The curve `γ(t) = ((1 + r cos qt) cos pt, (1 + r cos qt) sin pt, r sin qt)` winds `p` times around the axis of a
torus and `q` times around its core. This file finds all the points where its curvature vanishes, for every
`0 < r < 1`.

The calculus is done with a derivation `D` of a commutative ring: the four functions `c, s, C, S` (for
`cos pt, sin pt, cos qt, sin qt`) satisfy `D c = -p s`, `D s = p c`, `D C = -q S`, `D S = q C`, and `p, q, r` are
constants. No limit is used.

* `D_curve`, `D_velocity` : velocity and acceleration.
* `cross_eq` : their cross product, in the rotating frame, with the coefficients `radial`, `angular`, `axial`.
* `inflection_point_iff` : at a point where `0 < r < 1` and `p, q ≠ 0`, the cross product is zero exactly when
  `cos qt = -1` and `(p² + q²) r = p²`. `velocity_ne_zero` : the velocity is never zero.
-/

set_option autoImplicit false

namespace QOU.Mass.TorusKnotInflections

section Calculus

variable {R : Type*} [CommRing R]

/-- The standard torus curve; `(c, s)` is the angle around the axis and `(C, S)` the angle around the core. -/
def curve (r c s C S : R) : Fin 3 → R := ![(1 + r * C) * c, (1 + r * C) * s, r * S]

/-- The velocity. -/
def velocity (p q r c s C S : R) : Fin 3 → R :=
  ![-(r * q * S * c) - p * (1 + r * C) * s, -(r * q * S * s) + p * (1 + r * C) * c, r * q * C]

/-- The acceleration. -/
def acceleration (p q r c s C S : R) : Fin 3 → R :=
  ![-((r * q ^ 2 * C + p ^ 2 * (1 + r * C)) * c) + 2 * p * q * r * S * s,
    -((r * q ^ 2 * C + p ^ 2 * (1 + r * C)) * s) - 2 * p * q * r * S * c, -(r * q ^ 2 * S)]

/-- The coefficient of `velocity × acceleration` along `(c, s, 0)`. -/
def radial (p q r C S : R) : R := -(p * r * q ^ 2 * S * (1 - r * C))

/-- The coefficient of `velocity × acceleration` along `(-s, c, 0)`. -/
def angular (p q r C : R) : R := -(r * q * (r * q ^ 2 + p ^ 2 * (1 + r * C) * C))

/-- The coefficient of `velocity × acceleration` along the axis. -/
def axial (p q r C S : R) : R :=
  p * (2 * r ^ 2 * q ^ 2 * S ^ 2 + (1 + r * C) * (r * q ^ 2 * C + p ^ 2 * (1 + r * C)))

section Derivation

variable (D : Derivation ℤ R R) {p q r c s C S : R} (hp : D p = 0) (hq : D q = 0) (hr : D r = 0)
  (hc : D c = -(p * s)) (hs : D s = p * c) (hC : D C = -(q * S)) (hS : D S = q * C)

include hr hc hs hC hS in
/-- The velocity is the derivative of the curve. -/
theorem D_curve (i : Fin 3) : D (curve r c s C S i) = velocity p q r c s C S i := by
  fin_cases i
  · change D ((1 + r * C) * c) = -(r * q * S * c) - p * (1 + r * C) * s
    simp only [Derivation.leibniz, map_add, Derivation.map_one_eq_zero, hr, hc, hC, smul_eq_mul]
    ring
  · change D ((1 + r * C) * s) = -(r * q * S * s) + p * (1 + r * C) * c
    simp only [Derivation.leibniz, map_add, Derivation.map_one_eq_zero, hr, hs, hC, smul_eq_mul]
    ring
  · change D (r * S) = r * q * C
    simp only [Derivation.leibniz, hr, hS, smul_eq_mul]
    ring

include hp hq hr hc hs hC hS in
/-- The acceleration is the derivative of the velocity. -/
theorem D_velocity (i : Fin 3) : D (velocity p q r c s C S i) = acceleration p q r c s C S i := by
  fin_cases i
  · change D (-(r * q * S * c) - p * (1 + r * C) * s) =
      -((r * q ^ 2 * C + p ^ 2 * (1 + r * C)) * c) + 2 * p * q * r * S * s
    simp only [Derivation.leibniz, map_add, map_sub, map_neg, Derivation.map_one_eq_zero, hp, hq, hr, hc, hs, hC,
      hS, smul_eq_mul]
    ring
  · change D (-(r * q * S * s) + p * (1 + r * C) * c) =
      -((r * q ^ 2 * C + p ^ 2 * (1 + r * C)) * s) - 2 * p * q * r * S * c
    simp only [Derivation.leibniz, map_add, map_neg, Derivation.map_one_eq_zero, hp, hq, hr, hc, hs, hC, hS,
      smul_eq_mul]
    ring
  · change D (r * q * C) = -(r * q ^ 2 * S)
    simp only [Derivation.leibniz, hq, hr, hC, smul_eq_mul]
    ring

end Derivation

/-- **Velocity times acceleration, in the rotating frame.** -/
theorem cross_eq {p q r c s C S : R} (h : c ^ 2 + s ^ 2 = 1) (H : C ^ 2 + S ^ 2 = 1) :
    crossProduct (velocity p q r c s C S) (acceleration p q r c s C S) =
      ![radial p q r C S * c - angular p q r C * s, radial p q r C S * s + angular p q r C * c,
        axial p q r C S] := by
  rw [cross_apply]
  ext i
  fin_cases i
  · change (-(r * q * S * s) + p * (1 + r * C) * c) * (-(r * q ^ 2 * S))
      - (r * q * C) * (-((r * q ^ 2 * C + p ^ 2 * (1 + r * C)) * s) - 2 * p * q * r * S * c)
      = -(p * r * q ^ 2 * S * (1 - r * C)) * c
      - -(r * q * (r * q ^ 2 + p ^ 2 * (1 + r * C) * C)) * s
    linear_combination (0) * h + (q^3*r^2*s) * H
  · change (r * q * C) * (-((r * q ^ 2 * C + p ^ 2 * (1 + r * C)) * c) + 2 * p * q * r * S * s)
      - (-(r * q * S * c) - p * (1 + r * C) * s) * (-(r * q ^ 2 * S))
      = -(p * r * q ^ 2 * S * (1 - r * C)) * s
      + -(r * q * (r * q ^ 2 + p ^ 2 * (1 + r * C) * C)) * c
    linear_combination (0) * h + (-c*q^3*r^2) * H
  · change (-(r * q * S * c) - p * (1 + r * C) * s) * (-((r * q ^ 2 * C + p ^ 2 * (1 + r * C)) * s) - 2 * p * q * r * S * c)
      - (-(r * q * S * s) + p * (1 + r * C) * c) * (-((r * q ^ 2 * C + p ^ 2 * (1 + r * C)) * c) + 2 * p * q * r * S * s)
      = p * (2 * r ^ 2 * q ^ 2 * S ^ 2 + (1 + r * C) * (r * q ^ 2 * C + p ^ 2 * (1 + r * C)))
    linear_combination (p*(C^2*p^2*r^2 + C^2*q^2*r^2 + 2*C*p^2*r + C*q^2*r + 2*S^2*q^2*r^2 + p^2)) * h + (0) * H

end Calculus

section Points

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- **The inflections of a torus knot.** For `0 < r < 1` and `p, q ≠ 0`, velocity and acceleration are parallel at a
point exactly when the point is on the inner equator, `cos qt = -1`, and `(p² + q²) r = p²`. -/
theorem inflection_point_iff {p q r c s C S : K} (hp : p ≠ 0) (hq : q ≠ 0) (h0 : 0 < r) (h1 : r < 1)
    (h : c ^ 2 + s ^ 2 = 1) (H : C ^ 2 + S ^ 2 = 1) :
    crossProduct (velocity p q r c s C S) (acceleration p q r c s C S) = 0 ↔
      C = -1 ∧ (p ^ 2 + q ^ 2) * r = p ^ 2 := by
  rw [cross_eq h H]
  have hq2 : 0 < q ^ 2 := by positivity
  have hp2 : 0 < p ^ 2 := by positivity
  constructor
  · intro hx
    have x0 : radial p q r C S * c - angular p q r C * s = 0 := congrFun hx 0
    have x1 : radial p q r C S * s + angular p q r C * c = 0 := congrFun hx 1
    have hA : radial p q r C S = 0 := by linear_combination c * x0 + s * x1 - radial p q r C S * h
    have hB : angular p q r C = 0 := by linear_combination c * x1 - s * x0 - angular p q r C * h
    have hC1 : C ≤ 1 := by nlinarith [sq_nonneg S, sq_nonneg (C - 1)]
    have hpos : 0 < 1 - r * C := by nlinarith
    have hS : S = 0 := by
      by_contra hS
      exact neg_ne_zero.2 (mul_ne_zero (mul_ne_zero (mul_ne_zero (mul_ne_zero hp h0.ne') hq2.ne') hS) hpos.ne') hA
    have hB' : r * q ^ 2 + p ^ 2 * (1 + r * C) * C = 0 :=
      (mul_eq_zero.1 (neg_eq_zero.1 hB)).resolve_left (mul_ne_zero h0.ne' hq)
    have hC2 : (C - 1) * (C + 1) = 0 := by rw [hS] at H; linear_combination H
    rcases mul_eq_zero.1 hC2 with h' | h'
    · have : C = 1 := by linear_combination h'
      subst this
      have : 0 < r * q ^ 2 + p ^ 2 * (1 + r * 1) * 1 := by positivity
      exact absurd hB' this.ne'
    · have : C = -1 := by linear_combination h'
      subst this
      exact ⟨rfl, by linear_combination hB'⟩
  · rintro ⟨rfl, hr⟩
    have hS : S = 0 := by
      have : S ^ 2 = 0 := by linear_combination H
      exact pow_eq_zero_iff two_ne_zero |>.1 this
    subst hS
    have hA : radial p q r (-1) 0 = 0 := by simp [radial]
    have hB : angular p q r (-1) = 0 := by unfold angular; linear_combination -(r * q) * hr
    have hZ : axial p q r (-1) 0 = 0 := by unfold axial; linear_combination -(p * (1 - r)) * hr
    rw [hA, hB, hZ]
    ext i
    fin_cases i <;> simp

/-- The velocity is never zero for `0 < r < 1` and `p ≠ 0`, so the curvature is defined everywhere. -/
theorem velocity_ne_zero {p q r c s C S : K} (hp : p ≠ 0) (h0 : 0 < r) (h1 : r < 1)
    (h : c ^ 2 + s ^ 2 = 1) (H : C ^ 2 + S ^ 2 = 1) : velocity p q r c s C S ≠ 0 := by
  intro hv
  have v0 : -(r * q * S * c) - p * (1 + r * C) * s = 0 := congrFun hv 0
  have v1 : -(r * q * S * s) + p * (1 + r * C) * c = 0 := congrFun hv 1
  have hC : -1 ≤ C := by nlinarith [sq_nonneg S, sq_nonneg (C + 1)]
  have hpos : 0 < 1 + r * C := by nlinarith
  refine mul_ne_zero hp hpos.ne' ?_
  linear_combination c * v1 - s * v0 - p * (1 + r * C) * h

end Points

end QOU.Mass.TorusKnotInflections
