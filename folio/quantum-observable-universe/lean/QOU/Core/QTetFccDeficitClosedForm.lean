/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import Mathlib.Tactic
import QOU.Core.RingInverse

set_option autoImplicit false

/-!
# Closed form for the FCC edge deficit of regular hyperbolic q-cells: the algebra

Algebraic half of `QOU.Transcendental.Nuclear.QTetFccDeficitClosedForm` (per-theorem
transcendental strangler). Everything here holds over any commutative ring `R`, with `x⁻¹`
read as `Ring.inverse x` and `x ≠ 0` as `IsUnit x`. Over a field `Ring.inverse = (·)⁻¹`
(`Ring.inverse_eq_inv'`), which gives back the field statements.

Write `[3]_q = q² + 1 + q⁻²`, `[2]_{q²} = q² + q⁻²` and `h = q − q⁻¹`. With `cosh ℓ = [2]_{q²}/2`:

* `cos θ_T = [2]_{q²} / (2 [3]_q)`        (`tet_dihedral_cos_eq`)
* `cos θ_O = −1 / [3]_q`                    (`oct_dihedral_cos_eq`)
* `[3]_q − 3 = h²`                          (`qInt3_sub_three`)
* `(2x² − x + 1)² − (x+1)²(x−1)(3x−1) = x²(x − 3)²`   (`key_identity`).

The angle cosines are read off the vertex figure (proved for hyperbolic cells in
`MathlibExt.HyperbolicDihedral`): the face
angle `α` of an equilateral hyperbolic triangle of side `ℓ` has `cos α = C/(C+1)` with
`C = cosh ℓ` (`faceCos`), and the dihedral angle of a regular polyhedron with `n` faces at a
vertex has `cos θ = 1 − 4k/(1 + cos α)`, `k = cos²(π/n)` (Napier's rule,
`regularPolygonAngleCos`). No measured value enters.
-/

noncomputable section

namespace QOU.Nuclear.QTetFccDeficitClosedForm

section Generic

variable {R : Type*} [CommRing R]

/-- `[3]_q = q² + 1 + q⁻²`. -/
def qInt3 (q : R) : R := q ^ 2 + 1 + Ring.inverse q ^ 2

/-- `[2]_{q²} = q² + q⁻²`. -/
def qInt2AtSq (q : R) : R := q ^ 2 + Ring.inverse q ^ 2

/-- `cosh ℓ` for `ℓ = 2 ln q`, written algebraically: `(q² + q⁻²)/2`. -/
def coshEdge (q : R) : R := (q ^ 2 + Ring.inverse q ^ 2) * Ring.inverse 2

/-- Face angle of an equilateral hyperbolic triangle of side `ℓ`, from `C = cosh ℓ`:
`cos α = C/(C+1)` (hyperbolic law of cosines). -/
def faceCos (C : R) : R := C * Ring.inverse (C + 1)

/-- Angle of a regular spherical polygon of side `α`, from `c = cos α` and `k = cos²(π/n)`:
`cos θ = 1 − 4k/(1 + c)` (Napier's rule `cos(α/2) sin(θ/2) = cos(π/n)`). -/
def regularPolygonAngleCos (k c : R) : R := 1 - 4 * k * Ring.inverse (1 + c)

/-- Tetrahedron: three faces at a vertex, `k = cos²(π/3) = 1/4`. -/
def tetDihedralCos (c : R) : R := regularPolygonAngleCos (Ring.inverse 4) c

/-- Octahedron: four faces at a vertex, `k = cos²(π/4) = 1/2`. -/
def octDihedralCos (c : R) : R := regularPolygonAngleCos (Ring.inverse 2) c

theorem isUnit_four (h2 : IsUnit (2 : R)) : IsUnit (4 : R) := by
  have : (4 : R) = 2 * 2 := by norm_num
  rw [this]; exact h2.mul h2

theorem tetDihedralCos_eq (c : R) (h2 : IsUnit (2 : R)) (hc : IsUnit (1 + c)) :
    tetDihedralCos c = c * Ring.inverse (1 + c) := by
  unfold tetDihedralCos regularPolygonAngleCos
  have e4 := Ring.mul_inverse_cancel _ (isUnit_four h2)
  have ec := Ring.mul_inverse_cancel _ hc
  · linear_combination (c*Ring.inverse (1 + c) - 1) * e4 + (-4*Ring.inverse 4) * ec

theorem octDihedralCos_eq (c : R) (h2 : IsUnit (2 : R)) (hc : IsUnit (1 + c)) :
    octDihedralCos c = (c - 1) * Ring.inverse (c + 1) := by
  unfold octDihedralCos regularPolygonAngleCos
  rw [add_comm c 1]
  have e2 := Ring.mul_inverse_cancel _ h2
  have ec := Ring.mul_inverse_cancel _ hc
  · linear_combination (c*Ring.inverse (1 + c) - Ring.inverse (1 + c) - 1) * e2
      + (-2*Ring.inverse 2) * ec

/-- `[3]_q − 3 = (q − q⁻¹)² = h²`. -/
theorem qInt3_sub_three (q : R) (hq : IsUnit q) : qInt3 q - 3 = (q - Ring.inverse q) ^ 2 := by
  unfold qInt3
  have e := Ring.mul_inverse_cancel q hq
  linear_combination (2 : R) * e

/-- `1/(cosh ℓ + 1) = 2q²/(q² + 1)²`. -/
theorem inverse_coshEdge_add_one (q : R) (hq : IsUnit q) (h2 : IsUnit (2 : R))
    (hq1 : IsUnit (q ^ 2 + 1)) :
    Ring.inverse ((q ^ 2 + Ring.inverse q ^ 2) * Ring.inverse 2 + 1)
      = 2 * q ^ 2 * Ring.inverse ((q ^ 2 + 1) ^ 2) := by
  apply QOU.Core.RingInverse.inverse_eq_of_mul_eq_one
  have e1 := Ring.mul_inverse_cancel q hq
  have e2 := Ring.mul_inverse_cancel _ h2
  have eS := Ring.mul_inverse_cancel _ (hq1.pow 2)
  · linear_combination (-(q*Ring.inverse q + 1)*(2*q^4*Ring.inverse 2*Ring.inverse ((q ^ 2
      + 1) ^ 2) + 2*q^2*Ring.inverse ((q ^ 2 + 1) ^ 2) - 1)) * e1
      + (-q^2*Ring.inverse q^2*(2*q^2*Ring.inverse ((q ^ 2 + 1) ^ 2) - 1)) * e2
      + (2*q^2*Ring.inverse q^2*Ring.inverse 2) * eS

/-- The face-angle cosine at `ℓ = 2 ln q`: `cos α = (q⁴ + 1)/(q² + 1)²`. -/
theorem faceCos_coshEdge (q : R) (hq : IsUnit q) (h2 : IsUnit (2 : R))
    (hq1 : IsUnit (q ^ 2 + 1)) :
    faceCos (coshEdge q) = (q ^ 4 + 1) * Ring.inverse ((q ^ 2 + 1) ^ 2) := by
  unfold faceCos coshEdge
  have hS := hq1.pow 2
  have e1 := Ring.mul_inverse_cancel q hq
  have e2 := Ring.mul_inverse_cancel _ h2
  have eS := Ring.mul_inverse_cancel _ hS
  rw [inverse_coshEdge_add_one q hq h2 hq1]
  · linear_combination (-Ring.inverse ((q ^ 2 + 1) ^ 2)*(q*Ring.inverse q
      + 1)*(2*q^4*Ring.inverse 2 - q^4 - 1)) * e1 + (q^2*Ring.inverse q^2*Ring.inverse ((q ^ 2
      + 1) ^ 2)*(q^4 + 1)) * e2

/-- `1 + cos α = 2[3]_q-numerator / (q²+1)²`. -/
theorem one_add_faceCos (q : R) (hq1 : IsUnit (q ^ 2 + 1)) :
    1 + (q ^ 4 + 1) * Ring.inverse ((q ^ 2 + 1) ^ 2)
      = 2 * (q ^ 4 + q ^ 2 + 1) * Ring.inverse ((q ^ 2 + 1) ^ 2) := by
  have eS := Ring.mul_inverse_cancel _ (hq1.pow 2)
  · linear_combination (-1) * eS

/-- `[3]_q = (q⁴ + q² + 1)/q²` and `[2]_{q²} = (q⁴ + 1)/q²`. -/
theorem qInt3_eq (q : R) (hq : IsUnit q) :
    qInt3 q = (q ^ 4 + q ^ 2 + 1) * Ring.inverse (q ^ 2) := by
  unfold qInt3
  have e1 := Ring.mul_inverse_cancel q hq
  have e2 := Ring.mul_inverse_cancel _ (hq.pow 2)
  · linear_combination ((q*Ring.inverse q + 1)*(q^4*Ring.inverse (q ^ 2)
      + q^2*Ring.inverse q^2*Ring.inverse (q ^ 2)
      + q^2*Ring.inverse (q ^ 2) - q^2 - Ring.inverse q^2 + Ring.inverse (q ^ 2) - 1)) * e1
      + (-q^2*Ring.inverse q^2*(q^2 + Ring.inverse q^2 + 1)) * e2

theorem qInt2AtSq_eq (q : R) (hq : IsUnit q) :
    qInt2AtSq q = (q ^ 4 + 1) * Ring.inverse (q ^ 2) := by
  unfold qInt2AtSq
  have e1 := Ring.mul_inverse_cancel q hq
  have e2 := Ring.mul_inverse_cancel _ (hq.pow 2)
  · linear_combination ((q*Ring.inverse q + 1)*(q^4*Ring.inverse (q ^ 2)
      + q^2*Ring.inverse q^2*Ring.inverse (q ^ 2) - q^2 - Ring.inverse q^2
      + Ring.inverse (q ^ 2))) * e1 + (-q^2*Ring.inverse q^2*(q^2 + Ring.inverse q^2)) * e2

/-- **Tetrahedron.** `cos θ_T = [2]_{q²} / (2 [3]_q)`. -/
theorem tet_dihedral_cos_eq (q : R) (hq : IsUnit q) (h2 : IsUnit (2 : R))
    (hq1 : IsUnit (q ^ 2 + 1)) (h3 : IsUnit (q ^ 4 + q ^ 2 + 1)) :
    tetDihedralCos (faceCos (coshEdge q)) = qInt2AtSq q * Ring.inverse (2 * qInt3 q) := by
  have hS := hq1.pow 2
  have hc : IsUnit (1 + (q ^ 4 + 1) * Ring.inverse ((q ^ 2 + 1) ^ 2)) := by
    rw [one_add_faceCos q hq1]; exact (h2.mul h3).mul hS.ringInverse
  have hx : IsUnit (2 * qInt3 q) := by
    rw [qInt3_eq q hq]; exact h2.mul (h3.mul (hq.pow 2).ringInverse)
  rw [faceCos_coshEdge q hq h2 hq1, tetDihedralCos_eq _ h2 hc, qInt2AtSq_eq q hq]
  have ec := Ring.mul_inverse_cancel _ hc
  have ex := Ring.mul_inverse_cancel _ hx
  have eS := Ring.mul_inverse_cancel _ hS
  have e1 := Ring.mul_inverse_cancel q hq
  have e2 := Ring.mul_inverse_cancel _ (hq.pow 2)
  have hq3 := qInt3_eq q hq
  · linear_combination ((q^4 + 1)*(2*q^2*(qInt3 q)*Ring.inverse ((q ^ 2 + 1) ^ 2)*Ring.inverse (1
      + (q ^ 4 + 1) * Ring.inverse ((q ^ 2
      + 1) ^ 2))*Ring.inverse (2 * qInt3 q)*Ring.inverse (q ^ 2) - Ring.inverse ((q ^ 2
      + 1) ^ 2)*Ring.inverse (1 + (q ^ 4 + 1) * Ring.inverse ((q ^ 2 + 1) ^ 2))
      + Ring.inverse (2 * qInt3 q)*Ring.inverse (q ^ 2))) * ec + (-Ring.inverse (1 + (q ^ 4
      + 1) * Ring.inverse ((q ^ 2 + 1) ^ 2))*(q^4 + 1)*(q^4*Ring.inverse ((q ^ 2 + 1) ^ 2)
      + Ring.inverse ((q ^ 2 + 1) ^ 2) + 1)*(q^4*Ring.inverse ((q ^ 2
      + 1) ^ 2)*Ring.inverse (2 * qInt3 q)*Ring.inverse (q ^ 2) + 2*q^2*Ring.inverse ((q ^ 2
      + 1) ^ 2)*Ring.inverse (2 * qInt3 q)*Ring.inverse (q ^ 2) + Ring.inverse ((q ^ 2
      + 1) ^ 2)*Ring.inverse (1 + (q ^ 4 + 1) * Ring.inverse ((q ^ 2 + 1) ^ 2))
      + Ring.inverse ((q ^ 2
      + 1) ^ 2)*Ring.inverse (2 * qInt3 q)*Ring.inverse (q ^ 2)
      - Ring.inverse (2 * qInt3 q)*Ring.inverse (q ^ 2))) * ex + (-Ring.inverse (1 + (q ^ 4
      + 1) * Ring.inverse ((q ^ 2 + 1) ^ 2))*Ring.inverse (2 * qInt3 q)*(q^4
      + 1)*(q^10*Ring.inverse ((q ^ 2 + 1) ^ 2)^2*Ring.inverse (q ^ 2)^2
      + 2*q^8*Ring.inverse ((q ^ 2 + 1) ^ 2)^2*Ring.inverse (q ^ 2)^2 - q^8*Ring.inverse ((q ^ 2
      + 1) ^ 2)^2*Ring.inverse (q ^ 2) - 2*q^6*(qInt3 q)*Ring.inverse ((q ^ 2
      + 1) ^ 2)^2*Ring.inverse (1 + (q ^ 4 + 1) * Ring.inverse ((q ^ 2
      + 1) ^ 2))*Ring.inverse (q ^ 2) + 2*q^6*Ring.inverse ((q ^ 2
      + 1) ^ 2)^2*Ring.inverse (q ^ 2)^2 - 2*q^6*Ring.inverse ((q ^ 2
      + 1) ^ 2)^2*Ring.inverse (q ^ 2) + 2*q^6*Ring.inverse ((q ^ 2
      + 1) ^ 2)*Ring.inverse (q ^ 2)^2 + 2*q^4*(qInt3 q)*Ring.inverse ((q ^ 2
      + 1) ^ 2)^2*Ring.inverse (1 + (q ^ 4 + 1) * Ring.inverse ((q ^ 2
      + 1) ^ 2)) - 2*q^4*(qInt3 q)*Ring.inverse ((q ^ 2
      + 1) ^ 2)*Ring.inverse (2 * qInt3 q)*Ring.inverse (q ^ 2) + 2*q^4*Ring.inverse ((q ^ 2
      + 1) ^ 2)^2*Ring.inverse (q ^ 2)^2 - 2*q^4*Ring.inverse ((q ^ 2
      + 1) ^ 2)^2*Ring.inverse (q ^ 2) + 2*q^4*Ring.inverse ((q ^ 2
      + 1) ^ 2)*Ring.inverse (q ^ 2)^2 - q^4*Ring.inverse ((q ^ 2
      + 1) ^ 2)*Ring.inverse (q ^ 2) - 2*q^2*(qInt3 q)*Ring.inverse ((q ^ 2
      + 1) ^ 2)^2*Ring.inverse (1 + (q ^ 4 + 1) * Ring.inverse ((q ^ 2
      + 1) ^ 2))*Ring.inverse (q ^ 2) - 2*q^2*(qInt3 q)*Ring.inverse ((q ^ 2
      + 1) ^ 2)*Ring.inverse (1 + (q ^ 4 + 1) * Ring.inverse ((q ^ 2
      + 1) ^ 2))*Ring.inverse (q ^ 2) + q^2*Ring.inverse ((q ^ 2
      + 1) ^ 2)^2*Ring.inverse (q ^ 2)^2 - 2*q^2*Ring.inverse ((q ^ 2
      + 1) ^ 2)^2*Ring.inverse (q ^ 2) + 2*q^2*Ring.inverse ((q ^ 2
      + 1) ^ 2)*Ring.inverse (q ^ 2)^2 - 2*q^2*Ring.inverse ((q ^ 2
      + 1) ^ 2)*Ring.inverse (q ^ 2) + 2*(qInt3 q)*Ring.inverse ((q ^ 2
      + 1) ^ 2)^2*Ring.inverse (1 + (q ^ 4 + 1) * Ring.inverse ((q ^ 2 + 1) ^ 2))
      + 2*(qInt3 q)*Ring.inverse ((q ^ 2 + 1) ^ 2)*Ring.inverse (1 + (q ^ 4
      + 1) * Ring.inverse ((q ^ 2 + 1) ^ 2)) - 2*(qInt3 q)*Ring.inverse ((q ^ 2
      + 1) ^ 2)*Ring.inverse (2 * qInt3 q)*Ring.inverse (q ^ 2)
      - 2*(qInt3 q)*Ring.inverse (2 * qInt3 q)*Ring.inverse (q ^ 2) - Ring.inverse ((q ^ 2
      + 1) ^ 2)^2*Ring.inverse (q ^ 2) - Ring.inverse ((q ^ 2
      + 1) ^ 2)*Ring.inverse (q ^ 2))) * eS + (Ring.inverse ((q ^ 2 + 1) ^ 2)^2*Ring.inverse (1
      + (q ^ 4 + 1) * Ring.inverse ((q ^ 2 + 1) ^ 2))*Ring.inverse (2 * qInt3 q)*(q^2 + 1)^2*(q^4
      + 1)*(q^4*Ring.inverse ((q ^ 2 + 1) ^ 2) + Ring.inverse ((q ^ 2 + 1) ^ 2)
      + 1)*(q^4*Ring.inverse (q ^ 2) + 2*q^2*Ring.inverse (q ^ 2) - 2*(qInt3 q)*Ring.inverse (1
      + (q ^ 4 + 1) * Ring.inverse ((q ^ 2 + 1) ^ 2)) + Ring.inverse (q ^ 2))) * e2
      + (2*q^2*Ring.inverse ((q ^ 2 + 1) ^ 2)*Ring.inverse (1 + (q ^ 4
      + 1) * Ring.inverse ((q ^ 2 + 1) ^ 2))*Ring.inverse (2 * qInt3 q)*Ring.inverse (q ^ 2)*(q^4
      + 1)) * hq3

/-- **Octahedron.** `cos θ_O = −1 / [3]_q`. -/
theorem oct_dihedral_cos_eq (q : R) (hq : IsUnit q) (h2 : IsUnit (2 : R))
    (hq1 : IsUnit (q ^ 2 + 1)) (h3 : IsUnit (q ^ 4 + q ^ 2 + 1)) :
    octDihedralCos (faceCos (coshEdge q)) = -1 * Ring.inverse (qInt3 q) := by
  have hS := hq1.pow 2
  have hc : IsUnit (1 + (q ^ 4 + 1) * Ring.inverse ((q ^ 2 + 1) ^ 2)) := by
    rw [one_add_faceCos q hq1]; exact (h2.mul h3).mul hS.ringInverse
  have hx : IsUnit (qInt3 q) := by
    rw [qInt3_eq q hq]; exact h3.mul (hq.pow 2).ringInverse
  have hc' : IsUnit ((q ^ 4 + 1) * Ring.inverse ((q ^ 2 + 1) ^ 2) + 1) := by
    rwa [add_comm]
  rw [faceCos_coshEdge q hq h2 hq1, octDihedralCos_eq _ h2 hc]
  have ec := Ring.mul_inverse_cancel _ hc'
  have ex := Ring.mul_inverse_cancel _ hx
  have eS := Ring.mul_inverse_cancel _ hS
  have e1 := Ring.mul_inverse_cancel q hq
  have e2 := Ring.mul_inverse_cancel _ (hq.pow 2)
  have hq3 := qInt3_eq q hq
  · linear_combination (-q^4*Ring.inverse ((q ^ 2 + 1) ^ 2)*Ring.inverse ((q ^ 4
      + 1) * Ring.inverse ((q ^ 2 + 1) ^ 2) + 1) - 2*q^2*(qInt3 q)*Ring.inverse ((q ^ 2
      + 1) ^ 2)*Ring.inverse ((q ^ 4 + 1) * Ring.inverse ((q ^ 2 + 1) ^ 2)
      + 1)*Ring.inverse (qInt3 q) - Ring.inverse ((q ^ 2 + 1) ^ 2)*Ring.inverse ((q ^ 4
      + 1) * Ring.inverse ((q ^ 2 + 1) ^ 2) + 1) + Ring.inverse ((q ^ 4
      + 1) * Ring.inverse ((q ^ 2 + 1) ^ 2) + 1) - Ring.inverse (qInt3 q)) * ec
      + (-Ring.inverse ((q ^ 4 + 1) * Ring.inverse ((q ^ 2 + 1) ^ 2)
      + 1)*(q^4*Ring.inverse ((q ^ 2 + 1) ^ 2) + Ring.inverse ((q ^ 2 + 1) ^ 2)
      + 1)*(q^4*Ring.inverse ((q ^ 2 + 1) ^ 2)*Ring.inverse ((q ^ 4 + 1) * Ring.inverse ((q ^ 2
      + 1) ^ 2) + 1) - q^4*Ring.inverse ((q ^ 2
      + 1) ^ 2)*Ring.inverse (qInt3 q) - 2*q^2*Ring.inverse ((q ^ 2
      + 1) ^ 2)*Ring.inverse (qInt3 q) + Ring.inverse ((q ^ 2 + 1) ^ 2)*Ring.inverse ((q ^ 4
      + 1) * Ring.inverse ((q ^ 2 + 1) ^ 2) + 1) - Ring.inverse ((q ^ 2
      + 1) ^ 2)*Ring.inverse (qInt3 q) - Ring.inverse ((q ^ 4 + 1) * Ring.inverse ((q ^ 2
      + 1) ^ 2) + 1) + Ring.inverse (qInt3 q))) * ex + (Ring.inverse ((q ^ 4
      + 1) * Ring.inverse ((q ^ 2 + 1) ^ 2)
      + 1)*Ring.inverse (qInt3 q)*(q^10*Ring.inverse ((q ^ 2 + 1) ^ 2)^2*Ring.inverse (q ^ 2)
      + 2*q^8*Ring.inverse ((q ^ 2 + 1) ^ 2)^2*Ring.inverse (q ^ 2) - q^8*Ring.inverse ((q ^ 2
      + 1) ^ 2)^2 + 2*q^6*Ring.inverse ((q ^ 2
      + 1) ^ 2)^2*Ring.inverse (q ^ 2) - 2*q^6*Ring.inverse ((q ^ 2 + 1) ^ 2)^2
      + 2*q^6*Ring.inverse ((q ^ 2 + 1) ^ 2)*Ring.inverse (q ^ 2)
      + q^4*(qInt3 q)*Ring.inverse ((q ^ 2 + 1) ^ 2)*Ring.inverse ((q ^ 4
      + 1) * Ring.inverse ((q ^ 2 + 1) ^ 2) + 1) - q^4*(qInt3 q)*Ring.inverse ((q ^ 2
      + 1) ^ 2)*Ring.inverse (qInt3 q) + 2*q^4*Ring.inverse ((q ^ 2
      + 1) ^ 2)^2*Ring.inverse (q ^ 2) - 2*q^4*Ring.inverse ((q ^ 2 + 1) ^ 2)^2
      + 2*q^4*Ring.inverse ((q ^ 2 + 1) ^ 2)*Ring.inverse (q ^ 2) - q^4*Ring.inverse ((q ^ 2
      + 1) ^ 2) + q^2*Ring.inverse ((q ^ 2
      + 1) ^ 2)^2*Ring.inverse (q ^ 2) - 2*q^2*Ring.inverse ((q ^ 2 + 1) ^ 2)^2
      + 2*q^2*Ring.inverse ((q ^ 2 + 1) ^ 2)*Ring.inverse (q ^ 2) - 2*q^2*Ring.inverse ((q ^ 2
      + 1) ^ 2) + (qInt3 q)*Ring.inverse ((q ^ 2 + 1) ^ 2)*Ring.inverse ((q ^ 4
      + 1) * Ring.inverse ((q ^ 2 + 1) ^ 2) + 1) - (qInt3 q)*Ring.inverse ((q ^ 2
      + 1) ^ 2)*Ring.inverse (qInt3 q) + (qInt3 q)*Ring.inverse ((q ^ 4
      + 1) * Ring.inverse ((q ^ 2 + 1) ^ 2)
      + 1) - (qInt3 q)*Ring.inverse (qInt3 q) - Ring.inverse ((q ^ 2
      + 1) ^ 2)^2 - Ring.inverse ((q ^ 2 + 1) ^ 2))) * eS + (-Ring.inverse ((q ^ 2
      + 1) ^ 2)^2*Ring.inverse ((q ^ 4 + 1) * Ring.inverse ((q ^ 2 + 1) ^ 2)
      + 1)*Ring.inverse (qInt3 q)*(q^2 + 1)^4*(q^4*Ring.inverse ((q ^ 2 + 1) ^ 2)
      + Ring.inverse ((q ^ 2 + 1) ^ 2) + 1)) * e2 + (-2*q^2*Ring.inverse ((q ^ 2
      + 1) ^ 2)*Ring.inverse ((q ^ 4 + 1) * Ring.inverse ((q ^ 2 + 1) ^ 2)
      + 1)*Ring.inverse (qInt3 q)) * hq3

/-- `[2]_{q²} = [3]_q − 1`, so the tetrahedral cosine is `([3]_q − 1)/(2[3]_q)`, the argument of
`θ_T` in `halfDeficit`. -/
theorem qInt2AtSq_eq_qInt3_sub_one (q : R) : qInt2AtSq q = qInt3 q - 1 := by
  unfold qInt2AtSq qInt3
  ring

end Generic

/-- The polynomial identity behind the deficit, over any commutative ring:
`(2x² − x + 1)² − (x+1)²(x−1)(3x−1) = x²(x − 3)²`. -/
theorem key_identity {R : Type*} [CommRing R] (x : R) :
    (2 * x ^ 2 - x + 1) ^ 2 - (x + 1) ^ 2 * ((x - 1) * (3 * x - 1)) = x ^ 2 * (x - 3) ^ 2 := by
  ring

end QOU.Nuclear.QTetFccDeficitClosedForm

end
