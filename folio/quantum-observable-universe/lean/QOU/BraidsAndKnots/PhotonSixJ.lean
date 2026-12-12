import Mathlib.Tactic
import Mathlib.LinearAlgebra.Matrix.Notation

/-!
# The 2 → 2 photon recoupling matrix on the channels `{0, 2, 4}`

Item (a) of bean `qou-g2ph` (options doc §6). Four colour-2 (spin-1) legs recouple through the
`s`-channel `i ∈ {0, 2, 4}` or the `t`-channel `k ∈ {0, 2, 4}`. With loop parameter `d`
(`d = q + q⁻¹ = [2]` with QOU's Hecke `q`, skill `qou-notation` §7a; the Kauffman loop value
`−A² − A⁻²` is `−d` at `q = A²`, and every entry of `F` is even in `d`, so the sign does not
matter) and quantum dimensions `Δ₂ = d² − 1`, `Δ₄ = d⁴ − 3d² + 1`, the unitary
recoupling matrix `U` has entries with square roots of `Δ₂, Δ₄`. Its conjugate
`F = D^{1/2} U D^{−1/2}` (`D = diag(1, Δ₂, Δ₄)`) is rational in `d`:

    F = [[1/Δ₂,      1/Δ₂,              1/Δ₂           ],
         [1,          (d²−3)/(d²−2),    −1/(d²−2)       ],
         [Δ₄/Δ₂,     −Δ₄/(Δ₂(d²−2)),    1/(Δ₂(d²−2))   ]]

`F_sq`: `F · F = 1` over any commutative ring where `Δ₂` and `d² − 2` are units. This is the recoupling
involution, and it holds with no square root. The entries agree with the exact quantum Racah
`6j`-symbols at `q = 3/2` and `q = 5/4` (computed, not proved here). At `q = 1` (`d = 2`) they
are the classical values `U₂₂ = 1/2`, `U₄₄ = 1/6`. `F_twentytwo_zero`: the spin-1 self-exchange
entry vanishes exactly at `d² = 3`. The physical reading (γγ channels) is speculative and
stays out of this file.
-/

namespace QOU.QTetrahedron.PhotonSixJ

variable {K : Type*} [CommRing K]

/-- The rational recoupling matrix on the channels `{0, 2, 4}`. Over a commutative ring the
divisions by `Δ₂ = d² − 1` and `e = d² − 2` are multiplications by `Ring.inverse` (over a field:
`1 / Δ₂`, `1 / e`, and `1 / (Δ₂ e) = Δ₂⁻¹ e⁻¹`). -/
noncomputable def F (d : K) : Matrix (Fin 3) (Fin 3) K :=
  let D2 := d ^ 2 - 1; let D4 := d ^ 4 - 3 * d ^ 2 + 1; let e := d ^ 2 - 2
  let i2 := Ring.inverse D2; let ie := Ring.inverse e
  !![i2, i2, i2;
     1, (d ^ 2 - 3) * ie, -ie;
     D4 * i2, -D4 * (i2 * ie), i2 * ie]

/-- **The recoupling matrix is an involution**, whenever `d² − 1` and `d² − 2` are units (over a
field: nonzero). -/
theorem F_sq (d : K) (h1 : IsUnit (d ^ 2 - 1)) (h2 : IsUnit (d ^ 2 - 2)) : F d * F d = 1 := by
  have e1 := Ring.mul_inverse_cancel _ h1
  have e2 := Ring.mul_inverse_cancel _ h2
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [F, Matrix.mul_apply, Fin.sum_univ_three, Matrix.one_apply]
  · linear_combination (d^2*Ring.inverse (d ^ 2 - 1) - 2*Ring.inverse (d ^ 2 - 1) + 1) * e1
  · linear_combination (Ring.inverse (d ^ 2 - 1)*(d^4*Ring.inverse (d ^ 2
      - 1)^2*Ring.inverse (d ^ 2 - 2) - 3*d^2*Ring.inverse (d ^ 2 - 1)^2*Ring.inverse (d ^ 2 - 2)
      - d^2*Ring.inverse (d ^ 2 - 1)^2
      + d^2*Ring.inverse (d ^ 2 - 1)*Ring.inverse (d ^ 2 - 2) - d^2*Ring.inverse (d ^ 2 - 2)
      + 2*Ring.inverse (d ^ 2 - 1)^2*Ring.inverse (d ^ 2 - 2)
      + Ring.inverse (d ^ 2 - 1)^2 - 2*Ring.inverse (d ^ 2 - 1)*Ring.inverse (d ^ 2 - 2)
      - Ring.inverse (d ^ 2 - 1) + 3*Ring.inverse (d ^ 2 - 2))) * e1
      + (-Ring.inverse (d ^ 2 - 1)^4*(d - 1)^2*(d + 1)^2) * e2
  · linear_combination (Ring.inverse (d ^ 2 - 1)*(d^4*Ring.inverse (d ^ 2
      - 1)^2*Ring.inverse (d ^ 2 - 2) - 3*d^2*Ring.inverse (d ^ 2 - 1)^2*Ring.inverse (d ^ 2 - 2)
      - d^2*Ring.inverse (d ^ 2 - 1)^2 + d^2*Ring.inverse (d ^ 2 - 1)*Ring.inverse (d ^ 2 - 2)
      + 2*Ring.inverse (d ^ 2 - 1)^2*Ring.inverse (d ^ 2 - 2)
      + Ring.inverse (d ^ 2 - 1)^2 - 2*Ring.inverse (d ^ 2 - 1)*Ring.inverse (d ^ 2 - 2)
      - Ring.inverse (d ^ 2 - 1) + Ring.inverse (d ^ 2 - 2))) * e1
      + (-Ring.inverse (d ^ 2 - 1)^4*(d - 1)^2*(d + 1)^2) * e2
  · linear_combination (d^2*Ring.inverse (d ^ 2 - 1)*Ring.inverse (d ^ 2 - 2)
      - d^2*Ring.inverse (d ^ 2 - 2) - 2*Ring.inverse (d ^ 2 - 1)*Ring.inverse (d ^ 2 - 2)
      - Ring.inverse (d ^ 2 - 1) + 3*Ring.inverse (d ^ 2 - 2)) * e1
      + (-Ring.inverse (d ^ 2 - 1)^2*(d - 1)*(d + 1)) * e2
  · linear_combination (d^4*Ring.inverse (d ^ 2 - 1)*Ring.inverse (d ^ 2 - 2)^2
      - d^4*Ring.inverse (d ^ 2 - 2)^2 - 4*d^2*Ring.inverse (d ^ 2 - 1)*Ring.inverse (d ^ 2
      - 2)^2 + 6*d^2*Ring.inverse (d ^ 2 - 2)^2
      + 4*Ring.inverse (d ^ 2 - 1)*Ring.inverse (d ^ 2 - 2)^2 - Ring.inverse (d ^ 2 - 1)
      - 9*Ring.inverse (d ^ 2 - 2)^2 + 1) * e1 + (-Ring.inverse (d ^ 2 - 1)*(d - 1)*(d
      + 1)*(Ring.inverse (d ^ 2 - 1) - 1)*(d^2*Ring.inverse (d ^ 2 - 2) - 2*Ring.inverse (d ^ 2
      - 2) + 1)) * e2
  · linear_combination (d^4*Ring.inverse (d ^ 2 - 1)*Ring.inverse (d ^ 2 - 2)^2
      - 4*d^2*Ring.inverse (d ^ 2 - 1)*Ring.inverse (d ^ 2 - 2)^2
      + d^2*Ring.inverse (d ^ 2 - 2)^2
      + 4*Ring.inverse (d ^ 2 - 1)*Ring.inverse (d ^ 2 - 2)^2 - Ring.inverse (d ^ 2 - 1)
      - 3*Ring.inverse (d ^ 2 - 2)^2) * e1 + (-Ring.inverse (d ^ 2 - 1)^2*(d - 1)*(d
      + 1)*(d^2*Ring.inverse (d ^ 2 - 2) - 2*Ring.inverse (d ^ 2 - 2) + 1)) * e2
  · linear_combination (Ring.inverse (d ^ 2 - 1)*(d^2 - d - 1)*(d^2
      + d - 1)*(d^4*Ring.inverse (d ^ 2 - 1)^2*Ring.inverse (d ^ 2 - 2)
      - 3*d^2*Ring.inverse (d ^ 2 - 1)^2*Ring.inverse (d ^ 2 - 2) - d^2*Ring.inverse (d ^ 2
      - 1)^2 + d^2*Ring.inverse (d ^ 2 - 1)*Ring.inverse (d ^ 2 - 2)
      + 2*Ring.inverse (d ^ 2 - 1)^2*Ring.inverse (d ^ 2 - 2)
      + Ring.inverse (d ^ 2 - 1)^2 - 2*Ring.inverse (d ^ 2 - 1)*Ring.inverse (d ^ 2 - 2)
      - Ring.inverse (d ^ 2 - 1) + Ring.inverse (d ^ 2 - 2))) * e1
      + (-Ring.inverse (d ^ 2 - 1)^4*(d - 1)^2*(d + 1)^2*(d^2 - d - 1)*(d^2 + d - 1)) * e2
  · linear_combination (Ring.inverse (d ^ 2 - 1)*(d^2 - d - 1)*(d^2
      + d - 1)*(d^6*Ring.inverse (d ^ 2 - 1)^2*Ring.inverse (d ^ 2 - 2)^2
      - 5*d^4*Ring.inverse (d ^ 2 - 1)^2*Ring.inverse (d ^ 2 - 2)^2
      + d^4*Ring.inverse (d ^ 2 - 1)*Ring.inverse (d ^ 2 - 2)^2
      + 8*d^2*Ring.inverse (d ^ 2 - 1)^2*Ring.inverse (d ^ 2 - 2)^2 - d^2*Ring.inverse (d ^ 2
      - 1)^2 - 4*d^2*Ring.inverse (d ^ 2 - 1)*Ring.inverse (d ^ 2 - 2)^2
      + d^2*Ring.inverse (d ^ 2 - 2)^2 - 4*Ring.inverse (d ^ 2 - 1)^2*Ring.inverse (d ^ 2 - 2)^2
      + Ring.inverse (d ^ 2 - 1)^2
      + 4*Ring.inverse (d ^ 2 - 1)*Ring.inverse (d ^ 2 - 2)^2 - Ring.inverse (d ^ 2 - 1)
      - 3*Ring.inverse (d ^ 2 - 2)^2)) * e1 + (-Ring.inverse (d ^ 2 - 1)^4*(d - 1)^2*(d
      + 1)^2*(d^2 - d - 1)*(d^2
      + d - 1)*(d^2*Ring.inverse (d ^ 2 - 2) - 2*Ring.inverse (d ^ 2 - 2) + 1)) * e2
  · linear_combination (d^10*Ring.inverse (d ^ 2 - 1)^3*Ring.inverse (d ^ 2 - 2)^2
      - 8*d^8*Ring.inverse (d ^ 2 - 1)^3*Ring.inverse (d ^ 2 - 2)^2
      + d^8*Ring.inverse (d ^ 2 - 1)^2*Ring.inverse (d ^ 2 - 2)^2
      + 24*d^6*Ring.inverse (d ^ 2 - 1)^3*Ring.inverse (d ^ 2 - 2)^2 - d^6*Ring.inverse (d ^ 2
      - 1)^3 - 7*d^6*Ring.inverse (d ^ 2 - 1)^2*Ring.inverse (d ^ 2 - 2)^2
      - 33*d^4*Ring.inverse (d ^ 2 - 1)^3*Ring.inverse (d ^ 2 - 2)^2
      + 4*d^4*Ring.inverse (d ^ 2 - 1)^3
      + 17*d^4*Ring.inverse (d ^ 2 - 1)^2*Ring.inverse (d ^ 2 - 2)^2 - d^4*Ring.inverse (d ^ 2
      - 1)^2 - d^4*Ring.inverse (d ^ 2 - 1)*Ring.inverse (d ^ 2 - 2)^2
      + 20*d^2*Ring.inverse (d ^ 2 - 1)^3*Ring.inverse (d ^ 2 - 2)^2 - 4*d^2*Ring.inverse (d ^ 2
      - 1)^3 - 16*d^2*Ring.inverse (d ^ 2 - 1)^2*Ring.inverse (d ^ 2 - 2)^2
      + 3*d^2*Ring.inverse (d ^ 2 - 1)^2
      + 3*d^2*Ring.inverse (d ^ 2 - 1)*Ring.inverse (d ^ 2 - 2)^2
      + d^2*Ring.inverse (d ^ 2 - 1) - 4*Ring.inverse (d ^ 2 - 1)^3*Ring.inverse (d ^ 2 - 2)^2
      + Ring.inverse (d ^ 2 - 1)^3
      + 4*Ring.inverse (d ^ 2 - 1)^2*Ring.inverse (d ^ 2 - 2)^2 - Ring.inverse (d ^ 2 - 1)^2
      - Ring.inverse (d ^ 2 - 1)*Ring.inverse (d ^ 2 - 2)^2 - Ring.inverse (d ^ 2 - 1) + 1) * e1
      + (-Ring.inverse (d ^ 2 - 1)^2*(d - 1)^2*(d
      + 1)^2*(d^2*Ring.inverse (d ^ 2 - 2) - 2*Ring.inverse (d ^ 2 - 2)
      + 1)*(d^4*Ring.inverse (d ^ 2 - 1)^2 - 3*d^2*Ring.inverse (d ^ 2 - 1)^2
      + Ring.inverse (d ^ 2 - 1)^2 - 1)) * e2

/-- **The spin-1 self-exchange channel vanishes exactly at `d² = 3`.** -/
theorem F_twentytwo_zero (d : K) (h2 : IsUnit (d ^ 2 - 2)) : F d 1 1 = 0 ↔ d ^ 2 = 3 := by
  show (d ^ 2 - 3) * Ring.inverse (d ^ 2 - 2) = 0 ↔ d ^ 2 = 3
  have e2 := Ring.mul_inverse_cancel _ h2
  constructor
  · intro h
    linear_combination (d ^ 2 - 2) * h - (d ^ 2 - 3) * e2
  · intro h
    linear_combination Ring.inverse (d ^ 2 - 2) * h

end QOU.QTetrahedron.PhotonSixJ
