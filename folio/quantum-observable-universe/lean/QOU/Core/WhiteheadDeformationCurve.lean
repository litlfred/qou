import Mathlib.Tactic

/-!
# The Whitehead deformation curve and the twist-knot filling polynomial

Human statement. In the four-tetrahedron triangulation of the Whitehead link complement
(SnapPy `L5a1`), keep cusp 0 complete and deform cusp 1. The deformation variety is a
rational curve: with `z = z₁`,

  `z₂ = 1/(2 − z)`, `z₃ = 1 − 1/z`, `z₄ = (z − 2)/(z − 1)`,

and every edge equation and both cusp-0 equations hold identically (`curve_solves`).
On this curve the cusp-1 holonomies are

  meridian `m = (z − 2)/(z(z − 1))`,  longitude `l = (z − 1)⁻⁴`  (`holonomy_meridian`,
  `holonomy_longitude`).

Put `w = z − 1`. Then `m = (w − 1)/(w(w + 1))` and `l = w⁻⁴`, so the `(1, n)` filling
`m · lⁿ = 1` (the twist knot `K_n`) is the polynomial equation

  `w^(4n+1) (w + 1) = w − 1`   (`filling_iff`, for `n ≥ 0`; `filling_iff_neg` for `n < 0`).

The complete point `w = i` solves it for every `n` (`complete_solves`: `i^(4n+1) = i`); the
geometric solution is the other root near `i`. Exponent `4n + 1 = ±(2c − 3)` is the
Gaussian integer of `TwistFillingQuadratic` (`(1+i)((1+2n) + 2n i) = 1 + (4n+1) i`).

Volume (Transcendental side, `TwistFillingVolume`): the shapes `z₂, z₄` lie in the
`D`-orbit of `w = z − 1` and `z₃` in that of `z`, so `Vol = 2D(z) + 2D(z − 1)`.

Every statement holds in any commutative ring in which the shapes are defined, that is,
where `z`, `z − 1` and `2 − z` are units; quotients are written with `Ring.inverse`, which is
the inverse in a field. The SnapPy gluing matrix is the input (rectangular form
`∏ zⱼ^{aⱼ}(1 − zⱼ)^{bⱼ} = 1`); this file proves the rational parameterisation solves it.
-/

set_option autoImplicit false

namespace QOU.Core.WhiteheadDeformationCurve

variable {F : Type*} [CommRing F]

/-- The four shapes along the deformation curve. -/
noncomputable def z₂ (z : F) : F := Ring.inverse (2 - z)
noncomputable def z₃ (z : F) : F := 1 - Ring.inverse z
noncomputable def z₄ (z : F) : F := (z - 2) * Ring.inverse (z - 1)

/-- Generic point of the curve: `z`, `z - 1` and `2 - z` are units. -/
structure Generic (z : F) : Prop where
  h0 : IsUnit z
  h1 : IsUnit (z - 1)
  h2 : IsUnit (2 - z)

/-- Edge and cusp-0 gluing equations hold identically along the curve. -/
theorem curve_solves (z : F) (g : Generic z) :
    z * z₄ z * (1 - z₂ z) * (1 - z₃ z) = 1 ∧
    (1 - z₂ z) * (1 - z₃ z) = z₂ z * z₃ z * (1 - z) * (1 - z₄ z) ∧
    z₄ z * (1 - z₂ z) * (1 - z₃ z) = z₃ z * (1 - z₄ z) ∧
    z₄ z ^ 2 * (1 - z₂ z) ^ 2 = z ^ 2 * z₃ z ^ 2 * (1 - z₄ z) ^ 2 := by
  have e0 := Ring.mul_inverse_cancel _ g.h0
  have e1 := Ring.mul_inverse_cancel _ g.h1
  have e2 := Ring.mul_inverse_cancel _ g.h2
  unfold z₂ z₃ z₄
  generalize Ring.inverse z = a at *
  generalize Ring.inverse (z - 1) = b at *
  generalize Ring.inverse (2 - z) = c at *
  refine ⟨?_, ?_, ?_, ?_⟩
  · linear_combination (1) * e0 + (a*z) * e1 + (a*b*z) * e2
  · linear_combination (c*(z - 1)*(b*z - 2*b - 1)) * e0 + (-a*(c*z^2 - 2*c*z + 1)) * e1 +
    (-a*b*(z - 1)) * e2
  · linear_combination (-b*z + 2*b + 1) * e0 + (a*(z - 1)) * e1 + (a*b) * e2
  · linear_combination (-a*b^2*c^2*z^3 + 4*a*b^2*c^2*z^2 - 4*a*b^2*c^2*z + 2*a*b^2*c*z^3 -
    8*a*b^2*c*z^2 + 8*a*b^2*c*z + a*b^2*z^5 - 6*a*b^2*z^4 + 11*a*b^2*z^3 - 4*a*b^2*z^2 -
    4*a*b^2*z - 2*a*b*z^4 + 8*a*b*z^3 - 8*a*b*z^2 + a*z^3 - 2*a*z^2 - b^2*c^2*z^2 + 4*b^2*c^2*z
    - 4*b^2*c^2 + 2*b^2*c*z^2 - 8*b^2*c*z + 8*b^2*c + b^2*z^4 - 4*b^2*z^3 + 3*b^2*z^2 + 4*b^2*z
    - 4*b^2 - 2*b*z^3 + 4*b*z^2 + z^2) * e0 + (-a^2*z^2*(z - 1)^2*(b*z - 3*b - 1)) * e1 +
    (-a^2*b^2*z^2*(c*z - 2*c - 2*z + 3)) * e2

/-- Cusp-1 meridian holonomy on the curve. -/
theorem holonomy_meridian (z : F) (_g : Generic z) :
    z₄ z * (1 - z₃ z) = (z - 2) * Ring.inverse (z * (z - 1)) := by
  rw [mul_comm z, Ring.mul_inverse_rev]
  unfold z₃ z₄
  ring

/-- Cusp-1 longitude holonomy on the curve: `l = (z − 1)⁻⁴`. -/
theorem holonomy_longitude (z : F) (g : Generic z) :
    z₂ z * (1 - z₃ z) * (1 - z₄ z) * Ring.inverse (z₃ z * (1 - z) * (1 - z₂ z)) =
      Ring.inverse ((z - 1) ^ 4) := by
  have e0 := Ring.mul_inverse_cancel _ g.h0
  have e1 := Ring.mul_inverse_cancel _ g.h1
  have e2 := Ring.mul_inverse_cancel _ g.h2
  have hD : z₃ z * (1 - z) * (1 - z₂ z) =
      (z - 1) ^ 3 * (Ring.inverse z * Ring.inverse (2 - z)) := by
    unfold z₂ z₃
    linear_combination (-(Ring.inverse (2 - z) - 1)*(z - 1)) * e0 + (Ring.inverse z*(z - 1)^2) * e2
  have hu : IsUnit (z₃ z * (1 - z) * (1 - z₂ z)) := by
    rw [hD]
    exact (g.h1.pow 3).mul (g.h0.ringInverse.mul g.h2.ringInverse)
  rw [eq_comm, Ring.eq_mul_inverse_iff_mul_eq _ _ _ hu, hD, ← Ring.inverse_pow]
  unfold z₂ z₃ z₄
  generalize Ring.inverse z = a at *
  generalize Ring.inverse (z - 1) = b at *
  generalize Ring.inverse (2 - z) = c at *
  linear_combination (a*c*(b^3*z^2 - 2*b^3*z + b^3 + b^2*z - b^2 + b + 1)) * e1

/-- In `w = z − 1`: the `(1, n)` filling `m · lⁿ = 1` with `n ≥ 0` is
`w^(4n+1)(w + 1) = w − 1`. -/
theorem filling_iff (w : F) (hw0 : IsUnit w) (hw1 : IsUnit (w + 1)) (n : ℕ) :
    (w - 1) * Ring.inverse (w * (w + 1)) * Ring.inverse (w ^ 4) ^ n = 1 ↔
      w ^ (4 * n + 1) * (w + 1) = w - 1 := by
  rw [Ring.inverse_pow, mul_right_comm, eq_comm,
    Ring.eq_mul_inverse_iff_mul_eq _ _ _ (hw0.mul hw1), one_mul,
    Ring.eq_mul_inverse_iff_mul_eq _ _ _ ((hw0.pow 4).pow n)]
  constructor <;> intro h <;> linear_combination h

/-- For `n < 0`, write `n = −(k+1)`; then `4n + 1 = −(4k + 3)` and the filling is
`(w − 1) w^(4k+3) = w + 1`. -/
theorem filling_iff_neg (w : F) (hw0 : IsUnit w) (hw1 : IsUnit (w + 1)) (k : ℕ) :
    (w - 1) * Ring.inverse (w * (w + 1)) * (w ^ 4) ^ (k + 1) = 1 ↔
      (w - 1) * w ^ (4 * k + 3) = w + 1 := by
  rw [mul_right_comm, eq_comm, Ring.eq_mul_inverse_iff_mul_eq _ _ _ (hw0.mul hw1), one_mul]
  constructor
  · intro h
    refine hw0.mul_left_cancel ?_
    linear_combination -h
  · intro h
    linear_combination -w * h

/-- The complete point `w = i` (`i² = −1`) solves every filling polynomial: it is the
spurious root, `i^(4n+1) = i` and `i(i + 1) = i − 1`. -/
theorem complete_solves (i : F) (hi : i ^ 2 = -1) (n : ℕ) :
    i ^ (4 * n + 1) * (i + 1) = i - 1 := by
  have h4 : i ^ 4 = 1 := by
    have : i ^ 4 = (i ^ 2) ^ 2 := by ring
    rw [this, hi]; norm_num
  rw [pow_succ, pow_mul, h4, one_pow, one_mul]
  linear_combination hi

/-- `4₁` (`n = 1`): `w⁵(w+1) − (w−1) = (w² + 1)(w⁴ + w³ − w² − w + 1)`. -/
theorem fig8_factor (w : F) :
    w ^ 5 * (w + 1) - (w - 1) = (w ^ 2 + 1) * (w ^ 4 + w ^ 3 - w ^ 2 - w + 1) := by ring

/-- `5₂` (`n = −2`, `k = 1`): `(w−1)w⁷ − (w+1) = (w² + 1)(w³ − w − 1)(w³ − w² + 1)`;
the plastic cubic `w³ = w + 1` appears. -/
theorem fiveTwo_factor (w : F) :
    (w - 1) * w ^ 7 - (w + 1) = (w ^ 2 + 1) * (w ^ 3 - w - 1) * (w ^ 3 - w ^ 2 + 1) := by ring

/-- `6₁` (`n = 2`). -/
theorem sixOne_factor (w : F) :
    w ^ 9 * (w + 1) - (w - 1) =
      (w ^ 2 + 1) * (w ^ 8 + w ^ 7 - w ^ 6 - w ^ 5 + w ^ 4 + w ^ 3 - w ^ 2 - w + 1) := by ring

end QOU.Core.WhiteheadDeformationCurve
